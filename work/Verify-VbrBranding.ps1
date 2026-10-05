$ErrorActionPreference='Stop'
$sid=(Get-LocalUser Administrator).SID.Value
$profile=(Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList\$sid").ProfileImagePath
$desktop=Get-ItemProperty "Registry::HKEY_USERS\$sid\Control Panel\Desktop"
$placement=Get-Content "$profile\AppData\Local\SkyGrid\WidgetPlacement.json" -Raw | ConvertFrom-Json
Add-Type -AssemblyName System.Drawing
$wall=[Drawing.Image]::FromFile($desktop.Wallpaper)
$lock=[Drawing.Image]::FromFile('C:\ProgramData\SkyGrid\Desktop\Branding\SkyGrid-LockScreen.png')
try{@{Wallpaper=$desktop.Wallpaper;WallpaperSize=@{Width=$wall.Width;Height=$wall.Height};LockScreenSize=@{Width=$lock.Width;Height=$lock.Height};Widget=$placement;Rainmeter=@(Get-Process Rainmeter -ErrorAction SilentlyContinue | Select-Object Id,SessionId)}|ConvertTo-Json -Depth 5}finally{$wall.Dispose();$lock.Dispose()}
