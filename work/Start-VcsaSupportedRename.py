import json,sys,ssl,urllib.request,base64,time
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
cfg=json.load(sys.stdin)
ctx=ssl.create_default_context(cafile='work/vcenter-vmca.pem')
si=SmartConnect(host='192.168.1.135',user=cfg['username'],pwd=cfg['password'],sslContext=ctx)
try:
 view=si.content.viewManager.CreateContainerView(si.content.rootFolder,[vim.VirtualMachine],True)
 targets=[v for v in view.view if v.name=='VCSA01']
 if len(targets)!=1: raise RuntimeError('Expected exact VCSA01')
 v=targets[0]
 if any(t.info.state in ('running','queued') for t in v.recentTask): raise RuntimeError('Active appliance task')
 name='Before-SkyGrid-PNID-20261005'
 def has(nodes):
  return any(n.name==name or has(n.childSnapshotList) for n in nodes)
 if not v.snapshot or not has(v.snapshot.rootSnapshotList):
  task=v.CreateSnapshot_Task(name=name,description='Fresh native encrypted backup verified; before supported FQDN workflow',memory=False,quiesce=False)
  while task.info.state in ('running','queued'): time.sleep(2)
  if task.info.state!='success': raise RuntimeError(str(task.info.error))
 print('Fresh rollback snapshot verified',flush=True)
 view.Destroy()
finally: Disconnect(si)
base='https://192.168.1.135'
auth=base64.b64encode((cfg['username']+':'+cfg['password']).encode()).decode()
req=urllib.request.Request(base+'/rest/com/vmware/cis/session',data=b'',headers={'Authorization':'Basic '+auth},method='POST')
token=json.load(urllib.request.urlopen(req,context=ctx))['value']
headers={'vmware-api-session-id':token,'Content-Type':'application/json'}
jobs=json.load(urllib.request.urlopen(urllib.request.Request(base+'/rest/appliance/recovery/backup/job/details',headers=headers),context=ctx))['value']
if not any(j['value']['status']=='SUCCEEDED' and j['key']=='20261006-000842-16708996' for j in jobs): raise RuntimeError('Verified backup prerequisite absent')
body={'spec':{'hostname':'vcsa01.skygridlab.com','SSO_user':cfg['username'],'SSO_password':cfg['password'],'ipv4':{'mode':'STATIC','address':'192.168.1.135','prefix':24,'default_gateway':'192.168.1.1'},'dns':{'mode':'STATIC','servers':['192.168.1.150','192.168.1.151']}}}
req=urllib.request.Request(base+'/rest/appliance/networking?action=change&vmw-task=true',data=json.dumps(body).encode(),headers=headers,method='POST')
try:
 r=urllib.request.urlopen(req,context=ctx,timeout=60);print('Supported rename response:',r.status,r.read().decode(),flush=True)
except urllib.error.HTTPError as e: print('Rename API error',e.code,e.read().decode()[:1200]);raise
