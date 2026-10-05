$ErrorActionPreference='Stop'
Import-Module DnsServer
$record=Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name starlink -RRType A -ErrorAction SilentlyContinue
if($record -and $record.RecordData.IPv4Address.IPAddressToString -ne '129.213.59.247'){throw 'An existing Starlink DNS record has a different target; preserve it for review.'}
if(-not $record){Add-DnsServerResourceRecordA -ZoneName skygridlab.com -Name starlink -IPv4Address 129.213.59.247 -TimeToLive ([TimeSpan]::FromMinutes(5))}
repadmin.exe /syncall /AdeP | Out-Null
Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name starlink -RRType A | Select-Object HostName,@{N='Address';E={$_.RecordData.IPv4Address.IPAddressToString}}
