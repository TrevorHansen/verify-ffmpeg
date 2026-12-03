#!/usr/bin/env python3
"""Project entrypoint; build and verification machinery lives in shared tools."""
import json
from pathlib import Path
import sys

if __name__ == '__main__':
    root = Path(__file__).resolve().parent
    config = json.loads((root / 'project.json').read_text())
    sys.path.insert(0, str((root / config['tools']).resolve()))
    from native_check import main
    main(root)
