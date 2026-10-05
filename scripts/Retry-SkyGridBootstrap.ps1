$ErrorActionPreference = 'Stop'
Get-NetAdapter | Where-Object Status -ne 'Disabled' | ForEach-Object {
    Disable-NetAdapterBinding -Name $_.Name -ComponentID ms_tcpip6 -ErrorAction SilentlyContinue
}
Clear-DnsClientCache
& 'C:\ProgramData\SkyGrid-Bootstrap.ps1'
