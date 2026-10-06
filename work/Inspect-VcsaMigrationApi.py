import json,sys,ssl,urllib.request,base64
cfg=json.load(sys.stdin)
ctx=ssl.create_default_context(cafile='work/vcenter-vmca.pem')
base='https://192.168.1.135'
auth=base64.b64encode((cfg['username']+':'+cfg['password']).encode()).decode()
req=urllib.request.Request(base+'/rest/com/vmware/cis/session',data=b'',headers={'Authorization':'Basic '+auth},method='POST')
token=json.load(urllib.request.urlopen(req,context=ctx))['value']
try:
 for path in ['/rest/appliance/networking','/rest/appliance/recovery/backup/job','/rest/appliance/recovery/backup/job/details']:
  try:
   r=urllib.request.Request(base+path,headers={'vmware-api-session-id':token}); print(path,json.load(urllib.request.urlopen(r,context=ctx)))
  except urllib.error.HTTPError as e: print(path,e.code,e.read().decode()[:500])
finally:
 r=urllib.request.Request(base+'/rest/com/vmware/cis/session',headers={'vmware-api-session-id':token},method='DELETE'); urllib.request.urlopen(r,context=ctx).close()
