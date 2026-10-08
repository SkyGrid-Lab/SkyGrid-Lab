"""Read-only migration inventory. Credentials are JSON on stdin, never logged."""
import json,sys,ssl,datetime
from pathlib import Path
from pyVim.connect import SmartConnect,Disconnect
from pyVmomi import vim
c=json.load(sys.stdin)
s=SmartConnect(host='192.168.1.135',user=c['username'],pwd=c['password'],sslContext=ssl.create_default_context(cafile='work/vcenter-vmca.pem'))
try:
 v=s.content.viewManager.CreateContainerView(s.content.rootFolder,[vim.VirtualMachine],True)
 rows=[]
 for vm in v.view:
  if not vm.config or vm.config.template:continue
  disks=[{'label':d.deviceInfo.label,'capacityBytes':d.capacityInKB*1024,'backing':getattr(d.backing,'fileName',None)} for d in vm.config.hardware.device if isinstance(d,vim.vm.device.VirtualDisk)]
  rows.append({'name':vm.name,'id':vm._moId,'host':vm.runtime.host.name,'power':str(vm.runtime.powerState),'memoryMB':vm.config.hardware.memoryMB,'vCPU':vm.config.hardware.numCPU,'guestId':vm.config.guestId,'firmware':vm.config.firmware,'folder':vm.parent.name,'snapshotPresent':bool(vm.snapshot),'consolidationNeeded':vm.runtime.consolidationNeeded,'committedBytes':vm.summary.storage.committed,'provisionedDiskBytes':sum(d['capacityBytes'] for d in disks),'disks':disks,'networks':[n.name for n in vm.network]})
 v.Destroy()
 hv=s.content.viewManager.CreateContainerView(s.content.rootFolder,[vim.HostSystem],True)
 hosts=[]
 for host in hv.view:
  net=host.config.network
  hosts.append({'name':host.name,'version':host.config.product.version,'build':host.config.product.build,'vSwitches':[{'name':sw.name,'mtu':sw.mtu,'uplinks':list(sw.pnic or [])} for sw in net.vswitch], 'portGroups':[{'name':pg.spec.name,'vlan':pg.spec.vlanId,'vSwitch':pg.spec.vswitchName} for pg in net.portgroup],'vmkernel':[{'device':nic.device,'portGroup':nic.portgroup,'ip':nic.spec.ip.ipAddress,'subnetMask':nic.spec.ip.subnetMask} for nic in net.vnic],'dns':{'hostName':net.dnsConfig.hostName,'domainName':net.dnsConfig.domainName,'servers':list(net.dnsConfig.address or [])},'datastores':[{'name':ds.name,'type':ds.summary.type,'capacityBytes':ds.summary.capacity,'freeBytes':ds.summary.freeSpace} for ds in host.datastore]})
 hv.Destroy()
 result={'observedUTC':datetime.datetime.now(datetime.timezone.utc).isoformat(),'vcenterVersion':s.content.about.version,'vcenterBuild':s.content.about.build,'hosts':hosts,'vms':sorted(rows,key=lambda x:x['name'])}
 path=Path('outputs/migration-preparation/vm-inventory.json');path.parent.mkdir(parents=True,exist_ok=True);path.write_text(json.dumps(result,indent=2))
 for r in result['vms']:print(json.dumps({k:r[k] for k in ['name','power','host','snapshotPresent','committedBytes','provisionedDiskBytes']}))
finally:Disconnect(s)
