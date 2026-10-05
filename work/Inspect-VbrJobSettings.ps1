$ProgressPreference='SilentlyContinue'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 Find-VBRViEntity -Name 'SKYGRID-*' -VMsAndTemplates | Select-Object Name,Type | ConvertTo-Json
 Get-Command Set-VBRJobVssOptions,Set-VBRJobVssCredentials,Set-VBRJobOptions,Start-VBRJob,Set-VBRViProxy -Syntax
 $o=New-VBRJobOptions -ForBackupJob
 $o.BackupStorageOptions | Format-List *
 $o.VssOptions | Format-List *
} finally {Disconnect-VBRServer}
