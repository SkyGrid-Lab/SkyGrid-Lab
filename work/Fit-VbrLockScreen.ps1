$ErrorActionPreference='Stop'
$sid=(Get-LocalUser Administrator).SID.Value
$profile=(Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList\$sid").ProfileImagePath
$desktop=Get-ItemProperty "Registry::HKEY_USERS\$sid\Control Panel\Desktop"
$placement=Get-Content "$profile\AppData\Local\SkyGrid\WidgetPlacement.json" -Raw | ConvertFrom-Json
. C:\ProgramData\SkyGrid\Desktop\Render-SkyGridBackground.ps1
New-SkyGridBackground -Master C:\ProgramData\SkyGrid\Desktop\Branding\SkyGrid-CleanMaster.png -Destination C:\ProgramData\SkyGrid\Desktop\Branding\SkyGrid-LockScreen.png -Width $placement.Width -Height $placement.Height -LockScreen
Add-Type -AssemblyName System.Drawing
$wall=[Drawing.Image]::FromFile($desktop.Wallpaper)
$lock=[Drawing.Image]::FromFile('C:\ProgramData\SkyGrid\Desktop\Branding\SkyGrid-LockScreen.png')
try{@{Wallpaper=$desktop.Wallpaper;WallpaperSize=@{Width=$wall.Width;Height=$wall.Height};LockScreenSize=@{Width=$lock.Width;Height=$lock.Height};Widget=$placement;Rainmeter=@(Get-Process Rainmeter -ErrorAction SilentlyContinue | Select-Object Id,SessionId)}|ConvertTo-Json -Depth 5}finally{$wall.Dispose();$lock.Dispose()}
