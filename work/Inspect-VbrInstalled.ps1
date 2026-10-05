Get-Service VeeamBackupSvc | Select-Object Name,Status,StartType | ConvertTo-Json
Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -Filter 'SuiteEngine*' | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object {Get-Content $_.FullName -Tail 20}
Get-Module -ListAvailable Veeam.Backup.PowerShell | Select-Object Name,Version,Path | ConvertTo-Json
