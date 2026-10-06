Import-Module DnsServer
$r=@(Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name twitch)
if($r.Count -ne 1 -or $r[0].RecordType -ne 'A' -or $r[0].RecordData.IPv4Address.IPAddressToString -notin @('192.168.1.35','129.213.59.247')){throw 'Unexpected Twitch record'}
if($r[0].RecordData.IPv4Address.IPAddressToString -ne '129.213.59.247'){$new=$r[0].Clone();$new.RecordData.IPv4Address=[ipaddress]'129.213.59.247';Set-DnsServerResourceRecord -ZoneName skygridlab.com -OldInputObject $r[0] -NewInputObject $new}
repadmin /syncall /AdeP | Out-Null
Write-Output 'Internal twitch now uses protected HTTPS gateway; twitch-miner alias unchanged'
