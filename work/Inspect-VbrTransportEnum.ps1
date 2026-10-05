Import-Module Veeam.Backup.PowerShell -DisableNameChecking
[Enum]::GetNames((Get-Command Set-VBRViProxy).Parameters['TransportMode'].ParameterType)
Get-Command Enable-VBRJobSchedule -Syntax
