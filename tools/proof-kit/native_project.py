"""Resolve explicit workspace/publication dependency locations."""
import json
from pathlib import Path

def paths(root):
    root=Path(root).resolve()
    config=json.loads((root/'project.json').read_text())
    if config.get('schema') != 4 or set(config) != {'schema','proofkit','tools','binary','lps','build','boundaries'}:
        raise ValueError('Unsupported project path configuration')
    return {key:(root/config[key]).resolve() for key in ('proofkit','tools','binary','lps')}


def source_path(root, name):
    """Resolve explicit source owners; never fall back to an old location."""
    for prefix, owner in (('@proof-kit/', 'proofkit'), ('@lps/', 'lps')):
        if name.startswith(prefix):
            relative = Path(name.removeprefix(prefix))
            if relative.is_absolute() or '..' in relative.parts:
                raise ValueError('Invalid source path: ' + name)
            return paths(root)[owner] / relative
    relative = Path(name)
    if relative.is_absolute() or '..' in relative.parts or name.startswith('@'):
        raise ValueError('Invalid local source path: ' + name)
    return Path(root) / relative
