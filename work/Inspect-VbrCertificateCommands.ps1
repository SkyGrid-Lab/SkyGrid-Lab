Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
Get-Command *VBR* | Where-Object {$_.Name -match 'Certificate|vCenter|Rescan'} | Select-Object Name | ConvertTo-Json
Get-Command Set-VBRvCenter -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Parameters | Select-Object -ExpandProperty Keys
Disconnect-VBRServer
