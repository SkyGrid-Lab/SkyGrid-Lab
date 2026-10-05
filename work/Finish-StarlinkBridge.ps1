$ErrorActionPreference='Stop'
Copy-Item C:\Windows\Temp\SkyGrid-StarlinkAccess-new.ps1 C:\ProgramData\SkyGrid\Monitoring\SkyGrid-StarlinkAccess.ps1 -Force
Copy-Item C:\Windows\Temp\Start-SkyGridTelemetryPersistent.ps1 C:\ProgramData\SkyGrid\StarlinkTelemetry\Start-Service.ps1 -Force
$settings=New-ScheduledTaskSettingsSet -ExecutionTimeLimit ([TimeSpan]::Zero) -RestartCount 3 -RestartInterval (New-TimeSpan -Minutes 1) -StartWhenAvailable -MultipleInstances IgnoreNew
Set-ScheduledTask 'SkyGrid Starlink Telemetry' -Settings $settings|Out-Null
Stop-ScheduledTask 'SkyGrid Monitoring API'
Start-Sleep 1
Start-ScheduledTask 'SkyGrid Monitoring API'
Stop-ScheduledTask 'SkyGrid Starlink Telemetry'
Start-Sleep 1
Start-ScheduledTask 'SkyGrid Starlink Telemetry'
Start-Sleep 3
Write-Output 'Diagnostics target corrected and telemetry restart recovery enabled.'
