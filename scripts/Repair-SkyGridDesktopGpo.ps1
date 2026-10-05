$ErrorActionPreference='Stop'
Import-Module ActiveDirectory
Import-Module GroupPolicy
$name='SkyGrid - Role-Based Desktop Branding'
$gpo=Get-GPO -Name $name
$gpo.GpoStatus='AllSettingsEnabled'
$domain=Get-ADDomain
$source="\\$($domain.DNSRoot)\SYSVOL\$($domain.DNSRoot)\scripts\SkyGrid"
$root="C:\Windows\SYSVOL\sysvol\$($domain.DNSRoot)\Policies\{$($gpo.Id)}"
$startup=Join-Path $root 'Machine\Scripts\Startup'
New-Item -ItemType Directory $startup -Force | Out-Null
Copy-Item "$source\Sync-SkyGridDesktop.ps1" $startup -Force
@'
[Startup]
0CmdLine=powershell.exe
0Parameters=-NoProfile -ExecutionPolicy Bypass -File "Sync-SkyGridDesktop.ps1"
'@ | Set-Content (Join-Path $root 'Machine\Scripts\scripts.ini') -Encoding Unicode
$dn="CN={$($gpo.Id)},CN=Policies,CN=System,$($domain.DistinguishedName)"
$obj=Get-ADObject $dn -Properties gPCMachineExtensionNames
$pair='[{42B5FAAE-6536-11D2-AE5A-0000F87571E3}{40B6664F-4972-11D1-A7CA-0000F87571E3}]'
if($obj.gPCMachineExtensionNames -notmatch '42B5FAAE') {Set-ADObject $dn -Replace @{gPCMachineExtensionNames=([string]$obj.gPCMachineExtensionNames+$pair)}}
Set-GPRegistryValue -Name $name -Key 'HKLM\Software\Policies\Microsoft\Windows\Personalization' -ValueName LockScreenImage -Type String -Value 'C:\ProgramData\SkyGrid\Desktop\Branding\SkyGrid-LockScreen.png' | Out-Null
Set-GPRegistryValue -Name $name -Key 'HKLM\Software\Policies\Microsoft\Windows\Personalization' -ValueName NoChangingLockScreen -Type DWord -Value 1 | Out-Null
Set-GPRegistryValue -Name $name -Key 'HKLM\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services' -ValueName fNoRemoteDesktopWallpaper -Type DWord -Value 0 | Out-Null
Set-GPRegistryValue -Name $name -Key 'HKCU\Software\Microsoft\Windows\CurrentVersion\Run' -ValueName SkyGridWallpaper -Type String -Value 'powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "C:\ProgramData\SkyGrid\Desktop\Apply-SkyGridDesktop.ps1"' | Out-Null
Set-GPRegistryValue -Name $name -Key 'HKLM\Software\Policies\Microsoft\Windows\System' -ValueName RunStartupScriptSync -Type DWord -Value 1 | Out-Null
repadmin /syncall /AdeP | Out-Null
Get-GPOReport -Name $name -ReportType Xml -Path C:\Windows\Temp\SkyGridDesktopGpo.xml
'Complete' | Set-Content C:\Windows\Temp\SkyGridDesktopGpo.result
