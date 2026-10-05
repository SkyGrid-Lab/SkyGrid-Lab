import ssl,socket,hashlib,json,subprocess,datetime,os
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
root='/opt/skygrid'
config=json.load(open(root+'/vcenter.json'))
ctx=ssl._create_unverified_context()
with socket.create_connection(('192.168.1.135',443),timeout=15) as sock:
 with ctx.wrap_socket(sock,server_hostname='192.168.1.135') as tls:
  observed=tls.getpeercert(binary_form=True)
expected=ssl.PEM_cert_to_DER_cert(open(root+'/vcenter-leaf.pem').read())
if hashlib.sha256(observed).digest()!=hashlib.sha256(expected).digest(): raise RuntimeError('vCenter certificate changed; trust review required')
service=SmartConnect(host='192.168.1.135',user=config['username'],pwd=config['password'],sslContext=ctx)
try:
 content=service.RetrieveContent()
 view=content.viewManager.CreateContainerView(content.rootFolder,[vim.VirtualMachine],True)
 rows=[]
 def snapshots(nodes):
  result=[]
  for node in nodes:
   result.append({'name':node.name,'createdUtc':node.createTime.isoformat(),'state':str(node.state),'quiesced':node.quiesced})
   result+=snapshots(node.childSnapshotList)
  return result
 for vm in view.view:
  if not vm.name.startswith('SKYGRID-'): continue
  snap=snapshots(vm.snapshot.rootSnapshotList) if vm.snapshot else []
  size=sum(x.size for x in (vm.layoutEx.file or []) if x.type in ['snapshotData','snapshotMemory','snapshotList','snapshotManifest']) if vm.layoutEx else None
  rows.append({'host':vm.name,'powerState':str(vm.runtime.powerState),'snapshots':snap,'snapshotMetadataBytes':size,'consolidationNeeded':vm.runtime.consolidationNeeded})
 view.Destroy()
finally: Disconnect(service)
raw=subprocess.check_output(['docker','compose','-f',root+'/compose.yaml','ps','--format','json'],text=True).strip()
containers=json.loads(raw) if raw.startswith('[') else [json.loads(line) for line in raw.splitlines() if line]
disk=os.statvfs('/')
memory={line.split(':')[0]:int(line.split()[1])*1024 for line in open('/proc/meminfo') if line.startswith(('MemTotal:','MemAvailable:'))}
resources={'rootSizeBytes':disk.f_blocks*disk.f_frsize,'rootFreeBytes':disk.f_bavail*disk.f_frsize,'memoryPercent':round((1-memory['MemAvailable']/memory['MemTotal'])*100,1),'load1':os.getloadavg()[0]}
data={'observedUtc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'snapshots':rows,'resources':resources,'backup':{'state':'not configured','source':'vCenter snapshots only','protectedVmCount':0},'applications':[{'name':x['Service'],'state':x['State'],'health':x.get('Health','')} for x in containers]}
temp=root+'/metrics.json.tmp'
with open(temp,'w') as f: json.dump(data,f)
os.replace(temp,root+'/metrics.json')
