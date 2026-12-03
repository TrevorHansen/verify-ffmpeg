#!/usr/bin/env python3
"""Check the project-selected import boundaries using full compiled objects.

The policy specifies particular cuts, not a universal architectural prohibition.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    root = args.root.resolve()
    policy = json.loads((root / 'project.json').read_text())['boundaries']
    graph, objects = {}, {}
    for path in (root / '_build/default/assembly').rglob('*.glob'):
        if not path.with_suffix('.vo').is_file():
            continue
        lines = path.read_text().splitlines()
        names = [line[1:] for line in lines if line.startswith('F')]
        if len(names) != 1:
            continue
        name = names[0]
        graph[name] = {match[1] for line in lines
                       if (match := re.match(r'R\d+:\d+ (\S+) .* lib$', line))}
        objects[name] = path.with_suffix('.vo')
    for name in policy['required_modules']:
        if name not in graph:
            raise ValueError('Missing compiled module: ' + name)
    report = {'scope': policy['scope'], 'checks': {}, 'objects': {}}
    for check in policy['checks']:
        name = check['module']
        if name not in graph:
            raise ValueError('Missing compiled module: ' + name)
        reached, todo = set(), [name]
        while todo:
            current = todo.pop()
            if current in reached:
                continue
            reached.add(current)
            todo.extend(graph.get(current, ()))
        if check['depth'] not in ('direct', 'transitive'):
            raise ValueError('Unknown boundary depth')
        selected = graph[name] if check['depth'] == 'direct' else reached
        forbidden = set(check['forbidden'])
        if selected & forbidden:
            raise ValueError((name, sorted(selected & forbidden)))
        report['checks'][name] = dict(check, closure=sorted(reached),
                                     transitive_forbidden=sorted(reached & forbidden))
    for name in set(policy['required_modules']) | set(report['checks']):
        report['objects'][name] = hashlib.sha256(objects[name].read_bytes()).hexdigest()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2) + '\n')
    print('PASS:', len(report['checks']), 'configured compiled import-boundary checks')


if __name__ == '__main__':
    main()
