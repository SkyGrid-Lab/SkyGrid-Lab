$ErrorActionPreference='Stop'
Import-Module Veeam.Backup.PowerShell
Connect-VBRServer -Server localhost
Get-VBRServer | Select-Object Name,Type | ConvertTo-Json
Get-VBRBackupRepository | Select-Object Name,Path,Type | ConvertTo-Json
Get-VBRJob | Select-Object Name | ConvertTo-Json
(Get-Item 'C:\Program Files\Veeam\Backup and Replication\Backup\Veeam.Backup.Service.exe').VersionInfo | Select-Object FileVersion,ProductVersion | ConvertTo-Json
Get-Command Add-VBRBackupRepository,Add-VBRvCenter -Syntax
Disconnect-VBRServer
