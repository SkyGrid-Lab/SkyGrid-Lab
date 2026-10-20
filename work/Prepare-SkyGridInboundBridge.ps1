$ErrorActionPreference='Stop'
Set-Service iphlpsvc -StartupType Automatic
Start-Service iphlpsvc

# EX01 is the only active Exchange server. Remove the retired EX02 fallback
# before recreating the live bridge so this script is safe to rerun.
& netsh interface portproxy delete v4tov4 listenaddress=10.90.0.2 listenport=2527 | Out-Null
& netsh interface portproxy delete v4tov4 listenaddress=10.90.0.2 listenport=2526 | Out-Null
& netsh interface portproxy add v4tov4 listenaddress=10.90.0.2 listenport=2526 connectaddress=192.168.1.152 connectport=25
if($LASTEXITCODE){throw 'SMTP bridge configuration failed'}

Get-NetFirewallRule -DisplayName 'SkyGrid - Inbound SMTP bridge from edge' -ErrorAction SilentlyContinue |
 Remove-NetFirewallRule
New-NetFirewallRule -DisplayName 'SkyGrid - Inbound SMTP bridge from edge' -Direction Inbound -Action Allow -Protocol TCP -LocalAddress 10.90.0.2 -LocalPort 2526 -RemoteAddress 10.90.0.1 -Profile Any | Out-Null

Restart-Service iphlpsvc -Force
Write-Output 'SMTP bridge restricts inbound access to the WireGuard edge peer.'
Write-Output "192.168.1.152 SMTP reachable: $(Test-NetConnection 192.168.1.152 -Port 25 -InformationLevel Quiet)"
