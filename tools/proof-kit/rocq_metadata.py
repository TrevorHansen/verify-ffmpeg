#!/usr/bin/env python3
"""Extract schema-5 declaration metadata after a full object exists; never build dependencies."""
import sys
sys.dont_write_bytecode=True
from pathlib import Path
import argparse,hashlib,json,re,resource,subprocess,shutil,os

def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def rows(glob):
 result=[]
 source=Path(glob).with_suffix('.v').read_bytes()
 for line in Path(glob).read_text().splitlines():
  m=re.match(r'(def|prf|rec|ind|constr|proj|class|inst)\s+(\d+):\d+ (\S+) (\S+)$',line)
  if not m:continue
  # Rocq records an anonymous Goal in .glob even when Abort exports no value.
  # Exclude only the exact source-backed diagnostic form; keep real anonymous
  # theorems, named declarations and every other missing-name failure strict.
  if (re.fullmatch(r'Unnamed_thm\d*',m[4]) and
      re.match(rb'Goal\s+True\.\s+idtac\s+"(?:[^"]|"")*"\.\s+Abort\.',source[int(m[2]):])):
   continue
  result.append((m[1],m[4] if m[3]=='<>' else m[3]+'.'+m[4]))
 return list(dict.fromkeys(result))
def query(module,declarations):
 s='From NativeWorld Require Import NativeRunImage.\nRequire '+module+'.\n'
 for _,name in declarations:
  s+=f'Goal True. let T := type of @{module}.{name} in lazymatch T with forall (_ : NativeRunImage), _ => idtac "PARAM::{name}" | _ => idtac "PURE::{name}" end. Abort.\nGoal True. let T := type of @{module}.{name} in let S := type of T in lazymatch S with Prop => idtac "PROOF::{name}" | _ => idtac "DATA::{name}" end. Abort.\nGoal True. idtac "ABOUT::{name}". Abort.\nAbout {module}.{name}.\n'
 return s
def parse(module,source,obj,glob,text):
 declarations=rows(glob);expected={n for _,n in declarations}
 def labels(prefix):return re.findall('^'+prefix+r'::([^\n]+)',text,re.M)
 for left,right in [('PARAM','PURE'),('PROOF','DATA')]:
  values=labels(left)+labels(right)
  if len(values)!=len(expected) or set(values)!=expected:raise ValueError('Missing or duplicate metadata labels '+left+'/'+right)
 if len(labels('ABOUT'))!=len(expected) or set(labels('ABOUT'))!=expected:raise ValueError('Missing/duplicate About markers')
 proofs=set(labels('PROOF'));params=set(labels('PARAM'));arguments={}
 for name in params:
  section=text.split('ABOUT::'+name+'\n',1)[1].split('ABOUT::',1)[0]
  match=re.search(r'^Arguments[^\S\n]+\S+([^\n]*(?:\n[ \t]+[^\n]*)*)',section,re.M|re.S)
  if match:
   args=' '.join(match[1].split())
   if args[:1] in ('{','['):
    close='}' if args[0]=='{' else ']';end=args.index(close);bits=args[1:end].split()[1:]
    args=(args[0]+' '.join(bits)+close if bits else '')+' '+args[end+1:]
   elif args.startswith('('):args=args[args.index(')')+1:]
   else:args=args.split(None,1)[1] if ' ' in args else ''
   arguments[name]=args.strip()
 return {'schema':5,'arguments':arguments,'module':module,'declarations':[{'kind':k,'name':n,'parametric':n in params,'proof':n in proofs} for k,n in declarations]}
def main():
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('--request',type=Path,required=True);a=p.parse_args();rp=Path(os.path.abspath(a.request));r=json.loads(rp.read_text());base=rp.parent
 path=lambda k:(base/r[k]).resolve()
 source=path('source');obj=path('object');glob=path('glob');output=Path(os.path.abspath(base/r['output']));module=r['module']
 if not re.fullmatch(r'NativeWorld(?:\.[A-Za-z_][\w\x27]*)+',module):raise ValueError('Expected explicit NativeWorld logical module')
 inputs={str(x):sha(x) for x in [rp,source,obj,glob,Path(__file__).resolve()]}
 provenance=Path(os.path.abspath(base/r['provenance']));work=Path(os.path.abspath(base/r['work_dir']))
 if output==provenance or any(str(p) in inputs for p in [output,provenance]):raise ValueError('Outputs overlap inputs')
 if any(p.is_relative_to(work) for p in [source,obj,glob,rp]):raise ValueError('Query work directory contains an input')
 declarations=rows(glob);s=query(module,declarations)
 resource.setrlimit(resource.RLIMIT_STACK,(-1,-1))
 # Declare work_dir as a Dune directory target. All query artifacts stay inside it.
 # The original proof object must already be reachable through command loadpaths.
 work.mkdir(parents=True,exist_ok=True)
 q=work/'MetadataQuery.v';q.write_text(s)
 command=[x for x in r['command'] if x!='-time']
 # Resolve supplied path flags before changing cwd into the private query directory.
 for i in range(1,len(command)):
  if command[i-1] in ('-Q','-R','-I','-include','-native-output-dir'):
   command[i]=str((base/command[i]).resolve())
 if '/' in command[0]:command[0]=str((base/command[0]).resolve())
 command+=['-Q',str(work),'NativeDuneMetadataQuery',str(q)]
 executable=Path(shutil.which(command[0]) or command[0]).resolve();inputs[str(executable)]=sha(executable)
 result=subprocess.run(command,cwd=work,capture_output=True,text=True)
 text=result.stdout+result.stderr;log=work/'MetadataQuery.log';log.write_text(text)
 if result.returncode:raise ValueError('Metadata query failed: '+str(log)+'\n'+text)
 d=parse(module,source,obj,glob,text)
 for n,h in inputs.items():
  if sha(n)!=h:raise ValueError('Metadata input changed: '+n)
 evidence={'module':module,'source_sha256':sha(source),'object_sha256':sha(obj),'glob_sha256':sha(glob),'inputs':inputs,'query_sha256':sha(q),'query_log_sha256':sha(log),'query_object_sha256':sha(q.with_suffix('.vo')),'command':command,'compiler_executable':str(executable),'compiler_executable_sha256':sha(executable),'status':'metadata extracted from existing full object; dependencies not built'}
 # Identical semantic JSON is byte-stable even if its proof objects change.
 semantic=json.dumps(d,indent=2)+'\n';output.parent.mkdir(parents=True,exist_ok=True)
 if not output.exists() or output.read_text()!=semantic:output.write_text(semantic)
 provenance.parent.mkdir(parents=True,exist_ok=True);provenance.write_text(json.dumps(evidence,indent=2)+'\n')
 print('Metadata only:',module,'->',output)
if __name__=='__main__':main()
