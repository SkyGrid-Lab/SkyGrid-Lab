$ErrorActionPreference='Stop'
Import-Module DnsServer
$zone='skygridlab.com'
$hosts=@{
 'dc01'='192.168.1.150';'dc02'='192.168.1.151';'ex01'='192.168.1.152';'ex02'='192.168.1.153';'util01'='192.168.1.154';'app01'='192.168.1.155';'vbr01'='192.168.1.156';
 'skygrid-dc01'='192.168.1.150';'skygrid-dc02'='192.168.1.151';'skygrid-ex01'='192.168.1.152';'skygrid-ex02'='192.168.1.153';'skygrid-util01'='192.168.1.154';'skygrid-app01'='192.168.1.155';'skygrid-vbr01'='192.168.1.156';'skygrid-edge01'='129.213.59.247';
 'esxi01'='192.168.1.132';'esxi02'='192.168.1.133';'esxi03'='192.168.1.134';'vcsa01'='192.168.1.135';'twitch'='192.168.1.35';'twitch-miner'='192.168.1.35'
}
# Validate the entire set before changing any record. Preserve existing special service routes.
$all=@(Get-DnsServerResourceRecord -ZoneName $zone)
foreach($name in $hosts.Keys){
 $existing=@($all | Where-Object {$_.HostName -eq $name})
 if(@($existing|Where-Object {$_.RecordType -ne 'A' -or $_.RecordData.IPv4Address.IPAddressToString -ne $hosts[$name]}).Count){throw "Conflicting DNS record for $name; no changes made"}
}
foreach($name in ($hosts.Keys|Sort-Object)){
 if(-not @($all|Where-Object {$_.HostName -eq $name}).Count){Add-DnsServerResourceRecordA -ZoneName $zone -Name $name -IPv4Address $hosts[$name] -TimeToLive (New-TimeSpan -Minutes 5);Write-Output "Added $name -> $($hosts[$name])"}
}
repadmin.exe /syncall /AdeP | Out-Null
if($LASTEXITCODE){throw 'Replication failed'}
Write-Output 'Confirmed server/service names synchronized.'
