"""Content-keyed compiled audit artifacts; callers own policy and stability checks.

Publish only after the complete audit succeeds. On a hit the caller must still
parse reports and validate its current dependency snapshot. This is a local
build cache, with the same trusted-filesystem boundary as compiled objects.
"""
from pathlib import Path
import hashlib
import errno
import json
import os
import shutil
import tempfile


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


class AssumptionCache:
    def __init__(self, root, identity, names):
        self.root = Path(root)
        self.names = sorted(names)
        if not self.names or len(set(self.names)) != len(self.names) or any(Path(n).name != n or n in ('.', '..', 'manifest.json') for n in self.names):
            raise ValueError('Cache artifacts must be plain filenames')
        self.identity = {'schema': 1, 'cache_tool_sha256': sha(__file__),
                         'artifacts': self.names, 'inputs': identity}
        payload = json.dumps(self.identity, sort_keys=True, separators=(',', ':')).encode()
        self.key = hashlib.sha256(payload).hexdigest()
        self.entry = self.root / self.key

    def _manifest(self):
        if not self.entry.exists():
            return None
        manifest = json.loads((self.entry / 'manifest.json').read_text())
        if manifest['identity'] != self.identity or sorted(manifest['hashes']) != self.names:
            raise ValueError('Assumption cache identity mismatch: ' + self.key)
        for name, digest in manifest['hashes'].items():
            if sha(self.entry / name) != digest:
                raise ValueError('Assumption cache artifact changed: ' + name)
        return manifest

    def restore(self, output):
        manifest = self._manifest()
        if manifest is None:
            return None
        output = Path(output)
        output.mkdir(parents=True, exist_ok=True)
        for name in self.names:
            shutil.copyfile(self.entry / name, output / name)
        return {'key': self.key, 'hit': True, 'original_compile_command': manifest['command'],
                'artifact_hashes': manifest['hashes']}

    def publish(self, output, command):
        """Call only after report parsing and all before/after checks pass."""
        output = Path(output)
        self.root.mkdir(parents=True, exist_ok=True)
        temp = Path(tempfile.mkdtemp(prefix='.pending-', dir=self.root))
        try:
            for name in self.names:
                shutil.copyfile(output / name, temp / name)
            manifest = {'identity': self.identity, 'command': command,
                        'hashes': {n: sha(temp / n) for n in self.names}}
            (temp / 'manifest.json').write_text(json.dumps(manifest, indent=2) + '\n')
            # Concurrent successful publishers may produce different timings in
            # .aux files. Either complete entry is valid for these exact inputs.
            if self.entry.exists():
                self._manifest()
            else:
                try:
                    os.rename(temp, self.entry)
                except OSError as error:
                    if error.errno not in (errno.EEXIST, errno.ENOTEMPTY):
                        raise
                    self._manifest()
            return {'key': self.key, 'hit': False, 'original_compile_command': command,
                    'artifact_hashes': manifest['hashes']}
        finally:
            if temp.exists():
                shutil.rmtree(temp)
