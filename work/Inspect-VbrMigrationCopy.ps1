$root='C:\ProgramData\SkyGrid\Migration'
Get-Content (Join-Path $root 'copy-error.log') -Tail 8 -ErrorAction SilentlyContinue
Get-CimInstance Win32_Process | Where-Object {$_.Name -eq 'robocopy.exe' -or ($_.Name -eq 'powershell.exe' -and $_.CommandLine -like '*Run-VbrMigrationCopy.ps1*')} | Select-Object Name,ProcessId,ReadTransferCount,WriteTransferCount | ConvertTo-Json
Test-Path (Join-Path $root 'target-credential.clixml')
Get-Content '\\192.168.1.108\F$\SkyGrid-Migration-2026-10-08\inventory\copy-status.json' -ErrorAction SilentlyContinue
