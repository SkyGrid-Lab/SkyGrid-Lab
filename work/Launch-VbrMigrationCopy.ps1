$ErrorActionPreference='Stop'
$data=[Console]::In.ReadToEnd() | ConvertFrom-Json
$root='C:\ProgramData\SkyGrid\Migration'
New-Item -ItemType Directory -Path $root -Force | Out-Null
$existing=@(Get-CimInstance Win32_Process | Where-Object {$_.Name -eq 'powershell.exe' -and $_.CommandLine -like '*Run-VbrMigrationCopy.ps1*'})
if($existing.Count){throw 'Migration copy is already running; no duplicate launched.'}
$credential=[pscredential]::new($data.username,(ConvertTo-SecureString $data.password -AsPlainText -Force))
$credential | Export-Clixml (Join-Path $root 'target-credential.clixml')
$p=Start-Process powershell.exe -WindowStyle Hidden -ArgumentList '-NoProfile -ExecutionPolicy Bypass -File C:\ProgramData\SkyGrid\Migration\Run-VbrMigrationCopy.ps1' -RedirectStandardOutput (Join-Path $root 'copy-output.log') -RedirectStandardError (Join-Path $root 'copy-error.log') -PassThru
@{workerPid=$p.Id;startedUtc=[DateTime]::UtcNow.ToString('o')}|ConvertTo-Json
