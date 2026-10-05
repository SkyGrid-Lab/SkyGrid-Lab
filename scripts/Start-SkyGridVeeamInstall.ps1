$ErrorActionPreference='Stop'
if($env:COMPUTERNAME -ne 'SKYGRID-VBR01'){throw 'Wrong target'}
if(Get-Service VeeamBackupSvc -ErrorAction SilentlyContinue){throw 'Veeam already installed'}
if(Test-Path C:\ProgramData\SkyGrid\veeam-install-process.json){throw 'An installation was already launched; inspect its state'}
$p=Start-Process C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','C:\ProgramData\SkyGrid\Wait-SkyGridVeeamMedia.ps1' -PassThru -RedirectStandardOutput C:\ProgramData\SkyGrid\veeam-install.stdout.log -RedirectStandardError C:\ProgramData\SkyGrid\veeam-install.stderr.log
[pscustomobject]@{Pid=$p.Id;Started=(Get-Date).ToString('o');Status='Waiting for verified private installation media'} | ConvertTo-Json | Set-Content C:\ProgramData\SkyGrid\veeam-install-process.json
Get-Content C:\ProgramData\SkyGrid\veeam-install-process.json
