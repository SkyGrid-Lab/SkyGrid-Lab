$ErrorActionPreference='Stop'
Import-Module DnsServer
foreach($name in 'drive','git'){
 $existing=@(Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name $name -ErrorAction SilentlyContinue | Where-Object {$_.HostName -eq $name})
 if(@($existing|Where-Object {$_.RecordType -ne 'A' -or $_.RecordData.IPv4Address.IPAddressToString -ne '129.213.59.247'}).Count){throw "Conflicting record for $name"}
 if(-not $existing.Count){Add-DnsServerResourceRecordA -ZoneName skygridlab.com -Name $name -IPv4Address 129.213.59.247 -TimeToLive (New-TimeSpan -Minutes 5)}
 Write-Output "$name.skygridlab.com -> HTTPS gateway"
}
repadmin.exe /syncall /AdeP
if($LASTEXITCODE){throw 'DNS replication failed'}
