param([string]$source='\\ad.skygridlab.com\SYSVOL\ad.skygridlab.com\scripts\SkyGrid')
$ErrorActionPreference='Stop'
$cache='C:\ProgramData\SkyGrid\Desktop'
New-Item -ItemType Directory -Path $cache -Force | Out-Null
Copy-Item "$source\Branding", "$source\Rainmeter" $cache -Recurse -Force
Copy-Item "$source\Apply-SkyGridWallpaper.ps1", "$source\Apply-SkyGridDesktop.ps1" $cache -Force
Copy-Item "$source\Render-SkyGridBackground.ps1" $cache -Force
. "$cache\Render-SkyGridBackground.ps1"
$video=Get-CimInstance Win32_VideoController | Where-Object CurrentHorizontalResolution -gt 0 | Select-Object -First 1
$width=if($video){[int]$video.CurrentHorizontalResolution}else{1920}
$height=if($video){[int]$video.CurrentVerticalResolution}else{1080}
New-SkyGridBackground -Master "$cache\Branding\SkyGrid-CleanMaster.png" -Destination "$cache\Branding\SkyGrid-LockScreen.png" -Width $width -Height $height -LockScreen
$key='HKLM:\Software\Policies\Microsoft\Windows\Personalization'
New-Item -Path $key -Force | Out-Null
New-ItemProperty -Path $key -Name LockScreenImage -Value "$cache\Branding\SkyGrid-LockScreen.png" -PropertyType String -Force | Out-Null
New-ItemProperty -Path $key -Name NoChangingLockScreen -Value 1 -PropertyType DWord -Force | Out-Null
$rdp='HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'
New-Item $rdp -Force | Out-Null
New-ItemProperty $rdp -Name fNoRemoteDesktopWallpaper -Value 0 -PropertyType DWord -Force | Out-Null
$run='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
New-ItemProperty $run -Name SkyGridDesktop -Value ('powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "'+$cache+'\Apply-SkyGridDesktop.ps1"') -PropertyType String -Force | Out-Null
[pscustomobject]@{Computer=$env:COMPUTERNAME;Updated=(Get-Date -Format o);Cache=$cache;Files=@(Get-ChildItem $cache -Recurse -File).Count} | ConvertTo-Json | Set-Content "$cache\MachineDeployment.json"
