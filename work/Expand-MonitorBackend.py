from pathlib import Path
p=Path('scripts/SkyGrid-MonitorServer.ps1');s=p.read_text()
needle="   $operations|Add-Member -NotePropertyName receivedUtc -NotePropertyValue ([DateTime]::UtcNow.ToString('o')) -Force"
extra="""
   foreach($server in @($operations.servers)+@($operations.applications.servers)){
    if(-not $server -or $server.host -notin @('SKYGRID-APP01','SKYGRID-EDGE01','VCSA01','ESXI01','ESXI02','ESXI03')){continue}
    $server | Add-Member -NotePropertyName receivedUtc -NotePropertyValue $operations.receivedUtc -Force
    $snapshots[$server.host]=$server
    $history[$server.host]=@(@($history[$server.host])+@(@{observedUtc=$server.observedUtc;cpuPercent=$server.cpuPercent;memoryPercent=$server.memoryPercent}) | Select-Object -Last 1440)
   }
"""
assert needle in s;s=s.replace(needle,needle+extra)
old="   if($context.Request.Headers['X-SkyGrid-Agent'] -cne $config.token){Send-Json $context 401 @{error='Unauthorized'};continue}"
new="""   $normalAgent=$context.Request.Headers['X-SkyGrid-Agent'] -ceq $config.token
   $vbrAgent=$context.Request.RemoteEndPoint.Address.ToString() -eq '192.168.1.156' -and $config.backupToken -and $context.Request.Headers['X-SkyGrid-Backup'] -ceq $config.backupToken
   if(-not $normalAgent -and -not $vbrAgent){Send-Json $context 401 @{error='Unauthorized'};continue}"""
assert old in s;s=s.replace(old,new)
s=s.replace("'SKYGRID-EX02','SKYGRID-UTIL01'))","'SKYGRID-EX02','SKYGRID-UTIL01','SKYGRID-VBR01'))")
s=s.replace('   $data | Add-Member',"   if($vbrAgent -and $data.host -ne 'SKYGRID-VBR01'){Send-Json $context 403 @{error='Invalid host'};continue}\n   $data | Add-Member")
s=s.replace("'SKYGRID-EX02','SKYGRID-UTIL01'|ForEach-Object","'SKYGRID-EX02','SKYGRID-UTIL01','SKYGRID-VBR01','SKYGRID-APP01','SKYGRID-EDGE01','VCSA01','ESXI01','ESXI02','ESXI03'|ForEach-Object")
p.write_text(s)
