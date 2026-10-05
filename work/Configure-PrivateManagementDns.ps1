$ErrorActionPreference='Stop'
Import-Module DnsServer
$aliases=@{vcsa='192.168.1.135';vcenter='192.168.1.135';esxi01='192.168.1.132';esxi02='192.168.1.133';esxi03='192.168.1.134';app01='192.168.1.155';vbr01='192.168.1.156'}
foreach($name in $aliases.Keys){
 $existing=@(Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name $name -RRType A -ErrorAction SilentlyContinue)
 if($existing.Count -and @($existing|Where-Object {$_.RecordData.IPv4Address.IPAddressToString -ne $aliases[$name]}).Count){throw "Existing $name alias points elsewhere"}
 if(-not $existing){Add-DnsServerResourceRecordA -ZoneName skygridlab.com -Name $name -IPv4Address $aliases[$name] -TimeToLive (New-TimeSpan -Minutes 5)}
 Write-Output "$name.skygridlab.com -> $($aliases[$name])"
}
