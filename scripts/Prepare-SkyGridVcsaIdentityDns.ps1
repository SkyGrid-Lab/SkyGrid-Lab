$ErrorActionPreference='Stop'
Import-Module DnsServer
$zone='1.168.192.in-addr.arpa'
if(-not (Get-DnsServerZone -Name $zone -ErrorAction SilentlyContinue)){
 Add-DnsServerPrimaryZone -NetworkId '192.168.1.0/24' -ReplicationScope Domain -DynamicUpdate Secure
}
$existing=@(Get-DnsServerResourceRecord -ZoneName $zone -Name 135 -ErrorAction SilentlyContinue)
if(@($existing|Where-Object {$_.RecordType -ne 'PTR' -or $_.RecordData.PtrDomainName.TrimEnd('.') -ne 'vcsa01.skygridlab.com'}).Count){throw 'Conflicting reverse record; inspect before changing'}
if(-not $existing.Count){Add-DnsServerResourceRecordPtr -ZoneName $zone -Name 135 -PtrDomainName 'vcsa01.skygridlab.com.' -TimeToLive (New-TimeSpan -Minutes 5)}
$auth=@(Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name auth -ErrorAction SilentlyContinue)
if(@($auth|Where-Object {$_.RecordType -ne 'A' -or $_.RecordData.IPv4Address.IPAddressToString -ne '129.213.59.247'}).Count){throw 'Conflicting auth record'}
if(-not $auth.Count){Add-DnsServerResourceRecordA -ZoneName skygridlab.com -Name auth -IPv4Address 129.213.59.247 -TimeToLive (New-TimeSpan -Minutes 5)}
repadmin.exe /syncall /AdeP
if($LASTEXITCODE){throw 'Replication failed'}
Resolve-DnsName vcsa01.skygridlab.com -Server 192.168.1.150
Resolve-DnsName 192.168.1.135 -Type PTR -Server 192.168.1.150
