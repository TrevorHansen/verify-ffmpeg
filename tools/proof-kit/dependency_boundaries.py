#!/usr/bin/env python3
"""Lint declared source boundaries and enforce them on independently discovered closures.

This is not a sandbox for arbitrary Python/shell execution. Build recipes and
source imports are linted; the exact audit checks resolved compiled dependencies.
Documentation, provenance and historical receipts are not executable inputs.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


class Boundary:
    def __init__(self, root):
        self.root = Path(root).resolve()
        self.policy_path = self.root / 'dependency-policy.json'
        self.policy = json.loads(self.policy_path.read_text())
        if self.policy['schema'] != 1 or self.policy['kind'] not in ('native', 'proof-kit'):
            raise ValueError('Unsupported dependency boundary policy')
        self.projects = [(self.root / p).resolve() for p in self.policy['project_roots']]
        self.tool_roots = [(self.root / p).resolve() for p in self.policy.get('tool_roots',[])]
        self.externals = [(self.root / p).resolve() for p in self.policy['external_roots']]
        self.models = [(self.root / self.policy['model_root']).resolve()] if 'model_root' in self.policy else []
        self.files = {(self.root / p).resolve() for p in self.policy['external_files']}
        if self.root not in self.projects:
            raise ValueError('Policy must include its own project root')
        if self.policy['kind'] == 'proof-kit' and self.projects != [self.root]:
            raise ValueError('ProofKit cannot allow other project roots')

    def require(self, path, context, *, project_only=False, tool=False):
        path = Path(path)
        resolved = (path if path.is_absolute() else self.root / path).resolve()
        roots = self.projects if project_only else self.projects + self.externals + self.models
        if tool: roots = roots + self.tool_roots
        if not any(resolved.is_relative_to(p) for p in roots) and not (not project_only and resolved in self.files):
            raise ValueError(f'{context}: forbidden dependency {path} resolves to {resolved}')
        return resolved

    def closure(self, objects, command=(), cwd=None):
        """Check the full scanner snapshot, not just root objects or import text."""
        cwd = Path(cwd or self.root)
        def check(path, why):
            path = Path(path)
            return self.require(path if path.is_absolute() else cwd/path, why)
        if command:
            check(command[0], 'compiler')
        for i, flag in enumerate(command[:-1]):
            if flag in ('-R', '-Q', '-I', '-include', '-coqlib'):
                check(command[i+1], 'compiler load path')
        for name, item in objects.items():
            check(name, 'compiled object')
            check(Path(name).with_suffix('.v'), 'compiled source')
            for dep in item['direct_objects']:
                check(dep, f'{name} imports')
                if dep not in objects:
                    raise ValueError(f'Incomplete transitive closure: {name} -> {dep}')
            for dep in item['resources']:
                check(dep, f'{name} resource')
        return {'policy_sha256': sha(self.policy_path), 'objects': len(objects),
                'resolved_dependency_boundaries': 'passed'}


def code_only(text):
    # Remove nested Rocq comments while preserving strings for resource checks.
    result=[]; i=0; depth=0; quoted=False
    while i < len(text):
        if not quoted and text.startswith('(*', i): depth+=1; i+=2
        elif depth and text.startswith('*)', i): depth-=1; i+=2
        elif depth: i+=1
        else:
            if text[i]=='"': quoted=not quoted
            result.append(text[i]);i+=1
    if depth: raise ValueError('Unclosed Rocq comment')
    return ''.join(result)


def lint(root):
    b=Boundary(root);r=b.root;native=b.policy['kind']=='native'
    mapping=json.loads((r/'module-map.json').read_text())
    sources=[]
    if native:
        from native_project import paths, source_path
        selected=paths(r);config=json.loads((r/'project.json').read_text())
        b.require(selected['proofkit'], 'selected ProofKit', project_only=True)
        b.require(selected['lps'], 'selected model')
        b.require(selected['binary'], 'selected binary')
        manifest=json.loads((r/'source-manifest.json').read_text())
        for name in manifest['files']: b.require(r/name, 'local manifest input', project_only=True)
        for name in manifest['model_files']: b.require(selected['lps']/name, 'model manifest input')
        for name in manifest['build_inputs']: b.require(r/name, 'build input', project_only=True)
        for name in manifest['shared_files']: b.require(selected['proofkit']/Path(name).relative_to('proof-kit'), 'shared proof input', project_only=True)
        b.require(selected['tools'], 'selected tooling', tool=True)
        for name in manifest['shared_tools']: b.require(selected['tools']/Path(name).relative_to('tools/proof-kit'), 'shared tool input', tool=True)
        for item in mapping['bindings']:
            p=source_path(r,item['source']);b.require(p,'mapped source')
            if p.suffix=='.v': sources.append(p)
            b.require(r/item['target'],'mapped build target',project_only=True)
        namespaces={n.split('.')[0] for n in config['build']['theories'].values()}
    else:
        for item in mapping['modules'].values():
            b.require(r/item['source'], 'library source',project_only=True)
            b.require(r/item['target'], 'library target',project_only=True)
        sources=list((r/'theories').rglob('*.v'))+list((r/'backends').rglob('*.v'))+[r/'tests/Audit.v']
        namespaces={'ProofKit'}
        for p in (r/'adapters').rglob('*.json'):
            c=json.loads(p.read_text())
            for item in c.get('modules',{}).values():
                if 'fixture' in item: b.require(r/item['fixture'],'adapter fixture',project_only=True)
        for p in (r/'tests/fixtures').rglob('*'):
            b.require(p, 'test fixture',project_only=True)
    namespaces.update(b.policy['external_modules'])
    for p in sources:
        b.require(p,'proof source')
        text=code_only(p.read_text())
        for match in re.finditer(r'\b(?:From\s+([\w.]+)\s+)?Require\s+(?:(?:Import|Export)\s+)?([\w.\s]+?)\.(?=\s|$)',text):
            prefix=match[1]
            for name in match[2].split():
                top=(prefix or name).split('.')[0]
                # Unqualified imports can be siblings; exact resolution is audited.
                if (prefix or '.' in name) and top not in namespaces:
                    raise ValueError(f'{p}: forbidden import {prefix or ""} {name}')
        for name in re.findall(r'\b(?:Load|Add\s+(?:Rec\s+)?LoadPath)\s+"([^"]+)"',text):
            b.require(p.parent/name, f'{p} source load')
    # Dune recipes have literal path atoms plus generated variables. Check all
    # literal absolute/traversing paths; generated dependency resolution is audited.
    recipes=[r/'dune',r/'dune-project',*(r/'assembly').rglob('dune')]
    recipes += list((r/('audits' if native else 'tests')).glob('dune'))
    for p in recipes:
        if not p.exists(): continue
        b.require(p,'build recipe',project_only=True)
        text=re.sub(r';[^\n]*','',p.read_text())
        for quoted,plain in re.findall(r'"([^"\n]*)"|([^\s()"]+)',text):
            token=quoted or plain
            if '%{' not in token and (token.startswith('/') or '..' in Path(token).parts):
                b.require(p.parent/token,f'{p} recipe',tool=True)
    return {'status':'passed','scope':'declared source inputs, qualified imports, literal recipe paths; not arbitrary program I/O',
            'policy_sha256':sha(b.policy_path),'proof_sources':len(sources),'recipes':len(recipes)}


def audit_library(root):
    """Freshly discover all installed ProofKit modules and their transitive inputs."""
    import shutil
    import subprocess
    from rocq_actions import dep_command
    from rocq_dependencies import RocqDependencies
    b=Boundary(root);r=b.root
    if b.policy['kind']!='proof-kit':
        raise ValueError('Native projects enforce the closure in their exact typed audits')
    build=r/'_build/default'
    rocq=shutil.which('rocq')
    if not rocq: raise ValueError('rocq is required for a fresh dependency audit')
    b.require(rocq,'compiler')
    coqlib=Path(subprocess.check_output([rocq,'c','-where'],text=True).strip())
    command=[rocq,'compile','-boot','-R',str(coqlib/'theories'),'Corelib']
    for package in ['Stdlib','stdpp','Flocq','ReadFile','Ltac2','LinuxProcessSemantics']:
        command.extend(['-R',str(coqlib/'user-contrib'/package),package])
    command.extend(['-R',str(build/'assembly'),'ProofKit','-R',str(build/'tests'),'ProofKitAudit'])
    b.closure({},command,build)
    mapping=json.loads((r/'module-map.json').read_text())['modules']
    roots=[build/Path(v['target']).with_suffix('.vo') for v in mapping.values() if v.get('build',True)]
    roots.append(build/'tests/Audit.vo')
    if not all(p.is_file() for p in roots):
        raise ValueError('Build all full library objects before auditing dependencies')
    scanner=RocqDependencies(command,build,build/'boundary-dependency-cache',
        list(build.rglob('*.theory.d')),[],lambda cmd,source:dep_command(cmd,source)[:-1],
        policy_files=[b.policy_path,Path(__file__),r/'module-map.json'])
    snapshot=scanner.snapshot(roots)
    report=b.closure(snapshot['objects'],command,build)
    report.update(dependency_closure=snapshot['objects'],discovery=snapshot['discovery'],roots=list(map(str,roots)))
    return report


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path,required=True)
    parser.add_argument('--receipt',type=Path,help='Check recorded closure paths; does not freshly discover or verify it')
    parser.add_argument('--output',type=Path)
    parser.add_argument('--audit',action='store_true',help='Fresh full ProofKit dependency discovery; requires compiled library')
    args=parser.parse_args();report={'lint':lint(args.root)}
    if args.audit:
        report['audit']=audit_library(args.root)
    if args.receipt:
        receipt=json.loads(args.receipt.read_text())
        objects=receipt.get('dependency_closure',receipt.get('objects'))
        if not objects: raise ValueError('Receipt contains no dependency closure')
        report['recorded_closure']=Boundary(args.root).closure(objects)
        report['recorded_closure']['receipt_sha256']=sha(args.receipt)
    if args.output:
        args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(report,indent=2)+'\n')
    print('PASS: dependency boundaries:',args.root)


if __name__=='__main__': main()
