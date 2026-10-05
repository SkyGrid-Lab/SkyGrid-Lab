Import-Module GroupPolicy
Get-GPRegistryValue -Name 'SkyGrid - Role-Based Desktop Branding' -Key 'HKLM\Software\Microsoft\Windows\CurrentVersion\Run' | Format-List
$p='\\ad.skygridlab.com\SYSVOL\ad.skygridlab.com\Policies\{3345FBCB-7F17-429A-8508-7570B9E24189}\Machine\Scripts\scripts.ini'
Get-Content $p
Get-Content '\\ad.skygridlab.com\SYSVOL\ad.skygridlab.com\scripts\SkyGrid\Sync-SkyGridDesktop.ps1' -TotalCount 12
