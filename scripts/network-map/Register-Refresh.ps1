$ErrorActionPreference='Stop'
$user=[Security.Principal.WindowsIdentity]::GetCurrent().Name
$action=New-ScheduledTaskAction -Execute 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe' -Argument ('-NoProfile -NonInteractive -WindowStyle Hidden -File "'+$PSScriptRoot+'\Refresh-NetworkMap.ps1"') -WorkingDirectory (Split-Path $PSScriptRoot)
$triggers=@((New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 15)),(New-ScheduledTaskTrigger -AtLogOn -User $user))
$principal=New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Limited
$settings=New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Minutes 8) -StartWhenAvailable
Register-ScheduledTask -TaskName 'SkyGrid Network Map Refresh' -Action $action -Trigger $triggers -Principal $principal -Settings $settings -Description 'Read-only SkyGrid inventory; uses current user-bound vault; refreshes while administrator is logged in.' -Force | Out-Null
Start-ScheduledTask -TaskName 'SkyGrid Network Map Refresh'
Get-ScheduledTask -TaskName 'SkyGrid Network Map Refresh' | Select-Object TaskName,State,@{n='User';e={$_.Principal.UserId}},@{n='LogonType';e={$_.Principal.LogonType}}
