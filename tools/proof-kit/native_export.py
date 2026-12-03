#!/usr/bin/env python3
"""Create a deterministic publication bundle from the configured native proof sources."""
import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tarfile
import tempfile
from native_project import paths

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def main():
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('--root',type=Path,required=True)
 parser.add_argument('--output',type=Path,required=True)
 args=parser.parse_args();ROOT=args.root.resolve();output=args.output.absolute()
 config=json.loads((ROOT/'project.json').read_text())['build'];pub=config['publication']
 if output.exists():raise ValueError('Refusing to overwrite an existing export')
 env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1')
 subprocess.run([sys.executable,str(ROOT/'check.py')],env=env,check=True)
 manifest=json.loads((ROOT/'source-manifest.json').read_text());selected=paths(ROOT)
 files=set(manifest['files'])|set(manifest['build_inputs'])|{'source-manifest.json','module-map.json','project.json','README.md','LAYOUT.md','BOUNDARIES.md','check.py','dune','dune-project','.gitignore'}
 inputs={ROOT/name:sha(ROOT/name) for name in files}
 for key in ('shared_files','shared_tools'):
  for name in manifest[key]:
   source=(selected['tools']/Path(name).relative_to('tools/proof-kit') if key=='shared_tools' else selected['proofkit']/Path(name).relative_to('proof-kit'));inputs[source]=sha(source)
 inputs[selected['binary']]=sha(selected['binary'])
 for name in manifest['model_files']:
  source=selected['lps']/name;inputs[source]=sha(source)
 with tempfile.TemporaryDirectory(prefix='proof-publication-') as temporary:
  bundle=Path(temporary);decoder=bundle/'decoders'/pub['name']
  for name in sorted(files):
   target=decoder/name;target.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(ROOT/name,target)
  for key in ('shared_files','shared_tools'):
   for name in manifest[key]:
    target=bundle/name;target.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(selected['tools']/Path(name).relative_to('tools/proof-kit') if key=='shared_tools' else selected['proofkit']/Path(name).relative_to('proof-kit'),target)
  binary=bundle/'harnesses'/selected['binary'].name;binary.parent.mkdir();shutil.copyfile(selected['binary'],binary)
  model_relative=Path('dependencies/linux-process-semantics')/manifest['lps_commit']
  for name in manifest['model_files']:
   target=bundle/model_relative/name;target.parent.mkdir(parents=True,exist_ok=True)
   shutil.copyfile(selected['lps']/name,target)
  publication_config=json.loads((ROOT/'project.json').read_text())
  publication_config.update(tools='../../tools/proof-kit',proofkit='../../proof-kit',binary='../../harnesses/'+selected['binary'].name,lps='../../'+str(model_relative))
  (decoder/'project.json').write_text(json.dumps(publication_config,indent=2)+'\n')
  boundary=json.loads((decoder/'dependency-policy.json').read_text())
  boundary.update(tool_roots=[publication_config['tools']],project_roots=['.',publication_config['proofkit']],model_root=publication_config['lps'],external_files=[publication_config['binary']])
  (decoder/'dependency-policy.json').write_text(json.dumps(boundary,indent=2)+'\n')
  # Make the generated copy visibly distinct from the maintained workspace.
  readme=decoder/'README.md'
  readme.write_text('> Generated publication copy. Maintained source: `' + pub['source_location'] + '`.\n\n' + readme.read_text())
  layout=decoder/'LAYOUT.md'
  layout.write_text('> Generated publication copy; the working source location below is authoritative.\n\n'+layout.read_text())
  # Paths differ between the workspace and publication. Only project/build
  # recipes and their integrity hashes change; proof/resource bytes do not.
  subprocess.run([sys.executable,str(bundle/'tools/proof-kit/native_layout.py'),'--root',str(decoder),'--write'],cwd=decoder,env=env,check=True)
  for name in manifest['build_inputs']:manifest['build_inputs'][name]=sha(decoder/name)
  manifest['publication_copy']=True
  (decoder/'source-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
  subprocess.run([sys.executable,str(decoder/'check.py')],cwd=decoder,env=env,check=True)
  members={str(p.relative_to(bundle)):p.read_bytes() for p in bundle.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
  hashes={n:hashlib.sha256(v).hexdigest() for n,v in sorted(members.items())}
  members['EXPORT_MANIFEST.json']=(json.dumps({'schema':1,'scope':'Generated publication copy; maintained source: '+pub['source_location'],'build':'cd decoders/'+pub['name']+' && python3 check.py --verify -j 2','files':hashes},indent=2,sort_keys=True)+'\n').encode()
  for source,digest in inputs.items():
   if sha(source)!=digest:raise ValueError('Source changed during export: '+str(source))
  output.parent.mkdir(parents=True,exist_ok=True)
  with output.open('xb') as stream,tarfile.open(fileobj=stream,mode='w',format=tarfile.PAX_FORMAT) as archive:
   for name,data in sorted(members.items()):
    entry=tarfile.TarInfo(name);entry.size=len(data);entry.mode=0o644;entry.mtime=entry.uid=entry.gid=0;entry.uname=entry.gname='';archive.addfile(entry,io.BytesIO(data))
 print('Exported',len(hashes),'files:',output)
 print('SHA256',sha(output))
if __name__=='__main__':main()
