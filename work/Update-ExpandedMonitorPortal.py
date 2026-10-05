from pathlib import Path
p=Path('skygridlab-portal/dist/index.html');s=p.read_text()
needle="card.append(row('CPU',(Number(s.cpuPercent)||0).toFixed(1)+'%'),row('Memory',(Number(s.memoryPercent)||0).toFixed(1)+'%')"
replacement="if(s.metricSource)card.append(element('p',s.metricSource,'sg-small'));if(s.powerState||s.connectionState)card.append(row('State',s.powerState||s.connectionState));card.append(row('CPU',(Number(s.cpuPercent)||0).toFixed(1)+'%'),row(s.role==='vCenter appliance'?'Active guest memory':'Memory',(Number(s.memoryPercent)||0).toFixed(1)+'%')"
assert needle in s;s=s.replace(needle,replacement)
s=s.replace('Connect to the lab network or your approved private connection, then authenticate directly to the service.','Connect using the SkyGridLab WireGuard tunnel, then authenticate directly to the service. Management traffic stays private.')
s=s.replace('<h2>VMware vCenter</h2><p>','<h2>VMware vCenter</h2><p class="sg-small">Private WireGuard access · existing appliance certificate uses its IP address</p><p>')
p.write_text(s)
p=Path('skygridlab-portal/dist/operations.js');s=p.read_text();needle="['VM backup protection',backupFresh?protectedCount+'/'+(b.vms||[]).length:'No recent report']";s=s.replace(needle,needle+",['Environment sensors',o?.environment?.state==='connected'&&Date.now()-Date.parse(o.environment.observedUtc)<180000?o.environment.devices.filter(x=>x.online).length+'/'+o.environment.devices.length:'No recent readings']");p.write_text(s)
p=Path('scripts/SkyGrid-MonitorServer.ps1');s=p.read_text();s=s.replace('-NotePropertyValue $operations.receivedUtc -Force','-NotePropertyValue $server.observedUtc -Force');needle='   foreach($server in $rows){';s=s.replace(needle,needle+"\n    if($server.powerState -and $server.powerState -ne 'poweredOn'){$alerts+=@{host=$server.host;severity='critical';category='power';message=\"VM is $($server.powerState)\"}}\n    if($server.connectionState -and $server.connectionState -ne 'connected'){$alerts+=@{host=$server.host;severity='critical';category='hypervisor';message=\"Host is $($server.connectionState)\"}}")
p.write_text(s)
