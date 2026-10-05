$ErrorActionPreference='Stop'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $s=Get-VBRBackupSession | Sort CreationTime -Descending | Select -First 1
 $s | Select Name,State,Result | ConvertTo-Json
 foreach($t in @(Get-VBRTaskSession -Session $s)) {
 $t | Select Name,Status,@{n='Percent';e={$_.Progress.Percents}},@{n='ReadMB';e={[math]::Round($_.Progress.ReadSize/1MB,1)}},@{n='Reason';e={$_.Info.Reason}} | ConvertTo-Json
 $t.Logger.GetLog().UpdatedRecords | Select -Last 10 | Select Title,Status | ConvertTo-Json
 }
} finally {Disconnect-VBRServer}
