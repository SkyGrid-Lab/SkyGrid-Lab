$ErrorActionPreference='Stop'
Set-Service iphlpsvc -StartupType Automatic
Start-Service iphlpsvc
foreach($pair in @(@{port=2526;target='192.168.1.152'},@{port=2527;target='192.168.1.153'})){
 & netsh interface portproxy add v4tov4 listenaddress=10.90.0.2 "listenport=$($pair.port)" "connectaddress=$($pair.target)" connectport=25
 if($LASTEXITCODE){throw 'SMTP bridge configuration failed'}
}
if(-not (Get-NetFirewallRule -DisplayName 'SkyGrid - Inbound SMTP bridge from edge' -ErrorAction SilentlyContinue)){
 New-NetFirewallRule -DisplayName 'SkyGrid - Inbound SMTP bridge from edge' -Direction Inbound -Action Allow -Protocol TCP -LocalAddress 10.90.0.2 -LocalPort 2526,2527 -RemoteAddress 10.90.0.1 -Profile Any | Out-Null
}
Write-Output 'SMTP bridge restricts inbound access to the WireGuard edge peer.'
foreach($ip in '192.168.1.152','192.168.1.153'){Write-Output "$ip SMTP reachable: $(Test-NetConnection $ip -Port 25 -InformationLevel Quiet)"}
