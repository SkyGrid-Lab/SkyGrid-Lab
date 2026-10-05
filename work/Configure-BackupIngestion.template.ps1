$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\Monitoring'
$c=Get-Content "$root\server.json" -Raw | ConvertFrom-Json
$c | Add-Member backupToken 'REPORTINGTOKEN' -Force
$c | ConvertTo-Json | Set-Content "$root\server.json"
Copy-Item "$root\SkyGrid-MonitorServer.ps1" "$root\SkyGrid-MonitorServer.before-backups.ps1"
Copy-Item C:\Windows\Temp\SkyGrid-MonitorServer-backups.ps1 "$root\SkyGrid-MonitorServer.ps1" -Force
if(-not(Get-NetFirewallRule -Name SkyGridBackupReporting -ErrorAction SilentlyContinue)){New-NetFirewallRule -Name SkyGridBackupReporting -DisplayName 'VBR backup reporting to monitoring' -Direction Inbound -Protocol TCP -LocalPort 8091 -RemoteAddress 192.168.1.156 -Action Allow -Profile Any | Out-Null}
Stop-ScheduledTask 'SkyGrid Monitoring API'
Start-Sleep 2
Start-ScheduledTask 'SkyGrid Monitoring API'
Write-Output 'Backup ingestion configured.'
