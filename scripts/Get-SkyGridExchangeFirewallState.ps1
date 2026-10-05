$profiles = Get-NetFirewallProfile | Select-Object Name, Enabled, DefaultInboundAction, DefaultOutboundAction
$listeners = Get-NetTCPConnection -State Listen | Where-Object LocalPort -in 25, 80, 443, 587, 717, 3389, 5985, 5986 |
    Select-Object LocalAddress, LocalPort, OwningProcess
$allowRules = Get-NetFirewallRule -Enabled True -Direction Inbound -Action Allow -ErrorAction SilentlyContinue |
    Get-NetFirewallPortFilter -ErrorAction SilentlyContinue |
    Where-Object { $_.LocalPort -match '(^|,)(25|80|443|587|3389|5985|5986)(,|$)' -or $_.LocalPort -eq 'Any' } |
    Select-Object Protocol, LocalPort, RemotePort
[pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    Profiles = $profiles
    Listeners = $listeners
    MatchingAllowPortFilters = $allowRules
} | ConvertTo-Json -Depth 5
