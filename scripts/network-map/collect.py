"""Read-only SkyGrid inventory through existing trusted ESXi guest operations.
Credentials arrive on stdin only. Output is allowlisted inventory, never command lines/env.
"""
import sys,json,ssl,time,pathlib,datetime,base64,shlex,urllib.request,urllib.parse,concurrent.futures,socket,http.client,ipaddress
ROOT=pathlib.Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT.parent/'tools-lib'))
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
ctx=ssl.create_default_context();creds=json.load(sys.stdin)
si=SmartConnect(host='192.168.1.137',user=creds['ESXI01']['user'],pwd=creds['ESXI01']['password'],sslContext=ctx)
gm=si.content.guestOperationsManager
view=si.content.viewManager.CreateContainerView(si.content.rootFolder,[vim.VirtualMachine,vim.HostSystem],True)
objects=list(view.view);vms={v.name:v for v in objects if isinstance(v,vim.VirtualMachine)}
def auth(key):
 c=creds[key];return vim.vm.guest.NamePasswordAuthentication(username=c['user'],password=c['password'],interactiveSession=False)
def command(vm,key,script,windows=False):
 a=auth(key);f=gm.fileManager.CreateTemporaryFileInGuest(vm,a,'skygrid-map-','.txt')
 if windows:
  s="& { $ErrorActionPreference='Stop'; "+script+"\n} | Out-String -Width 400 | Set-Content -Encoding UTF8 -LiteralPath '"+f+"'"
  spec=vim.vm.guest.ProcessManager.ProgramSpec(programPath=r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe',arguments='-NoProfile -NonInteractive -EncodedCommand '+base64.b64encode(s.encode('utf-16le')).decode())
 else:spec=vim.vm.guest.ProcessManager.ProgramSpec(programPath='/bin/sh',arguments='-c '+shlex.quote('('+script+') > '+shlex.quote(f)+' 2>&1'))
 pid=gm.processManager.StartProgramInGuest(vm,a,spec)
 try:
  for _ in range(50):
   p=gm.processManager.ListProcessesInGuest(vm,a,[pid])[0]
   if p.endTime:break
   time.sleep(1)
  else:raise RuntimeError('inventory timeout')
  u=gm.fileManager.InitiateFileTransferFromGuest(vm,a,f).url.replace('://*:', '://192.168.1.137:')
  raw=urllib.request.urlopen(u,context=ctx,timeout=20).read().decode('utf-8-sig').strip()
  if p.exitCode:raise RuntimeError('inventory command failed')
  return raw
 finally:
  try:gm.fileManager.DeleteFileInGuest(vm,a,f)
  except:pass
out={'schemaVersion':1,'observedUtc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'scope':'SkyGrid-managed systems; personal/home devices excluded','vantage':'management workstation; public checks are not independent off-network tests','hosts':[],'hypervisor':{},'edge':{},'limits':['Physical switch/router port inventory unavailable; no invented cable layout.','Virtual NIC rates are not physical uplink throughput.','Listener presence does not prove Internet exposure.','Configured routes and tested reachability are shown separately.','Snapshot collector runs every 15 minutes while the administration account is logged in.']}
for h in objects:
 if not isinstance(h,vim.HostSystem):continue
 net=h.config.network
 out['hypervisor']={'name':h.name,'version':h.config.product.fullName,'model':h.hardware.systemInfo.model,'cpu':h.hardware.cpuPkg[0].description,'memoryMiB':round(h.hardware.memorySize/1048576),'pnics':[{'name':p.device,'driver':p.driver,'speedMbps':p.linkSpeed.speedMb if p.linkSpeed else None,'fullDuplex':p.linkSpeed.duplex if p.linkSpeed else None} for p in net.pnic],'switches':[{'name':s.name,'ports':s.numPorts,'mtu':s.mtu,'pnics':list(s.pnic or [])} for s in net.vswitch],'portgroups':[{'name':p.spec.name,'vlan':p.spec.vlanId,'switch':p.spec.vswitchName} for p in net.portgroup],'disks':[{'name':d.deviceName,'model':d.model,'vendor':d.vendor,'capacityGiB':round(d.capacity.block*d.capacity.blockSize/1073741824,1)} for d in h.config.storageDevice.scsiLun if hasattr(d,'capacity')],'datastores':[{'name':d.name,'capacityBytes':d.summary.capacity,'freeBytes':d.summary.freeSpace} for d in h.datastore]}
linux=ROOT.joinpath('linux-inventory.sh').read_text();windows=ROOT.joinpath('windows-inventory.ps1').read_text()
for h in objects:
 if not isinstance(h,vim.HostSystem):continue
 hv=out['hypervisor'];hv.update({'id':'ESXI01','ip':'192.168.1.137','state':'poweredOn','guestOS':hv['version'],'services':[{'name':s.key,'description':s.label,'state':'running'} for s in h.config.service.service if s.running],'listeners':[{'protocol':'tcp','port':443,'address':'192.168.1.137','process':'VMware hostd API (authenticated connection verified)'}],'firewallRules':[{'name':r.label,'id':r.key,'rules':[{'protocol':x.protocol,'direction':x.direction,'portStart':x.port,'portEnd':x.endPort} for x in r.rule]} for r in h.config.firewall.ruleset if r.enabled]})
def collect(v):
 n=v.name;short=n.removeprefix('SKYGRID-');r={'id':short,'name':n,'ip':v.guest.ipAddress,'state':str(v.runtime.powerState),'guestOS':v.config.guestFullName,'memoryMiB':v.config.hardware.memoryMB,'vcpus':v.config.hardware.numCPU,'networks':[{'name':x.deviceInfo.summary,'connected':x.connectable.connected} for x in v.config.hardware.device if isinstance(x,vim.vm.device.VirtualEthernetCard)]}
 if str(v.runtime.powerState)!='poweredOn':return r
 try:
  if short in ['APP01','GAME01','TWITCH01','CA01']:r.update(json.loads(command(v,short,linux)))
  elif short in ['DC01','DC02','EX01','UTIL01','ChatGPT01']:r.update(json.loads(command(v,'DOMAINADMIN',windows,True)))
  elif short=='SEC01':
   import paramiko
   s=paramiko.SSHClient();s.load_host_keys(str(pathlib.Path.home()/'.ssh/known_hosts'));s.set_missing_host_key_policy(paramiko.RejectPolicy());s.connect(r['ip'],username='skygrid',key_filename=r'C:\ProgramData\SkyGrid\CredentialVault\SEC01_ed25519',allow_agent=False,look_for_keys=False,timeout=12)
   try:
    _,o,e=s.exec_command(linux,timeout=40);r.update(json.loads(o.read().decode()))
   finally:s.close()
  else:r['inventoryError']='No enrolled guest inventory path'
 except Exception as e:r['inventoryError']=type(e).__name__
 return r
try:
 with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
  for row in pool.map(collect,vms.values()):out['hosts'].append(row);print('INVENTORY',row['id'],row.get('inventoryError','ok'),flush=True)
 code=base64.b64encode((ROOT/'edge-inventory.py').read_bytes()).decode()
 edgecmd="echo "+code+" | base64 -d | sudo -n python3 -"
 ps="& C:\\ProgramData\\SkyGrid\\Credentials\\EDGE01\\Connect-EDGE.ps1 '"+edgecmd+"'"
 try:out['edge']=json.loads(command(vms['SKYGRID-UTIL01'],'DOMAINADMIN',ps,True))
 except Exception as e:out['edge']={'inventoryError':type(e).__name__}
 def public_http(host):
  r={'hostname':host,'port':443,'protocol':'https'}
  try:
   dns=json.load(urllib.request.urlopen('https://dns.google/resolve?name='+urllib.parse.quote(host)+'&type=A',timeout=10))
   ips=[x['data'] for x in dns.get('Answer',[]) if x['type']==1 and ipaddress.ip_address(x['data']).is_global]
   r['publicAddresses']=ips
   if not ips:return dict(r,error='No public IPv4 DNS answer')
   c=http.client.HTTPSConnection(host,timeout=8,context=ctx);c._create_connection=lambda address,timeout=8,source_address=None:socket.create_connection((ips[0],443),timeout,source_address)
   try:
    c.request('GET','/',headers={'User-Agent':'SkyGrid-Network-Inventory/1.0'});response=c.getresponse();r['status']=response.status;response.read(1024)
   finally:c.close()
  except Exception as e:r['error']=type(e).__name__
  return r
 names=sorted(set([r['hostname'] for r in out['edge'].get('publicRoutes',[])]+['skygridlab.com','mail.skygridlab.com','autodiscover.skygridlab.com']))
 with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:out['publicHttpChecks']=list(pool.map(public_http,names))
 # Bounded connects only to known managed public ports, no LAN sweep.
 out['publicPortChecks']=[]
 for port in [22,25,80,443,25565,25566]:
  start=time.monotonic()
  try:
   with socket.create_connection(('129.213.59.247',port),timeout=3):state='reachable'
  except OSError:state='not reachable from this source'
  out['publicPortChecks'].append({'ip':'129.213.59.247','port':port,'protocol':'tcp','state':state,'milliseconds':round((time.monotonic()-start)*1000)})
 out['completedUtc']=datetime.datetime.now(datetime.timezone.utc).isoformat()
 dest=ROOT/'inventory.json';dest.with_suffix('.new').write_text(json.dumps(out,indent=2),encoding='utf-8');dest.with_suffix('.new').replace(dest)
 # Upload to the existing protected monitoring directory; no new network listener.
 vm=vms['SKYGRID-UTIL01'];a=auth('DOMAINADMIN');data=json.dumps(out).encode();target=r'C:\ProgramData\SkyGrid\Monitoring\network-map.new.json'
 u=gm.fileManager.InitiateFileTransferToGuest(vm,a,target,vim.vm.guest.FileManager.WindowsFileAttributes(),len(data),True).replace('://*:', '://192.168.1.137:')
 urllib.request.urlopen(urllib.request.Request(u,data=data,method='PUT'),context=ctx,timeout=30).read()
 command(vm,'DOMAINADMIN',"Move-Item -LiteralPath '"+target+"' -Destination 'C:\\ProgramData\\SkyGrid\\Monitoring\\network-map.json' -Force",True)
 print('SAVED',out['completedUtc'],len(out['hosts']),'VMs',flush=True)
finally:view.Destroy();Disconnect(si);creds.clear()
