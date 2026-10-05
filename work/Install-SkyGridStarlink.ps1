$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\Monitoring'
Copy-Item C:\Windows\Temp\SkyGrid-MonitorServer-new.ps1 "$root\SkyGrid-MonitorServer.ps1" -Force
Copy-Item C:\Windows\Temp\SkyGrid-StarlinkAccess.ps1 "$root\SkyGrid-StarlinkAccess.ps1" -Force
Stop-ScheduledTask 'SkyGrid Monitoring API'
Start-Sleep 1
Start-ScheduledTask 'SkyGrid Monitoring API'
Start-Sleep 2
Start-ScheduledTask 'SkyGrid Monitoring Agent'
Write-Output 'Starlink access helper installed.'
