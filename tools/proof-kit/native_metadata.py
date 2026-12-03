#!/usr/bin/env python3
"""Bind the existing shared metadata extractor to a configured native module."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--runtime', type=Path, required=True)
    parser.add_argument('--source', type=Path, required=True)
    parser.add_argument('--module', required=True)
    parser.add_argument('--extractor', type=Path, required=True)
    parser.add_argument('--name', required=True)
    args = parser.parse_args()
    runtime = Path(os.path.abspath(args.runtime))
    source = Path(os.path.abspath(args.source))
    command = json.loads(runtime.read_text())['command']
    for i in range(1, len(command)):
        if command[i-1] in ('-Q', '-R', '-I', '-include', '-native-output-dir', '-coqlib'):
            command[i] = str((runtime.parent / command[i]).resolve())
    work = Path(args.name + '.query').absolute()
    work.mkdir()
    request = work / 'request.json'
    request.write_text(json.dumps({
        'module': args.module, 'source': str(source),
        'object': str(source.with_suffix('.vo')), 'glob': str(source.with_suffix('.glob')),
        'command': command, 'output': str(Path(args.name + '.json').absolute()),
        'provenance': str(Path(args.name + '.provenance.json').absolute()),
        # The request must sit outside the private query directory per the
        # original extractor's provenance and non-overlap guard.
        'work_dir': str(work / 'check')}, indent=2) + '\n')
    subprocess.run([sys.executable, '-B', str(args.extractor), '--request', str(request)], check=True)


if __name__ == '__main__':
    main()
