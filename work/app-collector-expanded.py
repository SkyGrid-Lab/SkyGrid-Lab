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
 infrastructure=[]
 def snapshots(nodes):
  result=[]
  for node in nodes:
   result.append({'name':node.name,'createdUtc':node.createTime.isoformat(),'state':str(node.state),'quiesced':node.quiesced})
   result+=snapshots(node.childSnapshotList)
  return result
 for vm in view.view:
  if not vm.name.startswith('SKYGRID-') and vm.name!='VCSA01': continue
  snap=snapshots(vm.snapshot.rootSnapshotList) if vm.snapshot else []
  size=sum(x.size for x in (vm.layoutEx.file or []) if x.type in ['snapshotData','snapshotMemory','snapshotList','snapshotManifest']) if vm.layoutEx else None
  rows.append({'host':vm.name,'powerState':str(vm.runtime.powerState),'snapshots':snap,'snapshotMetadataBytes':size,'consolidationNeeded':vm.runtime.consolidationNeeded})
  if vm.name=='VCSA01':
   q=vm.summary.quickStats; hardware=vm.runtime.host.summary.hardware
   infrastructure.append({'host':'VCSA01','role':'vCenter appliance','cpuPercent':round(100*(q.overallCpuUsage or 0)/max(1,vm.config.hardware.numCPU*hardware.cpuMhz),1),'memoryPercent':round(100*(q.guestMemoryUsage or 0)/max(1,vm.config.hardware.memoryMB),1),'uptimeSeconds':q.uptimeSeconds or 0,'disks':[],'services':[],'certificates':[],'powerState':str(vm.runtime.powerState),'metricSource':'vSphere guest resource counters; appliance services not inspected'})
 view.Destroy()
 hosts=content.viewManager.CreateContainerView(content.rootFolder,[vim.HostSystem],True)
 labels={'192.168.1.132':'ESXI01','192.168.1.133':'ESXI02','192.168.1.134':'ESXI03'}
 for host in hosts.view:
  h=host.summary.hardware;q=host.summary.quickStats
  address=host.name
  infrastructure.append({'host':labels.get(address,address),'role':'ESXi hypervisor','cpuPercent':round(100*(q.overallCpuUsage or 0)/max(1,h.cpuMhz*h.numCpuCores),1),'memoryPercent':round(100*(q.overallMemoryUsage or 0)*1048576/max(1,h.memorySize),1),'uptimeSeconds':q.uptime or 0,'disks':[{'drive':'Datastore '+d.name,'sizeBytes':d.summary.capacity,'freeBytes':d.summary.freeSpace} for d in host.datastore],'services':[],'certificates':[],'connectionState':str(host.runtime.connectionState),'metricSource':'vSphere host resource counters'})
 hosts.Destroy()
finally: Disconnect(service)
raw=subprocess.check_output(['docker','compose','-f',root+'/compose.yaml','ps','--format','json'],text=True).strip()
containers=json.loads(raw) if raw.startswith('[') else [json.loads(line) for line in raw.splitlines() if line]
disk=os.statvfs('/')
memory={line.split(':')[0]:int(line.split()[1])*1024 for line in open('/proc/meminfo') if line.startswith(('MemTotal:','MemAvailable:'))}
resources={'rootSizeBytes':disk.f_blocks*disk.f_frsize,'rootFreeBytes':disk.f_bavail*disk.f_frsize,'memoryPercent':round((1-memory['MemAvailable']/memory['MemTotal'])*100,1),'load1':os.getloadavg()[0]}
data={'observedUtc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'snapshots':rows,'resources':resources,'servers':infrastructure,'applications':[{'name':x['Service'],'state':x['State'],'health':x.get('Health','')} for x in containers]}
from skygrid_linux_metrics import observe
data['servers'].append(observe('SKYGRID-APP01','Application server',['docker','wg-quick@wg0']))
for server in data['servers']:server['observedUtc']=data['observedUtc']
temp=root+'/metrics.json.tmp'
with open(temp,'w') as f: json.dump(data,f)
os.replace(temp,root+'/metrics.json')
