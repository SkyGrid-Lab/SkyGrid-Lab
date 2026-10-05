$t=Get-ScheduledTask 'SkyGrid Starlink Telemetry'
$t.Actions | Format-List *
Get-ScheduledTaskInfo $t | Format-List LastRunTime,LastTaskResult
Start-ScheduledTask 'SkyGrid Starlink Telemetry'
Start-Sleep 3
Get-ScheduledTaskInfo $t | Format-List LastRunTime,LastTaskResult
