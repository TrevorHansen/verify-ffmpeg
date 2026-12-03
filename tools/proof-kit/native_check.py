#!/usr/bin/env python3
"""Check exported source integrity; optionally rebuild full native certificates.

The default is source/archive verification, not fresh kernel proof checking.
"""
import argparse,gzip,hashlib,json,os,re,subprocess,sys
from pathlib import Path
from native_project import paths, source_path
sha=lambda p:hashlib.sha256(Path(p).read_bytes()).hexdigest()
def code_only(text):
 out=[];i=0;depth=0;quoted=False
 while i<len(text):
  if depth:
   if text.startswith('(*',i):depth+=1;i+=2
   elif text.startswith('*)',i):depth-=1;i+=2
   else:i+=1
  elif quoted:
   if text[i]=='"':
    if i+1<len(text) and text[i+1]=='"':i+=2
    else:quoted=False;i+=1
   else:i+=1
  elif text.startswith('(*',i):depth=1;i+=2
  elif text[i]=='"':quoted=True;i+=1
  else:out.append(text[i]);i+=1
 if depth or quoted:raise ValueError('Unclosed source comment or string')
 return ''.join(out)
def verify(root):
 from dependency_boundaries import lint
 lint(root)
 D=Path(root).resolve();config=json.loads((D/'project.json').read_text())['build']
 m=json.loads((D/'source-manifest.json').read_text());assert m['lps_commit']==config['lps_commit']
 assert m['elf_sha256']==config['elf_sha256']
 for name,record in list(m['files'].items()) + [('@lps/'+n,r) for n,r in m['model_files'].items()]:
  p=source_path(D,name);assert not p.is_symlink() and sha(p)==record['sha256'],name
  if p.suffix=='.v':
   c=code_only(p.read_text());assert not re.search(r'\b(?:Admitted|admit)\b|Unset\s+(?:Guard|Positivity|Universe)\s+Checking',c),name
 for name,record in m.get('shared_files',{}).items():
  rel=Path(name);assert not rel.is_absolute() and '..' not in rel.parts and rel.parts[0]=='proof-kit',name
  assert rel.parts[1]=='theories' or rel.parts[1:4]==('backends','LPS',m['lps_commit']),name
  p=paths(D)["proofkit"]/rel.relative_to("proof-kit");assert not p.is_symlink() and sha(p)==record['sha256'],name
  c=code_only(p.read_text());assert not re.search(r'\b(?:Admitted|admit)\b|Unset\s+(?:Guard|Positivity|Universe)\s+Checking',c),name
 for name,digest in m.get('build_inputs',{}).items():
  rel=Path(name);assert not rel.is_absolute() and '..' not in rel.parts,name
  p=D/rel;assert not p.is_symlink() and sha(p)==digest,name
 for name,digest in m.get('shared_tools',{}).items():
  rel=Path(name);assert not rel.is_absolute() and '..' not in rel.parts and rel.parts[:2]==('tools','proof-kit'),name
  p=paths(D)["tools"]/rel.relative_to("tools/proof-kit");assert not p.is_symlink() and sha(p)==digest,name
 mapping=json.loads((D/'module-map.json').read_text());assert mapping['schema']==1
 seen=set();bound=set()
 for item in mapping['bindings']:
  target=Path(item['target']);assert not target.is_absolute() and '..' not in target.parts and target.parts[0]=='assembly'
  assert item['target'] not in seen;seen.add(item['target'])
  source=item['source']
  if source.startswith('@proof-kit/'):
   rel=source.removeprefix('@');assert rel in m['shared_files'],source
   assert item['sha256']==m['shared_files'][rel]['sha256']
  elif source.startswith('@lps/'):
   rel=source.removeprefix('@lps/');assert rel in m['model_files'],source
   assert item['sha256']==m['model_files'][rel]['sha256']
  else:
   assert source in m['files'] and item['sha256']==m['files'][source]['sha256'],source
  assert source not in bound;bound.add(source)
 required={p for p in m['files'] if p.endswith(('.v','.hex'))}|{'@'+p for p in m['shared_files']}|{'@lps/'+p for p in m['model_files'] if p.endswith(('.v','.hex'))}
 assert required==bound,('Unbound production source/resource',required^bound)
 assert not list((D/'assembly').rglob('*.v')) and not list((D/'assembly').rglob('*.hex')),'Assembly must contain recipes only'
 subprocess.run([sys.executable,str(paths(D)['tools']/'native_layout.py'),'--root',str(D)],check=True)
 expected={p for p in m['files'] if p.endswith(('.v','.hex'))};actual={str(p.relative_to(D)) for p in D.rglob('*') if p.suffix in ('.v','.hex') and not any(part.startswith('_build') for part in p.relative_to(D).parts[:-1])}
 assert expected==actual,('Unmanifested/missing source or resource',actual^expected)
 expected={p for p in m['model_files'] if p.endswith(('.v','.hex'))}
 actual={str(p.relative_to(paths(D)['lps'])) for p in paths(D)['lps'].rglob('*') if p.suffix in ('.v','.hex')}
 assert expected==actual,('Unmanifested/missing model source or resource',actual^expected)
 binary=paths(D)['binary'];assert sha(binary)==m['elf_sha256']
 print('PASS: proof-source/resource integrity, pinned model and existing ELF identity')
 print('This source check does not freshly compile the proof.')
 return m
def main(root):
 from dependency_boundaries import lint
 lint(root)
 D=Path(root).resolve();config=json.loads((D/'project.json').read_text())['build'];TARGETS=config['targets']
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--build',action='store_true');p.add_argument('--metadata',action='store_true',help='Build full certificates and extract declaration metadata');p.add_argument('--verify',action='store_true',help='Build full certificates, extract metadata and run the configured dependency-tracked exact audits');p.add_argument('--describe',action='store_true');p.add_argument('-j','--jobs',type=int,default=min(24,os.cpu_count() or 1));p.add_argument('--export',type=Path);p.add_argument('--boundaries',type=Path);p.add_argument('--write-layout',action='store_true');a=p.parse_args()
 shared=paths(D)['tools']
 if a.write_layout:
  subprocess.run([sys.executable,str(shared/'native_layout.py'),'--root',str(D),'--write'],check=True);return
 verify(D)
 if a.export:
  subprocess.run([sys.executable,str(shared/'native_export.py'),'--root',str(D),'--output',str(a.export)],check=True);return
 if a.boundaries:
  subprocess.run([sys.executable,str(shared/'native_boundaries.py'),'--root',str(D),'--output',str(a.boundaries)],check=True);return
 assert 1<=a.jobs<=64
 if a.describe or a.build or a.verify or a.metadata:
  import resource
  resource.setrlimit(resource.RLIMIT_STACK,(-1,-1))
  env=dict(os.environ,DUNE_CACHE='enabled',DUNE_CACHE_STORAGE_MODE='copy',PROOF_PRODUCTION_ROOT=str(D))
  # rocq dep must see every generated theory source before resolving qualified
  # imports. Otherwise a missing Exp source can resolve to NativeWorld.Exp and
  # produce a spurious self-cycle. This phase compiles no proof objects.
  subprocess.run(['dune','build','--root',str(D),'--sandbox','none','--display','short','-j',str(a.jobs),'@assembly/sources'],cwd=D,env=env,check=True)
  if a.build or a.verify or a.metadata:command=['dune','build','--root',str(D),'--sandbox','none','--display','short','-j',str(a.jobs),*TARGETS]
  else:command=['dune','describe','rules','--root',str(D),'--recursive',*TARGETS]
  r=subprocess.run(command,cwd=D,env=env)
  if r.returncode:raise SystemExit(r.returncode)
  if a.metadata or a.verify:
   r=subprocess.run(['dune','build','--root',str(D),'--sandbox','none','--display','short','-j',str(a.jobs),'@assembly/meta/metadata'],cwd=D,env=env)
   if r.returncode:raise SystemExit(r.returncode)
  if a.verify:
   r=subprocess.run(['dune','build','--root',str(D),'--sandbox','none','--display','short','-j',str(a.jobs),'@audits/verify'],cwd=D,env=env)
  raise SystemExit(r.returncode)
if __name__=='__main__':
 raise SystemExit('Use the project check.py entrypoint.')
