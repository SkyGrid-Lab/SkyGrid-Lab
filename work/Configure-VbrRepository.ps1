$ErrorActionPreference='Stop'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 if((Get-Volume -DriveLetter R).FileSystemLabel -ne 'SkyGridBackups'){throw 'Unexpected repository volume'}
 $repo=Get-VBRBackupRepository -Name 'SkyGrid vSAN Repository' -ErrorAction SilentlyContinue
 if(!$repo){$repo=Add-VBRBackupRepository -Name 'SkyGrid vSAN Repository' -Folder 'R:\Backups' -Type WinLocal -Server (Get-VBRServer -Name SKYGRID-VBR01) -LimitConcurrentJobs -MaxConcurrentJobs 2}
 $repo | Select-Object Name,Type | ConvertTo-Json
 Get-Command Add-VBRCredentials,Find-VBRViEntity,Add-VBRViBackupJob,Set-VBRJobSchedule -Syntax
} finally {Disconnect-VBRServer}

