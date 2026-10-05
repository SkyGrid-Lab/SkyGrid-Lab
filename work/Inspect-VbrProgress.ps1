$ErrorActionPreference='Stop'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try { foreach($s in @(Get-VBRBackupSession | Where-Object State -eq Working)) {Get-VBRTaskSession -Session $s | Select Name,Status,@{n='Percent';e={$_.Progress.Percents}},@{n='ReadGB';e={[math]::Round($_.Progress.ReadSize/1GB,1)}} | ConvertTo-Json} } finally {Disconnect-VBRServer}
