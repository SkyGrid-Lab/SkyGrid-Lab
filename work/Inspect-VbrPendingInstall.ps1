$ErrorActionPreference='Stop'
$record=Get-Content C:\ProgramData\SkyGrid\veeam-install-process.json | ConvertFrom-Json
$record | ConvertTo-Json
Get-Process -Id $record.Pid -ErrorAction SilentlyContinue | Select-Object Id,ProcessName,StartTime
Get-Content C:\ProgramData\SkyGrid\veeam-install.stderr.log -Tail 8
Get-ChildItem C:\ProgramData\SkyGrid\VeeamSetup -ErrorAction SilentlyContinue | Select-Object Name,Length | ConvertTo-Json
Get-Content C:\ProgramData\SkyGrid\VeeamSetup\install-result.json -ErrorAction SilentlyContinue
Get-Service VeeamBackupSvc -ErrorAction SilentlyContinue | Select-Object Name,Status
