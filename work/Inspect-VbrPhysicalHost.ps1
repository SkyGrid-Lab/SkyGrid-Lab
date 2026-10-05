Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
Get-VBRPhysicalHost -UpdateRequired | Format-List *
Disconnect-VBRServer
