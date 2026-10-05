$ErrorActionPreference='Continue'
Get-Process setup,tar,veeam.silent.install -ErrorAction SilentlyContinue | Select-Object Id,ProcessName,StartTime | ConvertTo-Json
Get-Item C:\ProgramData\SkyGrid\VeeamSetup\media\setup.exe,C:\ProgramData\SkyGrid\VeeamSetup\media\plugins\kasten\VeeamKastenPlugin.msi -ErrorAction SilentlyContinue | Select-Object FullName,Length | ConvertTo-Json
Get-Service VeeamBackupSvc -ErrorAction SilentlyContinue | Select-Object Name,Status | ConvertTo-Json
Get-ChildItem C:\ProgramData\Veeam\Setup\Temp,C:\Users\Administrator\AppData\Local\Temp -Filter '*Setup*' -ErrorAction SilentlyContinue | Select-Object FullName,LastWriteTime | ConvertTo-Json
