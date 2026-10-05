Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Get-Command -Module Veeam.Backup.PowerShell | Where-Object {$_.Name -match '(Upgrade|Update).*(Server|Component)|Install.*(Server|Component)'} | Select-Object Name | ConvertTo-Json
Get-Service VeeamDeploySvc | Select-Object Name,Status | ConvertTo-Json
Get-ChildItem 'C:\Windows\Veeam\Backup','C:\Program Files\Veeam\Backup and Replication\Backup' -Filter '*Installer*' -ErrorAction SilentlyContinue | Select-Object FullName,@{n='Version';e={$_.VersionInfo.FileVersion}} | ConvertTo-Json
