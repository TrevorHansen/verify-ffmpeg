"""Dune-assisted, independently checked and content-cached Rocq file graphs.

Dune records are hints, never the authority: a cache miss cross-checks every
reachable source with rocq dep. Hits require unchanged source contents, module
resolution inventory, flags, discovery tools, environment and Dune records.
Compiled objects and resources are freshly hashed on every snapshot.
"""
from collections import defaultdict
import hashlib
import json
import os
from pathlib import Path
import re
import shlex
import subprocess
import tempfile
import time


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


class RocqDependencies:
    def __init__(self, command, cwd, cache_dir, theory_files, sexp_files,
                 dep_command, policy_files=(), tool_files=(), metadata_files=()):
        self.command = list(command)
        self.cwd = Path(cwd)
        self.cache_dir = Path(cache_dir)
        self.theory_files = sorted(map(Path, theory_files))
        self.sexp_files = sorted(map(Path, sexp_files))
        self.dep_command = dep_command
        self.identity_files = [Path(__file__), *map(Path, policy_files),
                               *map(Path, tool_files), *map(Path, metadata_files)]
        self.loadpaths = []
        for i, arg in enumerate(command[:-1]):
            if arg in ('-Q', '-R', '-I'):
                self.loadpaths.append(Path(command[i+1]))
        self.resolved = {}

    def resolve(self, path):
        path = Path(path)
        if not path.is_absolute():
            path = self.cwd / path
        key = str(path)
        if key not in self.resolved:
            self.resolved[key] = path.resolve()
        return self.resolved[key]

    def identity(self, roots):
        # Recompute resolution on every pass, including changed symlink targets.
        self.resolved = {}
        inventory = {}
        for root in self.loadpaths:
            inventory[str(root)] = {'directory': str(self.resolve(root)), 'exists': root.is_dir()}
            if not root.is_dir():
                continue
            for folder, dirs, files in os.walk(root, followlinks=False):
                # Conservatively reject symlinked subdirectories rather than
                # silently omit modules from a resolution fingerprint.
                for name in dirs:
                    if (Path(folder)/name).is_symlink():
                        raise ValueError('Symlinked loadpath subdirectory requires explicit mapping: ' + str(Path(folder)/name))
                for name in files:
                    p = Path(folder)/name
                    if p.suffix not in ('.v', '.vo', '.vos', '.vok', '.cmxs', '.cma', '.ml', '.mllib', '.mlpack') and name != 'META':
                        continue
                    row = {'target': str(self.resolve(p))}
                    # rocq dep resolves object names but does not inspect proof
                    # bodies. Object bytes are separately hashed in snapshot.
                    if p.suffix not in ('.vo', '.vos', '.vok'):
                        row['sha256'] = sha(p)
                    inventory[str(p)] = row
        inputs = sorted(set(self.identity_files + self.theory_files + self.sexp_files))
        return {'schema': 1, 'roots': sorted(str(self.resolve(p)) for p in roots),
                'command': self.command, 'cwd': str(self.cwd), 'resolution': inventory,
                'inputs': {str(p): {'target': str(self.resolve(p)), 'sha256': sha(p)} for p in inputs},
                'environment': {k: os.environ.get(k) for k in
                    ('ROCQPATH', 'COQPATH', 'OCAMLPATH', 'COQLIB', 'ROCQLIB', 'CAML_LD_LIBRARY_PATH')}}

    def parse_graph(self, text, folder):
        graph = {}
        # Tokenize each RHS once and canonicalize each path once per pass.
        for line in text.replace('\\\n', ' ').splitlines():
            if ': ' not in line:
                continue
            lhs, rhs = line.split(': ', 1)
            tokens = shlex.split(rhs)
            deps = [str(self.resolve(folder / q)) for q in tokens if q.endswith('.vo')]
            resources = [str(self.resolve(folder / q)) for q in tokens if q.endswith(('.hex', '.cmxs', '.cma'))]
            for target in shlex.split(lhs):
                if target.endswith('.vo'):
                    graph[str(self.resolve(folder / target))] = {'deps': deps, 'resources': resources}
        return graph

    def hints(self):
        result = {}
        for p in self.theory_files:
            result.update(self.parse_graph(p.read_text(), p.parent))
        for p in self.sexp_files:
            text = p.read_text()
            strings = re.findall(r'"(?:[^"\\]|\\.)*"', text)
            if re.sub(r'"(?:[^"\\]|\\.)*"|[()\s]', '', text):
                raise ValueError('Unsupported Dune dependency record: ' + str(p))
            paths = [str(self.resolve(p.parent / json.loads(t))) for t in strings]
            unknown = [q for q in paths if not q.endswith(('.vo', '.hex', '.cmxs', '.cma'))]
            if unknown:
                raise ValueError('Unrecognized dependency kinds: ' + repr(unknown))
            obj = str(self.resolve(p.with_name(p.name.removesuffix('.deps.sexp') + '.vo')))
            result[obj] = {'deps': [q for q in paths if q.endswith('.vo')],
                           'resources': [q for q in paths if not q.endswith('.vo')]}
        return result

    @staticmethod
    def equivalent(a, b):
        return set(a['deps']) == set(b['deps']) and set(a['resources']) == set(b['resources'])

    def discover(self, roots):
        hints = self.hints()
        checked = {}
        calls = 0
        while True:
            pending, visited, needed = list(roots), set(), set()
            while pending:
                obj = str(self.resolve(pending.pop()))
                if obj in visited:
                    continue
                visited.add(obj)
                if obj not in checked:
                    needed.add(obj)
                record = checked.get(obj, hints.get(obj))
                if record is not None:
                    pending.extend(record['deps'])
            if not needed:
                return {k: checked[k] for k in sorted(visited)}, calls
            groups = defaultdict(list)
            for obj in sorted(needed):
                src = Path(obj).with_suffix('.v')
                if not src.is_file():
                    raise ValueError('Missing source for dependency discovery: ' + str(src))
                groups[tuple(self.dep_command(self.command, src))].append(str(src))
            for command, sources in groups.items():
                # Keep argument vectors comfortably below ARG_MAX, including
                # long workspace paths. Still hundreds of sources per process.
                for offset in range(0, len(sources), 128):
                    batch = sources[offset:offset+128]
                    proc = subprocess.run([*command, *batch], cwd=self.cwd,
                                          text=True, capture_output=True)
                    calls += 1
                    if proc.returncode or 'module-not-found' in proc.stderr:
                        raise ValueError('Batched rocq dependency scan failed:\n' + proc.stderr)
                    graph = self.parse_graph(proc.stdout, self.cwd)
                    for src in batch:
                        obj = str(self.resolve(Path(src).with_suffix('.vo')))
                        if obj not in graph:
                            raise ValueError('Dependency scanner omitted ' + obj)
                        if obj in hints and not self.equivalent(graph[obj], hints[obj]):
                            raise ValueError('Dune dependencies differ from fresh Rocq scan: ' + obj)
                        checked[obj] = graph[obj]

    def snapshot(self, roots, use_cache=True):
        started = time.monotonic()
        roots = list(map(Path, roots))
        identity = self.identity(roots)
        key = digest(identity)
        path = self.cache_dir / (key + '.json')
        hit = use_cache and path.is_file()
        calls = 0
        if hit:
            entry = json.loads(path.read_text())
            if entry['key'] != key or digest(entry['graph']) != entry['graph_sha256']:
                raise ValueError('Dependency cache entry is corrupted: ' + str(path))
            graph = entry['graph']
        else:
            graph, calls = self.discover(roots)
        objects = {}
        pending = list(roots)
        while pending:
            obj = self.resolve(pending.pop())
            if str(obj) in objects:
                continue
            row = graph[str(obj)]
            src = obj.with_suffix('.v')
            src_hash, obj_hash = sha(src), sha(obj)
            record = {'object_sha256': obj_hash, 'source_sha256': src_hash,
                      'direct_objects': row['deps'],
                      'resources': {p: sha(p) for p in row['resources']}}
            generation = src.with_suffix('.generation.json')
            if generation.exists():
                item = json.loads(generation.read_text())
                if item.get('generated_source_sha256') != src_hash or item.get('object_sha256') != obj_hash:
                    raise ValueError('Stale source generation receipt: ' + str(src))
                record['generation_receipt_sha256'] = sha(generation)
            if src_hash != sha(src) or obj_hash != sha(obj):
                raise ValueError('Dependency changed while hashing: ' + str(obj))
            objects[str(obj)] = record
            pending.extend(row['deps'])
        if set(objects) != set(graph):
            raise ValueError('Dependency cache contains unreachable nodes')
        if self.identity(roots) != identity:
            raise ValueError('Dependency discovery inputs changed during snapshot')
        if use_cache and not hit:
            self.cache_dir.mkdir(parents=True, exist_ok=True)
            entry = {'key': key, 'graph_sha256': digest(graph), 'graph': graph}
            fd, temp = tempfile.mkstemp(prefix='.pending-', dir=self.cache_dir)
            try:
                with os.fdopen(fd, 'w') as out:
                    json.dump(entry, out, sort_keys=True)
                os.replace(temp, path)
            finally:
                if os.path.exists(temp):
                    os.unlink(temp)
        return {'objects': objects, 'dynamic_dep_scans': calls,
                'discovery': {'cache_hit': hit, 'key': key, 'seconds': time.monotonic()-started,
                              'strategy': 'Dune hints plus independently checked batched Rocq graph'}}
