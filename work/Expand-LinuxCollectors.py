from pathlib import Path
p=Path('work/app-collector-before-expansion.py');s=p.read_text();s=s.replace(' rows=[]',' rows=[]\n infrastructure=[]');s=s.replace("  if not vm.name.startswith('SKYGRID-'): continue","  if not vm.name.startswith('SKYGRID-') and vm.name!='VCSA01': continue")
s=s.replace(' view.Destroy()','''  if vm.name=='VCSA01':
   q=vm.summary.quickStats; hardware=vm.runtime.host.summary.hardware
   infrastructure.append({'host':'VCSA01','role':'vCenter appliance','cpuPercent':round(100*(q.overallCpuUsage or 0)/max(1,vm.config.hardware.numCPU*hardware.cpuMhz),1),'memoryPercent':round(100*(q.guestMemoryUsage or 0)/max(1,vm.config.hardware.memoryMB),1),'uptimeSeconds':q.uptimeSeconds or 0,'disks':[],'services':[],'certificates':[],'powerState':str(vm.runtime.powerState),'metricSource':'vSphere guest resource counters; appliance services not inspected'})
 view.Destroy()
 hosts=content.viewManager.CreateContainerView(content.rootFolder,[vim.HostSystem],True)
 labels={'192.168.1.132':'ESXI01','192.168.1.133':'ESXI02','192.168.1.134':'ESXI03'}
 for host in hosts.view:
  h=host.summary.hardware;q=host.summary.quickStats
  address=host.name
  infrastructure.append({'host':labels.get(address,address),'role':'ESXi hypervisor','cpuPercent':round(100*(q.overallCpuUsage or 0)/max(1,h.cpuMhz*h.numCpuCores),1),'memoryPercent':round(100*(q.overallMemoryUsage or 0)*1048576/max(1,h.memorySize),1),'uptimeSeconds':q.uptime or 0,'disks':[{'drive':'Datastore '+d.name,'sizeBytes':d.summary.capacity,'freeBytes':d.summary.freeSpace} for d in host.datastore],'services':[],'certificates':[],'connectionState':str(host.runtime.connectionState),'metricSource':'vSphere host resource counters'})
 hosts.Destroy()''')
s=s.replace("'backup':{'state':'not configured','source':'vCenter snapshots only','protectedVmCount':0},", "'servers':infrastructure,")
s=s.replace("temp=root+'/metrics.json.tmp'","from skygrid_linux_metrics import observe\ndata['servers'].append(observe('SKYGRID-APP01','Application server',['docker','wg-quick@wg0']))\nfor server in data['servers']:server['observedUtc']=data['observedUtc']\ntemp=root+'/metrics.json.tmp'")
Path('work/app-collector-expanded.py').write_text(s)
p=Path('work/edge-collector-before-expansion.py');s=p.read_text();needle="# The bridge IP is private;";s=s.replace(needle,"from skygrid_linux_metrics import observe\ndata['servers']=[observe('SKYGRID-EDGE01','Public gateway',['postfix','rspamd','redis-server','caddy','wg-quick@wg0'])]\n"+needle);Path('work/edge-collector-expanded.py').write_text(s)
