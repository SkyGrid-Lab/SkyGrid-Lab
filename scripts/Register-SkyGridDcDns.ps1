$ErrorActionPreference = 'Stop'
$target = 'SKYGRID-DC01.ad.skygridlab.com'
$domainZone = 'ad.skygridlab.com'
$forestZone = '_msdcs.ad.skygridlab.com'
$records = @(
    @{ Zone = $domainZone; Name = '_ldap._tcp'; Port = 389 },
    @{ Zone = $domainZone; Name = '_kerberos._tcp'; Port = 88 },
    @{ Zone = $domainZone; Name = '_kerberos._udp'; Port = 88 },
    @{ Zone = $domainZone; Name = '_kpasswd._tcp'; Port = 464 },
    @{ Zone = $domainZone; Name = '_kpasswd._udp'; Port = 464 },
    @{ Zone = $forestZone; Name = '_ldap._tcp.dc'; Port = 389 },
    @{ Zone = $forestZone; Name = '_kerberos._tcp.dc'; Port = 88 },
    @{ Zone = $forestZone; Name = '_ldap._tcp.gc'; Port = 3268 },
    @{ Zone = $forestZone; Name = '_ldap._tcp.pdc'; Port = 389 }
)
foreach ($record in $records) {
    $exists = Get-DnsServerResourceRecord -ZoneName $record.Zone -Name $record.Name -RRType SRV -ErrorAction SilentlyContinue |
        Where-Object { $_.RecordData.DomainName -eq $target -and $_.RecordData.Port -eq $record.Port }
    if (-not $exists) {
        Add-DnsServerResourceRecord -Srv -ZoneName $record.Zone -Name $record.Name -DomainName $target -Priority 0 -Weight 100 -Port $record.Port
    }
}

$guid = (Get-ADDomainController -Server localhost -Identity $env:COMPUTERNAME).ComputerObjectDN |
    Get-ADComputer -Server localhost -Properties ObjectGUID |
    Select-Object -ExpandProperty ObjectGUID
$alias = $guid.Guid.ToLowerInvariant()
if (-not (Get-DnsServerResourceRecord -ZoneName $forestZone -Name $alias -RRType CNAME -ErrorAction SilentlyContinue)) {
    Add-DnsServerResourceRecordCName -ZoneName $forestZone -Name $alias -HostNameAlias $target
}

Set-Content 'C:\ProgramData\SkyGrid-DcDns-Ready.log' -Value ("SUCCESS " + (Get-Date -Format o))
