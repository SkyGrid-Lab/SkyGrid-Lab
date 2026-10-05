$ErrorActionPreference='Stop'
$r='C:\ProgramData\SkyGrid\BackupReporting'
Copy-Item C:\Windows\Temp\SkyGrid-VbrMonitorAgent.ps1 "$r\SkyGrid-VbrMonitorAgent.ps1" -Force
$a=New-ScheduledTaskAction -Execute powershell.exe -Argument '-NoProfile -ExecutionPolicy Bypass -File C:\ProgramData\SkyGrid\BackupReporting\SkyGrid-VbrMonitorAgent.ps1'
$t=New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 1)
Register-ScheduledTask -TaskName 'SkyGrid VBR Monitoring Agent' -Action $a -Trigger $t -Settings (New-ScheduledTaskSettingsSet -ExecutionTimeLimit (New-TimeSpan -Minutes 1) -StartWhenAvailable -MultipleInstances IgnoreNew) -User SYSTEM -RunLevel Highest -Force | Out-Null
Start-ScheduledTask 'SkyGrid VBR Monitoring Agent'
