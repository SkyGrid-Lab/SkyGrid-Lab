$ErrorActionPreference='Stop'
Import-Module DnsServer
$result=[ordered]@{}
$result.Dns=@(Get-DnsServerZone | Where-Object {-not $_.IsAutoCreated} | ForEach-Object {$zone=$_.ZoneName; Get-DnsServerResourceRecord -ZoneName $zone | Where-Object {$_.RecordType -in @('A','CNAME','MX','SRV','PTR')} | ForEach-Object { [pscustomobject]@{zone=$zone;name=$_.HostName;type=$_.RecordType;data=($_.RecordData|Select-Object * -ExcludeProperty CimClass,CimInstanceProperties,CimSystemProperties)}}})
$result.Computers=@(Get-ADComputer -Filter * -Properties DNSHostName,OperatingSystem | Select-Object Name,DNSHostName,OperatingSystem)
$result|ConvertTo-Json -Depth 6 -Compress
