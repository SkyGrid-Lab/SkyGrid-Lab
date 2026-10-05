$ErrorActionPreference = 'Stop'
$log = 'C:\ProgramData\SkyGrid-DnsRepair.log'
try {
    Import-Module DnsServer
    if (-not (Get-DnsServerZone -Name 'ad.skygridlab.com' -ErrorAction SilentlyContinue)) {
        Add-DnsServerPrimaryZone -Name 'ad.skygridlab.com' -ReplicationScope Domain -DynamicUpdate Secure
    }
    if (-not (Get-DnsServerZone -Name '_msdcs.ad.skygridlab.com' -ErrorAction SilentlyContinue)) {
        Add-DnsServerPrimaryZone -Name '_msdcs.ad.skygridlab.com' -ReplicationScope Forest -DynamicUpdate Secure
    }
    Clear-DnsServerCache -Force
    ipconfig /flushdns | Out-Null
    ipconfig /registerdns | Out-Null
    Restart-Service Netlogon -Force
    nltest /dsregdns | Out-Null
    Start-Sleep -Seconds 5
    Set-Content $log -Value ("SUCCESS " + (Get-Date -Format o))
}
catch {
    Set-Content $log -Value ($_ | Out-String)
    exit 1
}
