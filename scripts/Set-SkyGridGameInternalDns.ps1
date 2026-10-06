$ErrorActionPreference='Stop'
Import-Module DnsServer
foreach($item in @(@{Name='games';IP='129.213.59.247'},@{Name='game-node';IP='129.213.59.247'},@{Name='play';IP='192.168.1.157'},@{Name='game01';IP='192.168.1.157'},@{Name='skygrid-game01';IP='192.168.1.157'})){
 $r=@(Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name $item.Name -ErrorAction SilentlyContinue)
 if(!$r.Count){Add-DnsServerResourceRecordA -ZoneName skygridlab.com -Name $item.Name -IPv4Address $item.IP -TimeToLive (New-TimeSpan -Minutes 5)}
 elseif(@($r|Where-Object {$_.RecordType -ne 'A' -or $_.RecordData.IPv4Address.IPAddressToString -ne $item.IP}).Count){throw "Conflict $($item.Name)"}
}
$r=@(Get-DnsServerResourceRecord -ZoneName skygridlab.com -Name '_minecraft._tcp' -ErrorAction SilentlyContinue)
if(!$r.Count){Add-DnsServerResourceRecord -Srv -ZoneName skygridlab.com -Name '_minecraft._tcp' -DomainName 'play.skygridlab.com.' -Priority 0 -Weight 0 -Port 25565 -TimeToLive (New-TimeSpan -Minutes 5)}
Write-Output 'Internal Minecraft and game management DNS configured'
