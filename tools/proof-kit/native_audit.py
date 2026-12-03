#!/usr/bin/env python3
"""Audit a native certificate project using its explicit typed-gate policy.

Run only after Dune has compiled the typed gate and the graph is stable. All
outputs belong under _build; no historical receipts are input to this checker.
"""
import argparse
import datetime
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import resource
import sys



def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', help='Named entry in the project audit policy')
    parser.add_argument('--output', type=Path, required=True)
    parser.add_argument('-j', '--jobs', type=int, default=4)
    parser.add_argument('--no-cache', action='store_true')
    parser.add_argument('--production-root', type=Path, required=True)
    args = parser.parse_args()
    ROOT = args.production_root.resolve()
    selected = json.loads((ROOT / 'project.json').read_text())
    SHARED = (ROOT / selected['tools']).resolve()
    sys.path.insert(0, str(SHARED))
    from parallel_assumptions import run_parallel_assumptions
    from rocq_actions import dep_command
    from rocq_dependencies import RocqDependencies
    import parallel_assumptions
    import rocq_dependencies
    import verification
    resource.setrlimit(resource.RLIMIT_STACK, (-1, -1))
    output = Path(os.path.abspath(args.output))
    if output.exists():
        raise ValueError('Preserve prior audits; choose a new output directory')
    if not output.is_relative_to(ROOT / '_build'):
        raise ValueError('Audit output must be inside this production _build')
    import native_check
    from dependency_boundaries import Boundary
    boundary = Boundary(ROOT)
    manifest = native_check.verify(ROOT)
    project = json.loads((ROOT / 'project.json').read_text())['build']
    policies = json.loads((ROOT / 'audits/policy.json').read_text())
    policy = policies[args.mode]
    gate = ROOT / 'audits' / (policy['module'] + '.v')
    if sha(gate) != policy['typed_source_sha256']:
        raise ValueError('Exact typed gate changed without policy review')
    build = ROOT / '_build/default'
    config = build / 'assembly/config'
    runtime_path = config / 'runtime.json'
    runtime = json.loads(runtime_path.read_text())
    if runtime['lps_pin'] != manifest['lps_commit']:
        raise ValueError('Runtime LPS pin differs from the source manifest')
    command = list(runtime['command'])
    for i in range(1, len(command)):
        if command[i-1] in ('-Q', '-R', '-I', '-include', '-coqlib'):
            command[i] = os.path.abspath(config / command[i])
    root = build / 'assembly/Audits' / (policy['module'] + '.vo')
    roots = [root]
    roots.extend(build / name for name in policy['additional_roots'])
    if not all(p.is_file() for p in roots):
        raise ValueError('Compile the full typed audit gates before running this audit')
    tools = [Path(__file__), ROOT / 'check.py', ROOT / 'audits/policy.json',
             ROOT / 'source-manifest.json', ROOT / 'module-map.json', ROOT / 'project.json',
             ROOT / 'dependency-policy.json',
             Path(command[0]), runtime_path]
    tools.extend(SHARED / Path(name).relative_to('tools/proof-kit') for name in manifest['shared_tools'])
    executable_directory = Path(command[0]).parent
    tools.extend(executable_directory / name for name in
                 ['coqc', 'coqdep', 'rocqworker', 'ocamlc', 'ocamlopt']
                 if (executable_directory / name).is_file())
    findlib_metadata = list((executable_directory.parent / 'lib').rglob('META'))
    tools.extend(findlib_metadata)
    tools_before = {str(p): sha(p) for p in tools}
    theory_files = [p for p in (build / 'assembly').rglob('*.theory.d')
                    if p.parent.name not in project['custom_theories']]
    def dependency_command(cmd, source):
        result = dep_command(cmd, source)[:-1]
        # Installed packages such as Flocq compiled their own files with -R.
        # Reopen only that external source package while scanning its sources;
        # keep the production namespaces explicit to avoid alias collisions.
        candidates = []
        for i, flag in enumerate(cmd[:-2]):
            if flag not in ('-Q', '-R'):
                continue
            directory = Path(cmd[i+1]).resolve()
            if not directory.is_relative_to(build) and source.is_relative_to(directory):
                candidates.append((len(directory.parts), directory, cmd[i+2]))
        if candidates:
            _, directory, logical = max(candidates)
            result.extend(['-R', str(directory), logical])
        return result
    scanner = RocqDependencies(command, build, build / 'audit-dependency-cache',
                               theory_files, list((build / 'assembly').rglob('*.deps.sexp')),
                               dependency_command,
                               policy_files=tools, metadata_files=findlib_metadata)
    boundary.closure({}, command, build)
    before = scanner.snapshot(roots, use_cache=not args.no_cache)
    dependency_boundary = boundary.closure(before['objects'], command, build)
    mapping = json.loads((ROOT / 'module-map.json').read_text())
    bindings = {str(build / item['target']): item['sha256']
                for item in mapping['bindings'] if item.get('build', True)}
    allowed_external = [Path(command[i+1]).resolve() for i, flag in enumerate(command[:-1])
                        if flag in ('-R', '-Q') and not Path(command[i+1]).is_relative_to(build)]
    for name, item in before['objects'].items():
        path = Path(name)
        if path.is_relative_to(build):
            source = str(path.with_suffix('.v'))
            if source in bindings:
                if item['source_sha256'] != bindings[source]:
                    raise ValueError('Compiled source differs from its maintained source: ' + source)
            elif source not in {str(build / name) for name in project['generated_sources']}:
                raise ValueError('Unbound generated source in production closure: ' + source)
        elif not any(path.is_relative_to(directory) for directory in allowed_external):
            raise ValueError('Development/foreign object in production closure: ' + name)
        if not path.is_relative_to(build) and 'LinuxProcessSemantics' in path.parts:
            raise ValueError('Installed LPS object used instead of the pinned source model')
        for resource_path, digest in item['resources'].items():
            resource_file = Path(resource_path)
            if resource_file.is_relative_to(build) and resource_file.suffix == '.hex':
                if bindings.get(str(resource_file)) != digest:
                    raise ValueError('Unbound image/model resource: ' + str(resource_file))
    output.mkdir(parents=True)
    terms = [policy['namespace'] + '.' + policy['module'] + '.' + term for term in policy['terms']]
    imports = 'Require ' + policy['namespace'] + '.' + policy['module'] + '.\n'
    queries = run_parallel_assumptions(output / 'queries', terms, imports, command,
                                      jobs=args.jobs, allowed=policy['allowed_assumptions'],
                                      cwd=build)
    after = scanner.snapshot(roots, use_cache=not args.no_cache)
    boundary.closure(after['objects'], command, build)
    if before['objects'] != after['objects'] or tools_before != {str(p): sha(p) for p in tools}:
        raise ValueError('Proof dependencies or policies changed during the audit')
    native_check.verify(ROOT)
    receipt = {'status': 'checked; exact typed gate and fresh strict assumption queries passed',
               'mode': args.mode, 'finished_utc': datetime.datetime.now(datetime.timezone.utc).isoformat(),
               'lps_commit': manifest['lps_commit'], 'elf_sha256': manifest['elf_sha256'],
               'scope': manifest['scope'],
               'typed_gate': str(gate), 'typed_gate_sha256': sha(gate),
               'typed_gate_object_sha256': sha(root), 'dependency_closure': before['objects'],
               'dependency_discovery_before': before['discovery'],
               'dependency_discovery_after': after['discovery'],
               'fresh_queries': queries, 'stable_policy_and_tool_hashes': tools_before,
               'dependency_boundary': dependency_boundary,
               'no_development_tree_objects': True, 'assumed_implementation_contracts_added': False}
    (output / 'validation.json').write_text(json.dumps(receipt, indent=2) + '\n')
    print('PASS:', args.mode, len(before['objects']), 'recursive objects;', len(terms), 'fresh reports')


if __name__ == '__main__':
    main()
