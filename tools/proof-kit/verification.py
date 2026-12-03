"""Development audit helpers; no Rocq runtime or proof-library dependency.

Callers retain their build locks, compiler commands, binary checks and policies.
Compiler output is diagnostic only: assumption evidence comes from fresh,
per-endpoint Redirect files. This does not replace the destination's checker.
"""
from pathlib import Path
import hashlib
import json
import os
import re
import tempfile


def sha256(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def object_inventory(root, folders):
    root = Path(root)
    return {str(p.relative_to(root)): sha256(p)
            for folder in folders for p in sorted((root / folder).rglob('*.vo'))}


def require_unchanged(before, after):
    if before != after:
        raise ValueError('Dependencies changed during compilation/audit')


def parse_assumptions(body, *, allowed=(), prefixes=()):
    """Parse one Print Assumptions report, rejecting absent/ambiguous output."""
    body = body.strip()
    if body == 'Closed under the global context':
        return []
    lines = body.splitlines()
    if not lines or lines[0] != 'Axioms:':
        raise ValueError('Missing or malformed assumption report')
    names = []
    for line in lines[1:]:
        if not line.strip():
            continue
        if line[0].isspace() and names:
            continue  # wrapped Rocq type, not an assumption declaration
        match = re.fullmatch(r"([A-Za-z_][\w.']*)[ \t]*:.*", line)
        if not match:
            raise ValueError('Malformed assumption declaration: ' + line)
        name = match[1]
        if name not in allowed and not any(name.startswith(p) for p in prefixes):
            raise ValueError('Unexpected assumption: ' + name)
        if name in names:
            raise ValueError('Duplicate assumption: ' + name)
        names.append(name)
    if not names:
        raise ValueError('Empty Axioms report')
    return sorted(names)


class AssumptionAudit:
    def __init__(self, source, terms, *, allowed=(), prefixes=()):
        self.source = Path(source).resolve()
        self.terms = list(terms)
        if not self.terms or len(set(self.terms)) != len(self.terms):
            raise ValueError('Audit endpoints must be nonempty and unique')
        if any(not re.fullmatch(r"[A-Za-z_][\w.']*", t) for t in self.terms):
            raise ValueError('Expected qualified Rocq endpoint names')
        self.allowed, self.prefixes = tuple(allowed), tuple(prefixes)
        self.directory = self.source.parent / (self.source.stem + '-reports')

    def prepare(self, imports):
        self.directory.mkdir(exist_ok=True)
        commands = [imports.rstrip()]
        for i, term in enumerate(self.terms):
            base = self.directory / f'{i:03d}'
            if '"' in str(base) or '\n' in str(base):
                raise ValueError('Unsupported Redirect path')
            base.with_suffix('.out').unlink(missing_ok=True)
            commands.append(f'Redirect "{base}" Print Assumptions {term}.')
        self.source.write_text('\n'.join(commands) + '\n')

    def collect(self):
        reports = {}
        for i, term in enumerate(self.terms):
            path = self.directory / f'{i:03d}.out'
            body = path.read_text()  # missing report is an error
            reports[term] = {
                'assumptions': parse_assumptions(body, allowed=self.allowed,
                                                 prefixes=self.prefixes),
                'report': str(path), 'report_sha256': sha256(path)}
        return reports


def write_receipt(path, receipt, reports):
    """Preserve consumer fields and atomically add common audit provenance."""
    if not reports:
        raise ValueError('Cannot certify an empty audit')
    result = dict(receipt)
    result['verification_audit'] = {
        'schema': 1, 'tool_sha256': sha256(__file__),
        'source': 'fresh dedicated Rocq Print Assumptions reports',
        'reports': reports}
    path = Path(path)
    with tempfile.NamedTemporaryFile(mode='w', dir=path.parent,
                                     prefix=path.name + '.', delete=False) as stream:
        temporary = stream.name
        try:
            json.dump(result, stream, indent=2)
            stream.write('\n')
        except BaseException:
            os.unlink(temporary)
            raise
    os.replace(temporary, path)
