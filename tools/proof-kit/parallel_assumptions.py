#!/usr/bin/env python3
"""Fresh bounded parallel per-endpoint Print Assumptions queries.

This development helper checks report artifacts only. The caller owns the
freshly typed gate, build exclusion, dependency before/after bracket, exact
statement scope, binary identity and source pins. No decoder audit is implied.
"""
from __future__ import annotations
import sys
sys.dont_write_bytecode = True
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path
import argparse
import datetime
import hashlib
import json
import os
import shutil
import subprocess
import tempfile
import time
from verification import AssumptionAudit
import verification


def _sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def _command(argv, cwd):
    command = list(argv)
    if len(command) < 2 or command[1] not in ('compile', 'c') or any(not isinstance(x, str) for x in command):
        raise ValueError('Expected full rocq compile argv without a source argument')
    forbidden = {'-vos', '-vok', '-vio', '-quick', '-schedule-vio-checking',
                 '-schedule-vio2vo', '-type-in-type', '-noglob', '-no-glob',
                 '-o', '-output-directory', '-dump-glob'}
    for index, value in enumerate(command[2:], 2):
        if value in forbidden or any(value.startswith(flag + '=') for flag in forbidden):
            raise ValueError('Not a full checked query compilation: ' + value)
        if value == '-async-proofs' and (index + 1 == len(command) or command[index + 1] != 'off'):
            raise ValueError('Only explicit off is allowed for -async-proofs')
        if value.endswith(('.v', '.vo', '.vos', '.vio')):
            raise ValueError('Compiler prefix must not contain a source/object argument')
    if '/' in command[0]:
        command[0] = os.path.abspath(cwd / command[0])
    else:
        resolved = shutil.which(command[0])
        if not resolved:
            raise ValueError('Compiler executable not found: ' + command[0])
        command[0] = resolved
    for index in range(2, len(command)):
        if command[index - 1] in ('-Q', '-R', '-I', '-nI', '-include', '-native-output-dir', '-coqlib'):
            command[index] = os.path.abspath(cwd / command[index])
    return command


def run_parallel_assumptions(directory, terms, imports, command, *, jobs=2,
                             allowed=(), prefixes=(), cwd=None):
    """Return independent strict reports, or raise without registering success.

    `command` is a full Rocq compile prefix with complete caller loadpaths.
    `directory` retains a unique run directory and every private query artifact.
    No result is reused across invocations. Policies have no hidden defaults.
    """
    terms = list(terms)
    allowed, prefixes = tuple(allowed), tuple(prefixes)
    # Existing helper validates endpoint syntax, uniqueness and nonemptiness.
    AssumptionAudit(Path(directory) / 'ValidationOnly.v', terms,
                    allowed=allowed, prefixes=prefixes)
    if isinstance(jobs, bool) or not isinstance(jobs, int) or not 1 <= jobs <= 32:
        raise ValueError('jobs must be an integer between 1 and 32')
    cwd = Path(os.path.abspath(cwd or Path.cwd()))
    command = _command(command, cwd)
    directory = Path(os.path.abspath(directory))
    directory.mkdir(parents=True, exist_ok=True)
    run = Path(tempfile.mkdtemp(prefix='run-', dir=directory))
    policies = {str(Path(__file__).resolve()): _sha(__file__),
                str(Path(verification.__file__).resolve()): _sha(verification.__file__),
                str(Path(command[0]).resolve()): _sha(command[0])}
    started = time.monotonic()

    def one(index, term):
        private = run / f'{index:03d}'
        private.mkdir()
        source = private / 'ReportQuery.v'
        audit = AssumptionAudit(source, [term], allowed=allowed, prefixes=prefixes)
        audit.prepare(imports)
        source_hash = _sha(source)
        argv = command + ['-Q', str(private), f'ProofKitAssumptionQueries.Q{index:03d}', str(source)]
        log = private / 'compiler.log'
        begin = time.monotonic()
        with log.open('w') as stream:
            stream.write('COMMAND ' + json.dumps(argv) + '\nWORKING_DIRECTORY ' + str(private) + '\n')
            stream.flush()
            result = subprocess.run(argv, cwd=private, stdout=stream, stderr=subprocess.STDOUT)
        if result.returncode:
            raise RuntimeError(f'Endpoint {term} compiler exit {result.returncode}: {log}')
        obj, glob = source.with_suffix('.vo'), source.with_suffix('.glob')
        if not obj.is_file() or obj.stat().st_size == 0 or not glob.is_file():
            raise RuntimeError(f'Endpoint {term} has no full object/glob: {log}')
        if source_hash != _sha(source):
            raise RuntimeError('Query source changed during compilation: ' + term)
        report = audit.collect()[term]  # Fresh dedicated file, never compiler stdout.
        return dict(report, source=str(source), source_sha256=source_hash,
                    object=str(obj), object_sha256=_sha(obj), glob=str(glob), glob_sha256=_sha(glob),
                    command=argv, working_directory=str(private), compiler_log=str(log),
                    compiler_log_sha256=_sha(log), seconds=time.monotonic() - begin)

    reports = {}
    errors = []
    with ThreadPoolExecutor(max_workers=min(jobs, len(terms))) as pool:
        pending = {pool.submit(one, i, term): term for i, term in enumerate(terms)}
        for future in as_completed(pending):
            term = pending[future]
            try:
                reports[term] = future.result()
            except Exception as error:
                errors.append((term, str(error)))
        # All submitted queries have stopped before returning/raising.
    if errors:
        diagnostic = {'status': 'not registered; endpoint query failure', 'errors': errors,
                      'run_directory': str(run), 'scope': 'query diagnostics only; no decoder proof claim'}
        (run / 'failure.json').write_text(json.dumps(diagnostic, indent=2) + '\n')
        raise RuntimeError('Assumption queries failed: ' + repr(errors) + '; artifacts: ' + str(run))
    if set(reports) != set(terms):
        raise RuntimeError('Missing endpoint query result')
    for path, expected in policies.items():
        if _sha(path) != expected:
            raise RuntimeError('Query helper/compiler changed during run: ' + path)
    receipt = {'status': 'checked fresh independent per-endpoint assumption reports only',
               'scope': 'No intended-type, dependency-bracket, binary/pin or whole-decoder audit claim',
               'finished_utc': datetime.datetime.now(datetime.timezone.utc).isoformat(),
               'run_directory': str(run), 'jobs': min(jobs, len(terms)),
               'seconds': time.monotonic() - started,
               'policy': {'allowed': list(allowed), 'prefixes': list(prefixes)},
               'stable_helper_compiler_hashes': policies,
               'reports': {term: reports[term] for term in terms}}
    (run / 'queries.json').write_text(json.dumps(receipt, indent=2) + '\n')
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--request', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    if args.output.exists():
        parser.error('Refusing to overwrite an existing receipt; choose a fresh output')
    request_path = Path(os.path.abspath(args.request))
    request = json.loads(request_path.read_text())
    base = request_path.parent
    result = run_parallel_assumptions(base / request['directory'], request['terms'],
                                     request['imports'], request['command'],
                                     jobs=request.get('jobs', 2), allowed=request.get('allowed', ()),
                                     prefixes=request.get('prefixes', ()), cwd=base / request.get('cwd', '.'))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(mode='w', dir=args.output.parent, delete=False) as handle:
        json.dump(result, handle, indent=2); handle.write('\n'); temp = Path(handle.name)
    os.replace(temp, args.output)


if __name__ == '__main__':
    main()
