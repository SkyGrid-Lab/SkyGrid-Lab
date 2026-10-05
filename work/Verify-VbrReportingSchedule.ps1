Get-ScheduledTaskInfo 'SkyGrid Backup Reporting' | Select LastRunTime,LastTaskResult | ConvertTo-Json
$c=Get-Content C:\ProgramData\SkyGrid\BackupReporting\last-report.json -Raw | ConvertFrom-Json
@{observedUtc=$c.observedUtc;vmCount=@($c.vms).Count;jobResults=@($c.jobs | Select name,result,state)}|ConvertTo-Json -Depth 5
