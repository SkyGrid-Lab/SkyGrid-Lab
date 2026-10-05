Get-ScheduledTaskInfo 'SkyGrid Backup Reporting' | Select LastRunTime,LastTaskResult | ConvertTo-Json
if(Test-Path C:\ProgramData\SkyGrid\BackupReporting\last-report.json){Get-Content C:\ProgramData\SkyGrid\BackupReporting\last-report.json -Raw}
