$ErrorActionPreference='Stop'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
Get-VBRRestorePoint | Select Name,CreationTime,Type | ConvertTo-Json
Get-Command Start-VBRWindowsFileRestore,Stop-VBRWindowsFileRestore,Start-VBRWindowsGuestItemRestore -Syntax
}finally {Disconnect-VBRServer}

