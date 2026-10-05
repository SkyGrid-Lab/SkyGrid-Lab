$ErrorActionPreference='Stop'
Import-Module DnsServer
$existing=@(Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name vcsa01 -ErrorAction SilentlyContinue | Where-Object {$_.HostName -eq 'vcsa01'})
if(@($existing|Where-Object {$_.RecordType -ne 'A' -or $_.RecordData.IPv4Address.IPAddressToString -ne '192.168.1.135'}).Count){throw 'Conflicting VCSA01 record'}
if(-not $existing.Count){Add-DnsServerResourceRecordA -ZoneName skygridlab.com -Name vcsa01 -IPv4Address 192.168.1.135 -TimeToLive (New-TimeSpan -Minutes 5)}
Write-Output 'VCSA01.skygridlab.com -> 192.168.1.135'
repadmin.exe /syncall /AdeP
if($LASTEXITCODE){throw 'Replication failed'}
