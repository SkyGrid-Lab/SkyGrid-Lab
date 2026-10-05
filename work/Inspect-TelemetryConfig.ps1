Get-Content C:\ProgramData\SkyGrid\StarlinkTelemetry\Start-Service.ps1
Get-NetTCPConnection -State Listen | Where-Object {$_.LocalPort -eq 8088} | Format-List LocalAddress,OwningProcess
Get-ChildItem C:\ProgramData\SkyGrid\StarlinkTelemetry -Filter '*.log' | ForEach-Object {Write-Output $_.Name; Get-Content $_.FullName -Tail 5}
Get-NetFirewallRule | Where-Object {$_.DisplayName -match 'Telemetry|Starlink'} | ForEach-Object {Write-Output $_.DisplayName; $_|Get-NetFirewallAddressFilter|Format-List RemoteAddress}
