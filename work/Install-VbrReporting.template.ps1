$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\BackupReporting'
New-Item -ItemType Directory -Path $root -Force | Out-Null
icacls.exe $root /inheritance:r /grant:r '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-544:(OI)(CI)F' | Out-Null
@{token='REPORTINGTOKEN'} | ConvertTo-Json | Set-Content "$root\config.json"
Copy-Item C:\Windows\Temp\SkyGrid-VeeamCollector.ps1 "$root\SkyGrid-VeeamCollector.ps1" -Force
$action=New-ScheduledTaskAction -Execute powershell.exe -Argument '-NoProfile -ExecutionPolicy Bypass -File C:\ProgramData\SkyGrid\BackupReporting\SkyGrid-VeeamCollector.ps1'
$trigger=New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 5)
Register-ScheduledTask -TaskName 'SkyGrid Backup Reporting' -Action $action -Trigger $trigger -Settings (New-ScheduledTaskSettingsSet -ExecutionTimeLimit (New-TimeSpan -Minutes 3) -StartWhenAvailable -MultipleInstances IgnoreNew) -User SYSTEM -RunLevel Highest -Force | Out-Null
Start-ScheduledTask 'SkyGrid Backup Reporting'
Write-Output 'Backup collector scheduled.'
