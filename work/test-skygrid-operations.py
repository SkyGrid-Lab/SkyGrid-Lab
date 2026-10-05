import sys,json,urllib.request
c=json.load(sys.stdin)
base='https://starlink.skygridlab.com/monitoring'
req=urllib.request.Request(base+'/login',data=json.dumps(c).encode(),headers={'Content-Type':'application/json'})
with urllib.request.urlopen(req,timeout=20) as r: session=json.load(r)['token']
try:
 with urllib.request.urlopen(urllib.request.Request(base+'/admin',headers={'Authorization':'Bearer '+session}),timeout=20) as r: data=json.load(r)
 ops=data.get('operations')
 assert ops and not ops['applications'].get('error'),'No app observations'
 assert len(ops['applications']['snapshots'])==6,'Expected six VM observations'
 assert len(ops['mail']['hours'])==24,'Expected 24 mail history buckets'
 print('Operations verified: six VMs,',len(data['alerts']),'alerts, mail queue',ops['mail']['queued'],'and live app observations')
 if '--save' in sys.argv:
  from pathlib import Path
  Path('outputs/services-expansion').mkdir(parents=True,exist_ok=True)
  Path('outputs/services-expansion/operations-observation.json').write_text(json.dumps(data,indent=2))
finally:
 with urllib.request.urlopen(urllib.request.Request(base+'/logout',data=b'',headers={'Authorization':'Bearer '+session}),timeout=20): pass
try:
 urllib.request.urlopen(base+'/admin',timeout=20)
 raise AssertionError('Admin endpoint exposed anonymously')
except urllib.error.HTTPError as e: assert e.code==401
print('Anonymous administrative access rejected')
