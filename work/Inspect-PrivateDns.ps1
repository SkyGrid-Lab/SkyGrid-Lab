Import-Module DnsServer
Get-DnsServerZone | Select ZoneName,ZoneType | ConvertTo-Json
