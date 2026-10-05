$ErrorActionPreference='Stop'
$source='C:\ProgramData\SkyGrid\Desktop'
if(-not (Test-Path "$source\MachineDeployment.json")) { & '\\ad.skygridlab.com\SYSVOL\ad.skygridlab.com\scripts\SkyGrid\Sync-SkyGridDesktop.ps1' }
$cache='C:\ProgramData\SkyGrid\Branding'
New-Item -ItemType Directory -Path $cache -Force | Out-Null
Copy-Item "$source\Branding\*.png" $cache -Force
$wallpaper='C:\ProgramData\SkyGrid\Desktop\Branding\SkyGrid-LockScreen.png'
$key='HKLM:\Software\Policies\Microsoft\Windows\Personalization'
New-Item -Path $key -Force | Out-Null
New-ItemProperty -Path $key -Name LockScreenImage -Value $wallpaper -PropertyType String -Force | Out-Null
$results=@()
foreach($process in Get-CimInstance Win32_Process -Filter "Name='explorer.exe'") {
    $owner=Invoke-CimMethod -InputObject $process -MethodName GetOwner
    if($owner.ReturnValue -ne 0){continue}
    $user=$owner.Domain+'\'+$owner.User
    $name='SkyGrid Desktop Apply '+$process.SessionId
    $action=New-ScheduledTaskAction -Execute 'powershell.exe' -Argument ('-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "'+$source+'\Apply-SkyGridDesktop.ps1"')
    $principal=New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Limited
    Register-ScheduledTask -TaskName $name -Action $action -Principal $principal -Force | Out-Null
    Start-ScheduledTask -TaskName $name
    $results += [pscustomobject]@{User=$user;Task=$name}
}
[pscustomobject]@{Computer=$env:COMPUTERNAME;LockScreen=$wallpaper;ActiveSessions=$results} | ConvertTo-Json -Depth 5 | Set-Content 'C:\ProgramData\SkyGrid\Branding\Deployment.json'
