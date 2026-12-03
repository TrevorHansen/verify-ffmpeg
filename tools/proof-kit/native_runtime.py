#!/usr/bin/env python3
"""Generate logical loadpaths and per-module actions from project configuration."""
import argparse
import json
from pathlib import Path
import subprocess

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rocq', required=True)
    parser.add_argument('--mapping', type=Path, required=True)
    parser.add_argument('--config', type=Path, required=True)
    args = parser.parse_args()
    project = json.loads(args.config.read_text())['build']
    THEORIES = project['theories']; CUSTOM = set(project['custom_theories'])
    config = subprocess.check_output([args.rocq, 'compile', '-config'], text=True)
    settings = dict(line.split('=', 1) for line in config.splitlines() if '=' in line)
    coqlib = Path(settings['COQLIB'])
    command = [args.rocq, 'compile', '-q', '-w', '-all',
               '-native-compiler', 'ondemand', '-boot',
               '-R', str(coqlib / 'theories'), 'Corelib']
    for package in ['Stdlib', 'stdpp', 'Flocq', 'ReadFile', 'Ltac2']:
        location = coqlib / 'user-contrib' / package
        if not location.is_dir():
            raise ValueError('Missing required theory: ' + str(location))
        command.extend(['-Q', str(location), package])
    for folder, logical in THEORIES.items():
        command.extend(['-Q', '../' + folder, logical])
    runtime = {'command': command, 'build_root': '../..',
               'working_directory': '../..',
               'lps_pin': project['lps_commit']}
    Path('runtime.json').write_text(json.dumps(runtime, indent=2) + '\n')
    mapping = json.loads(args.mapping.read_text())
    for item in mapping['bindings']:
        target = Path(item['target'])
        if target.parts[1] not in CUSTOM or target.suffix != '.v':
            continue
        module = THEORIES[target.parts[1]] + '.' + '.'.join(target.parts[2:])[:-2]
        source = '../' + str(target.relative_to('assembly'))
        request = dict(runtime, source=source,
                       depfile=source[:-2] + '.deps.sexp',
                       dep_log=source[:-2] + '.dep.log',
                       compile_log=source[:-2] + '.compile.log')
        Path(module + '.json').write_text(json.dumps(request, indent=2) + '\n')


if __name__ == '__main__':
    main()
