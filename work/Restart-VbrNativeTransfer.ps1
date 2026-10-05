$ErrorActionPreference='Stop'
if(Get-Service VeeamBackupSvc -ErrorAction SilentlyContinue){throw 'Veeam already installed'}
if(Test-Path C:\ProgramData\SkyGrid\VeeamSetup\media){throw 'Media extraction or installation has begun; do not interrupt'}
$r=Get-Content C:\ProgramData\SkyGrid\veeam-install-process.json | ConvertFrom-Json
$p=Get-CimInstance Win32_Process -Filter "ProcessId=$($r.Pid)"
if($p -and $p.CommandLine -notmatch 'Wait-SkyGridVeeamMedia.ps1'){throw 'Worker PID identity changed'}
if($p){Stop-Process -Id $r.Pid -Force}
Move-Item C:\ProgramData\SkyGrid\veeam-install-process.json C:\ProgramData\SkyGrid\veeam-install-process.slow-transfer.json
$new=Start-Process powershell.exe -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','C:\ProgramData\SkyGrid\Wait-SkyGridVeeamMedia.ps1' -PassThru -RedirectStandardOutput C:\ProgramData\SkyGrid\veeam-install.stdout.log -RedirectStandardError C:\ProgramData\SkyGrid\veeam-install.stderr.log
[pscustomobject]@{Pid=$new.Id;Started=(Get-Date).ToString('o');Status='Verified LAN media transfer and installation'} | ConvertTo-Json | Set-Content C:\ProgramData\SkyGrid\veeam-install-process.json
Get-Content C:\ProgramData\SkyGrid\veeam-install-process.json
