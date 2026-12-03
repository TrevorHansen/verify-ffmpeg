#!/usr/bin/env python3
"""Render/check explicit Dune source-assembly rules, preserving logical names.

Only Dune recipes are written. Maintained .v/.hex inputs stay in their semantic
source owners; Dune generates their logical layout inside _build.

Dependency discovery for the custom theories runs once per source change: the
`scan` action (copied into assembly/config) runs one `rocq dep` over every
custom module, as Dune does per theory with `.theory.d`, and the per-directory
`split` actions write each module's `.deps.sexp` from that result. A source
change therefore reruns one scan, not one scan per module; compile rules are
cut off when a `.deps.sexp` keeps its bytes.
"""
import argparse
from collections import defaultdict
import json
import os
from pathlib import Path
import re
import sys

SCAN = 'custom.deps.json'
SCAN_LOG = 'custom.dep.log'



def recipes(ROOT):
    from native_project import paths, source_path
    project = json.loads((ROOT / 'project.json').read_text())['build']
    THEORIES = project['theories']; CUSTOM = set(project['custom_theories'])
    mapping = json.loads((ROOT / 'module-map.json').read_text())
    assert mapping['schema'] == 1
    output = defaultdict(list)
    seen = set()
    requests = []
    depfiles = defaultdict(list)
    for item in mapping['bindings']:
        if not item.get('build', True):
            continue  # Vendored upstream Examples are not part of the model theory.
        target = Path(item['target'])
        assert target.parts[0] == 'assembly' and '..' not in target.parts
        assert str(target) not in seen, target
        seen.add(str(target))
        source = source_path(ROOT, item['source'])
        # Each source has one explicit Dune dependency, including canonical
        # shared sources rebuilt against the local c7 LPS theory.
        relative = os.path.relpath(source, ROOT / target.parent)
        output[target.parent / 'dune'].append(
            f'(rule (target {json.dumps(target.name)})\n'
            f' (deps {json.dumps(relative)})\n'
            ' (action (copy %{deps} %{target})))\n')
        if target.parts[1] in CUSTOM and target.suffix == '.v':
            module = THEORIES[target.parts[1]] + '.' + '.'.join(target.parts[2:])[:-2]
            request = Path('assembly/config') / (module + '.json')
            requests.append(request.name)
            driver = ROOT / 'assembly/config/rocq_actions.py'
            driver = os.path.relpath(driver, ROOT / target.parent)
            config = os.path.relpath(ROOT / request, ROOT / target.parent)
            depfile = target.with_suffix('.deps.sexp').name
            depfiles[target.parent].append(depfile)
            stem = target.stem
            output[target.parent / 'dune'].append(
                f'(rule (targets {stem}.vo {stem}.glob .{stem}.aux {stem}.compile.log)\n'
                f' (deps (sandbox none) {json.dumps(target.name)} {json.dumps(driver)} {json.dumps(config)} %{{bin:rocq}} (include {depfile}))\n'
                f' (action (run python3 -B %{{dep:{driver}}} compile --request {json.dumps(config)})))\n')
    for folder, names in sorted(depfiles.items()):
        scanner = os.path.relpath(ROOT / 'assembly/config/native_layout.py', ROOT / folder)
        scan = os.path.relpath(ROOT / 'assembly/config' / SCAN, ROOT / folder)
        output[folder / 'dune'].append(
            f'(rule (targets {" ".join(sorted(names))})\n'
            f' (deps (sandbox none) {json.dumps(scanner)} {json.dumps(scan)})\n'
            f' (action (run python3 -B %{{dep:{scanner}}} split --scan {json.dumps(scan)} {" ".join(sorted(names))})))\n')
    for folder, stanza in project['theory_stanzas'].items():
        if folder.split('/')[0] in CUSTOM:
            continue
        output[Path('assembly') / folder / 'dune'].insert(0, stanza)
    output[Path('assembly/dune')].append(
        '(alias (name sources) (deps\n'
        + '\n'.join(' ' + json.dumps(str(Path(p).relative_to('assembly')))
                    for p in sorted(seen)) + '))\n')
    output[Path('assembly/config/dune')].append(
        '(rule (targets runtime.json ' + ' '.join(sorted(requests)) + ')\n'
        ' (deps native_runtime.py ../../project.json ../../module-map.json %{bin:rocq})\n'
        ' (action (run python3 -B native_runtime.py --config ../../project.json --rocq %{bin:rocq} --mapping ../../module-map.json)))\n')
    output[Path('assembly/config/dune')].append(
        f'(rule (targets {SCAN} {SCAN_LOG})\n'
        ' (deps (sandbox none) native_layout.py rocq_actions.py runtime.json ' + ' '.join(sorted(requests)) + '\n'
        '       (alias ../sources) %{bin:rocq})\n'
        f' (action (run python3 -B native_layout.py scan --output {SCAN} --log {SCAN_LOG} ' + ' '.join(sorted(requests)) + ')))\n')
    for name in ['rocq_actions.py', 'rocq_metadata.py', 'native_audit.py', 'native_runtime.py', 'native_metadata.py', 'native_layout.py']:
        source = os.path.relpath(paths(ROOT)['tools'] / name, ROOT / 'assembly/config')
        output[Path('assembly/config/dune')].append(
            f'(rule (target {name}) (deps {json.dumps(source)})\n'
            ' (action (copy %{deps} %{target})))\n')
    metadata_outputs = []
    for item in mapping['bindings']:
        target = Path(item['target'])
        if target.parts[1] != project['metadata_folder'] or target.suffix != '.v':
            continue
        module = THEORIES[target.parts[1]] + '.' + '.'.join(target.parts[2:])[:-2]
        source = '../' + str(target.relative_to('assembly'))
        metadata_outputs.append(module + '.provenance.json')
        output[Path('assembly/meta/dune')].append(
            f'(rule (targets {module}.json {module}.provenance.json (dir {module}.query))\n'
            f' (deps (sandbox none) (env_var PROOF_PRODUCTION_ROOT) ../config/native_metadata.py ../config/rocq_metadata.py ../config/runtime.json\n'
            f'       {json.dumps(source)} {json.dumps(source[:-2]+".vo")} {json.dumps(source[:-2]+".glob")} {os.path.relpath(project["metadata_image"], "assembly/meta")})\n'
            f' (action (run python3 -B ../config/native_metadata.py --runtime ../config/runtime.json\n'
            f'              --extractor ../config/rocq_metadata.py --source {json.dumps(source)}\n'
            f'              --module {module} --name {module})))\n')
    output[Path('assembly/meta/dune')].append(
        '(alias (name metadata) (deps ' + ' '.join(sorted(metadata_outputs)) + '))\n')
    policies = json.loads((ROOT / 'audits/policy.json').read_text())
    manifest = json.loads((ROOT / 'source-manifest.json').read_text())
    shared_deps = [os.path.relpath(paths(ROOT)['tools'] / Path(n).relative_to('tools/proof-kit'), ROOT / 'audits') for n in manifest['shared_tools']]
    for mode, policy in policies.items():
        if not mode.replace('_', '').replace('-', '').isalnum():
            raise ValueError('Invalid audit mode: ' + mode)
        deps = ['../assembly/config/native_audit.py', 'policy.json', '../source-manifest.json', '../module-map.json', '../check.py', '../project.json', '../dependency-policy.json', '../assembly/config/runtime.json', '../assembly/Audits/' + policy['module'] + '.vo']
        deps.extend('../' + n for n in policy['additional_roots'])
        deps.extend(shared_deps)
        output[Path('audits/dune')].append(
            f'(rule (targets (dir {mode}))\n (deps (sandbox none) ' + ' '.join(json.dumps(n) for n in deps) + '\n (alias ../assembly/sources))\n'
            f' (action (run python3 -B ../assembly/config/native_audit.py {mode} --production-root %{{env:PROOF_PRODUCTION_ROOT=UNSET}} --output {mode})))\n')
    output[Path('audits/dune')].append('(alias (name verify) (deps ' + ' '.join(n + '/validation.json' for n in policies) + '))\n')
    return {str(path): '; Generated by proof-kit/tools/native_layout.py from module-map.json and project.json.\n'
            + '\n'.join(parts) for path, parts in output.items()}


def scan(arguments):
    """One rocq dep over all custom modules; record each module's .deps.sexp text."""
    parser = argparse.ArgumentParser(prog='native_layout.py scan')
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('--log', type=Path, required=True)
    parser.add_argument('requests', type=Path, nargs='+')
    args = parser.parse_args(arguments)
    import resource
    import rocq_actions as actions  # The copy beside this one in assembly/config.
    resource.setrlimit(resource.RLIMIT_STACK, (-1, -1))
    groups = defaultdict(list)
    for name in args.requests:
        data, base, source, build_root, cwd, command = actions.request(name)
        if not source.is_file():
            raise ValueError('Missing generated source: ' + str(source))
        depfile = actions.lexical(data['depfile'], base)
        key = tuple(actions.dep_command(command, source)[:-1])
        groups[key, str(cwd), str(build_root)].append((source, depfile))
    result = {}
    logs = []
    output_base = Path(os.path.abspath(args.output)).parent
    for (command, cwd, build_root), modules in sorted(groups.items()):
        cwd, build_root = Path(cwd), Path(build_root)
        stdout = actions.execute(list(command) + [str(s) for s, _ in modules], cwd, args.log,
                                 reject_missing_module=True)
        logs.append(args.log.read_text())
        lines = re.sub(r'\\\r?\n[ \t]*', ' ', stdout).splitlines()
        by_object = {}
        for line in lines:
            if not line.strip():
                continue
            target = actions.lexical(line.split(':', 1)[0].split()[0], cwd)
            if target.suffix != '.vo' or str(target) in by_object:
                raise ValueError('Unexpected rocq dep output line: ' + line[:300])
            by_object[str(target)] = line
        for source, depfile in modules:
            line = by_object.pop(str(source.with_suffix('.vo')), None)
            if line is None:
                raise ValueError('rocq dep printed no dependencies for ' + str(source))
            paths = actions.dependencies(line, cwd, build_root, depfile)
            key = os.path.relpath(depfile, output_base)
            result[key] = '(' + '\n '.join(json.dumps(p) for p in paths) + ')\n'
        if by_object:
            raise ValueError('rocq dep printed unrequested modules: ' + ', '.join(sorted(by_object)))
    args.log.write_text(''.join(logs))
    args.output.write_text(json.dumps(result, indent=1, sort_keys=True) + '\n')
    print('Dependency scan:', len(result), 'custom modules,', len(groups), 'rocq dep run(s)')


def split(arguments):
    """Write the named .deps.sexp files (in the working directory) from a scan."""
    parser = argparse.ArgumentParser(prog='native_layout.py split')
    parser.add_argument('--scan', type=Path, required=True)
    parser.add_argument('depfiles', nargs='+')
    args = parser.parse_args(arguments)
    scanned = json.loads(args.scan.read_text())
    base = Path(os.path.abspath(args.scan)).parent  # Lexical, as in rocq_actions.
    for name in args.depfiles:
        if '/' in name or not name.endswith('.deps.sexp'):
            raise ValueError('Expected a local .deps.sexp target: ' + name)
        key = os.path.relpath(os.path.abspath(name), base)
        if key not in scanned:
            raise ValueError('Dependency scan has no entry for ' + key)
        Path(name).write_text(scanned[key])


def main():
    if sys.argv[1:2] == ['scan']:
        return scan(sys.argv[2:])
    if sys.argv[1:2] == ['split']:
        return split(sys.argv[2:])
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, required=True)
    parser.add_argument('--write', action='store_true', help='Render recipe files; no proof sources are generated')
    args = parser.parse_args()
    ROOT = args.root.resolve()
    expected = recipes(ROOT)
    for relative, body in sorted(expected.items()):
        path = ROOT / relative
        if args.write:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(body)
        elif not path.exists() or path.read_text() != body:
            raise ValueError('Stale or missing Dune recipe: ' + relative)
    actual = {str(p.relative_to(ROOT)) for p in (ROOT / 'assembly').rglob('dune')} | {'audits/dune'}
    if actual != set(expected):
        raise ValueError('Unexpected assembly recipes: ' + repr(actual ^ set(expected)))
    print(f'PASS: {len(expected)} explicit Dune recipe files; logical namespaces retained')


if __name__ == '__main__':
    main()
