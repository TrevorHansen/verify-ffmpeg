#!/usr/bin/env python3
"""Project entrypoint; build and verification machinery lives in shared tools.

`--top` compiles only Final/ZERO12VFinal.v (the top theorem) and its closure.

Before the shared engine runs, two ZERO12V-root checks run and must pass:
  - tools/ffmpeg-main/regenerate_image.py --check: every image-layer file regenerates byte-identically from the
    inputs recorded in regeneration.json, whose ELF hash must equal project.json's;
  - tools/proof-kit/native_layers.py: layer membership, import direction, direct-model-import and address hygiene.
"""
import json
from pathlib import Path
import subprocess
import sys

if __name__ == '__main__':
    root = Path(__file__).resolve().parent
    config = json.loads((root / 'project.json').read_text())
    tools = (root / config['tools']).resolve()
    if '--write-layout' not in sys.argv and '--skip-local' not in sys.argv:
        subprocess.run([sys.executable, str(tools.parent / 'ffmpeg-main/regenerate_image.py'), '--root', str(root), '--check'], check=True)
        subprocess.run([sys.executable, str(tools / 'native_layers.py'), '--root', str(root)], check=True)
    if '--top' in sys.argv:
        # Fast target: the top theorem, its premises and their closure only (no audits).
        import os, resource
        sys.path.insert(0, str(tools))
        from native_check import verify
        verify(root)
        resource.setrlimit(resource.RLIMIT_STACK, (-1, -1))
        env = dict(os.environ, DUNE_CACHE='enabled', DUNE_CACHE_STORAGE_MODE='copy', PROOF_PRODUCTION_ROOT=str(root))
        base = ['dune', 'build', '--root', str(root), '--sandbox', 'none', '--display', 'short', '-j', '2']
        subprocess.run(base + ['@assembly/sources'], cwd=root, env=env, check=True)
        subprocess.run(base + ['assembly/NativeWorld/ZERO12V/Final/ZERO12VFinal.vo'], cwd=root, env=env, check=True)
        print('PASS: top theorem ZERO12VFinal.zero12v_top compiled')
        raise SystemExit(0)
    sys.argv = [a for a in sys.argv if a != '--skip-local']
    sys.path.insert(0, str(tools))
    from native_check import main
    main(root)
