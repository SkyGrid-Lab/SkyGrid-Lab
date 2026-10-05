$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\StarlinkTelemetry'
$launcher=@'
$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\StarlinkTelemetry'
$env:HOST='10.90.0.2'
$env:PORT='8088'
$env:DISH_ADDRESS='192.168.100.1:9200'
$env:AUTH_USERNAME=''
$env:AUTH_PASSWORD=''
& "$root\starlink-telemetry.exe" *> "$root\service.log"
'@
Set-Content "$root\Start-Service.ps1" $launcher
$action=New-ScheduledTaskAction -Execute 'powershell.exe' -Argument '-NoProfile -ExecutionPolicy Bypass -File C:\ProgramData\SkyGrid\StarlinkTelemetry\Start-Service.ps1'
$trigger=New-ScheduledTaskTrigger -AtStartup
$settings=New-ScheduledTaskSettingsSet -ExecutionTimeLimit ([TimeSpan]::Zero) -RestartCount 10 -RestartInterval (New-TimeSpan -Minutes 1) -MultipleInstances IgnoreNew -StartWhenAvailable
Register-ScheduledTask -TaskName 'SkyGrid Starlink Telemetry' -Action $action -Trigger $trigger -Settings $settings -User SYSTEM -RunLevel Highest -Force | Out-Null
if(-not(Get-NetFirewallRule -Name SkyGridTelemetryEdge -ErrorAction SilentlyContinue)){New-NetFirewallRule -Name SkyGridTelemetryEdge -DisplayName 'SkyGrid telemetry from edge gateway' -Direction Inbound -Action Allow -Protocol TCP -LocalAddress 10.90.0.2 -LocalPort 8088 -RemoteAddress 10.90.0.1 -Profile Any | Out-Null}
Start-ScheduledTask -TaskName 'SkyGrid Starlink Telemetry'
Start-Sleep -Seconds 3
Invoke-RestMethod 'http://10.90.0.2:8088/health'
Invoke-RestMethod 'http://10.90.0.2:8088/api/dish/status' -Method Post -ContentType application/json | ConvertTo-Json -Depth 3
