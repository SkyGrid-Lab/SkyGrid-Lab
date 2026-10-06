from pathlib import Path
import json,sys,re,base64,ast
root=Path('repositories/SkyGrid-Lab')
p=root/'work/Export-SkyGridBuildSources.py'
if p.exists():p.unlink()
m=root/'docs/source-manifest.json';data=json.loads(m.read_text());data['files']=[x for x in data['files'] if x['path']!='work/Export-SkyGridBuildSources.py'];m.write_text(json.dumps(data,indent=2)+'\n')
secrets=json.load(sys.stdin);needles=set()
for s in secrets:
 if len(s)<6:continue
 for variant in [s,base64.b64encode(s.encode()).decode(),base64.b64encode(s.encode('utf-16le')).decode()]:needles.add(variant.encode())
failures=[];count=0;pyerrors=[]
for p in root.rglob('*'):
 if not p.is_file() or '.git' in p.parts:continue
 content=p.read_bytes();count+=1
 if any(n in content for n in needles):failures.append(str(p.relative_to(root)))
 if re.search(rb'-----BEGIN (?:RSA |OPENSSH |EC |ENCRYPTED )?PRIVATE KEY-----\r?\n[A-Za-z0-9+/]',content):failures.append(str(p.relative_to(root)))
 if p.suffix=='.py':
  try:ast.parse(content.decode('utf-8-sig'))
  except SyntaxError:pyerrors.append(str(p.relative_to(root)))
print(json.dumps({'files_scanned':count,'known_secret_or_private_key_matches':sorted(set(failures)),'python_parse_errors':pyerrors,'manifest_entries':len(data['files'])}))
if failures or pyerrors:sys.exit(1)
