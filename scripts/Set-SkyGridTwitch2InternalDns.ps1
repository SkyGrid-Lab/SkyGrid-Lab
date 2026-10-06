Import-Module DnsServer
$r=@(Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name twitch2 -ErrorAction SilentlyContinue)
if(!$r.Count){Add-DnsServerResourceRecordA -ZoneName skygridlab.com -Name twitch2 -IPv4Address 129.213.59.247 -TimeToLive ([timespan]::FromMinutes(5))}elseif($r.Count -ne 1 -or $r[0].RecordType -ne 'A' -or $r[0].RecordData.IPv4Address.IPAddressToString -ne '129.213.59.247'){throw 'Conflicting AI DNS'}
repadmin /syncall /AdeP | Out-Null
Write-Output 'Internal AI gateway DNS ready'
