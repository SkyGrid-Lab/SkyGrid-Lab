$ErrorActionPreference='Stop'
Import-Module DnsServer
$zone='skygridlab.com'
$addresses=@('162.159.143.30','172.66.3.26')
$existing=@(Get-DnsServerResourceRecord -ZoneName $zone -Name '@' -RRType A -ErrorAction SilentlyContinue | Where-Object {$_.HostName -eq '@'})
if(@($existing|Where-Object {$_.RecordData.IPv4Address.IPAddressToString -notin $addresses}).Count){throw 'Unexpected existing apex A record; review before changing'}
foreach($ip in $addresses){if(-not @($existing|Where-Object {$_.RecordData.IPv4Address.IPAddressToString -eq $ip}).Count){Add-DnsServerResourceRecordA -ZoneName $zone -Name '@' -IPv4Address $ip -TimeToLive (New-TimeSpan -Minutes 5)}}
Write-Output 'Internal website apex records added with five-minute TTL.'
repadmin.exe /syncall /AdeP

