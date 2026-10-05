Get-NetTCPConnection -State Listen -LocalPort 2526,2527 -ErrorAction SilentlyContinue | Select-Object LocalAddress,LocalPort
netsh interface portproxy show all
Get-NetFirewallRule -Enabled True -Direction Inbound -Action Block | Select-Object DisplayName
Get-NetFirewallRule -DisplayName 'SkyGrid - Inbound SMTP bridge from edge' | Get-NetFirewallAddressFilter
Get-Service iphlpsvc
