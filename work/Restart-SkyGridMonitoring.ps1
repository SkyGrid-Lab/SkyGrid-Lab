$ErrorActionPreference='Stop'
Stop-ScheduledTask 'SkyGrid Monitoring API'
Start-Sleep 1
Start-ScheduledTask 'SkyGrid Monitoring API'
Start-Sleep 2
Start-ScheduledTask 'SkyGrid Monitoring Agent'
Write-Output 'Monitoring API updated; server agents will refresh within one minute.'
