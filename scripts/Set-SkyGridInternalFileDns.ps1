$ErrorActionPreference = 'Stop'

Import-Module DnsServer

$zoneName = 'skygridlab.com'
$recordName = 'files'
$internalAddress = '192.168.1.154'

$records = @(Get-DnsServerResourceRecord -ZoneName $zoneName -Name $recordName -RRType A -ErrorAction SilentlyContinue)
foreach ($record in $records) {
    $address = $record.RecordData.IPv4Address.IPAddressToString
    if ($address -ne $internalAddress) {
        Remove-DnsServerResourceRecord -ZoneName $zoneName -InputObject $record -Force
    }
}

$current = @(Get-DnsServerResourceRecord -ZoneName $zoneName -Name $recordName -RRType A -ErrorAction SilentlyContinue)
if ($current.RecordData.IPv4Address.IPAddressToString -notcontains $internalAddress) {
    Add-DnsServerResourceRecordA -ZoneName $zoneName -Name $recordName `
        -IPv4Address $internalAddress -TimeToLive ([TimeSpan]::FromMinutes(5))
}

Clear-DnsServerCache -Force
repadmin.exe /syncall /AdeP | Out-Null

Get-DnsServerResourceRecord -ZoneName $zoneName -Name $recordName -RRType A |
    Select-Object HostName, TimeToLive, @{N='IPv4Address';E={$_.RecordData.IPv4Address.IPAddressToString}} |
    ConvertTo-Json
