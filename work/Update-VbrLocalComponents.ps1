$ErrorActionPreference='Stop'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $targets=@(Get-VBRPhysicalHost -UpdateRequired | Where-Object {$_.Name -eq 'This server'})
 $targets | Select-Object Name | ConvertTo-Json
 if($targets.Count){Update-VBRServerComponent -Component $targets}
} finally {Disconnect-VBRServer}

