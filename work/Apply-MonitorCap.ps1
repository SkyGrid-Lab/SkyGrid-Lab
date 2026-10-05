$ErrorActionPreference='Stop'
$r='C:\ProgramData\SkyGrid\Monitoring'
Copy-Item "$r\SkyGrid-MonitorServer.ps1" "$r\SkyGrid-MonitorServer.before-cap.ps1"
Copy-Item C:\Windows\Temp\SkyGrid-MonitorServer-cap.ps1 "$r\SkyGrid-MonitorServer.ps1" -Force
Stop-ScheduledTask 'SkyGrid Monitoring API';Start-Sleep 2;Start-ScheduledTask 'SkyGrid Monitoring API'
