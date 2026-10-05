$ErrorActionPreference='Stop'
if(Get-Service VeeamBackupSvc -ErrorAction SilentlyContinue){throw 'Veeam already installed'}
if(Test-Path C:\ProgramData\SkyGrid\VeeamSetup\provisioning.log){throw 'Installer already began; inspect instead of restarting'}
$record=Get-Content C:\ProgramData\SkyGrid\veeam-install-process.json | ConvertFrom-Json
$process=Get-CimInstance Win32_Process -Filter "ProcessId=$($record.Pid)"
if($process -and $process.CommandLine -notmatch 'Wait-SkyGridVeeamMedia.ps1'){throw 'PID no longer belongs to media waiter'}
if($process){Stop-Process -Id $record.Pid -Force}
Move-Item C:\ProgramData\SkyGrid\veeam-install-process.json C:\ProgramData\SkyGrid\veeam-install-process.previous.json
& C:\ProgramData\SkyGrid\Start-SkyGridVeeamInstall.ps1
