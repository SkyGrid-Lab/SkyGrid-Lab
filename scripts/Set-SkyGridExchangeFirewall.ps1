$ErrorActionPreference = 'Stop'

Set-NetFirewallProfile -Profile Domain,Private,Public -Enabled True -DefaultInboundAction Block -DefaultOutboundAction Allow

$managementPorts = @('80', '3389', '5985', '5986')
$enabledInbound = Get-NetFirewallRule -Enabled True -Direction Inbound -Action Allow
foreach ($rule in $enabledInbound) {
    $filters = $rule | Get-NetFirewallPortFilter -ErrorAction SilentlyContinue
    foreach ($filter in $filters) {
        $ports = @($filter.LocalPort | ForEach-Object { [string]$_ })
        if ($ports.Count -eq 1 -and $managementPorts -contains $ports[0]) {
            $rule | Set-NetFirewallRule -RemoteAddress LocalSubnet | Out-Null
        }
    }
}

foreach ($name in 'SkyGrid - Public HTTPS 443', 'SkyGrid - Public SMTP 25') {
    Get-NetFirewallRule -DisplayName $name -ErrorAction SilentlyContinue | Remove-NetFirewallRule
}

New-NetFirewallRule -DisplayName 'SkyGrid - Public HTTPS 443' -Group 'SkyGrid External Publishing' `
    -Direction Inbound -Action Allow -Enabled True -Profile Domain,Private -Protocol TCP -LocalPort 443 -RemoteAddress Any | Out-Null
New-NetFirewallRule -DisplayName 'SkyGrid - Public SMTP 25' -Group 'SkyGrid External Publishing' `
    -Direction Inbound -Action Allow -Enabled True -Profile Domain,Private -Protocol TCP -LocalPort 25 -RemoteAddress Any | Out-Null

[pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    Profiles = Get-NetFirewallProfile | Select-Object Name, Enabled, DefaultInboundAction, DefaultOutboundAction
    PublishingRules = Get-NetFirewallRule -Group 'SkyGrid External Publishing' |
        Select-Object DisplayName, Enabled, Profile, Direction, Action
    ManagementRules = Get-NetFirewallRule -Enabled True -Direction Inbound -Action Allow |
        Where-Object {
            $p = $_ | Get-NetFirewallPortFilter -ErrorAction SilentlyContinue
            @($p.LocalPort | ForEach-Object { [string]$_ }) | Where-Object { $_ -in $managementPorts }
        } | Select-Object DisplayName, RemoteAddress
} | ConvertTo-Json -Depth 5 | Set-Content 'C:\ProgramData\SkyGrid-ExchangeFirewall.json' -Encoding UTF8
