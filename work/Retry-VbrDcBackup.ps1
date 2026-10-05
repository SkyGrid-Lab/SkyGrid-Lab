$ErrorActionPreference='Stop'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $job=Get-VBRJob -Name 'SkyGrid - Domain Controllers'
 if(Get-VBRBackupSession | Where-Object {$_.JobId -eq $job.Id -and $_.State -eq 'Working'}){throw 'DC job already active'}
 Start-VBRJob -Job $job -RetryBackup -RunAsync | Select Name,State,Result | ConvertTo-Json
} finally {Disconnect-VBRServer}
