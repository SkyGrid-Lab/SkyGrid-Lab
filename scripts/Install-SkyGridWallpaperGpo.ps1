$ErrorActionPreference = 'Stop'

Import-Module ActiveDirectory
Import-Module GroupPolicy

$domain = Get-ADDomain
$gpoName = 'SkyGrid - Role-Based Desktop Branding'
$stagingRoot = 'C:\ProgramData\SkyGrid-Wallpaper-Staging'
$sysvolRoot = "C:\Windows\SYSVOL\sysvol\$($domain.DNSRoot)\scripts\SkyGrid"
$brandingRoot = Join-Path $sysvolRoot 'Branding'

$requiredFiles = @(
    'SkyGrid-Server-1920x1080.png',
    'SkyGrid-User-1920x1080.png',
    'SkyGrid-Admin-1920x1080.png',
    'Apply-SkyGridWallpaper.ps1'
)
foreach ($file in $requiredFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $stagingRoot $file))) {
        throw "Missing staged file: $file"
    }
}

New-Item -ItemType Directory -Path $brandingRoot -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $stagingRoot 'SkyGrid-Server-1920x1080.png') -Destination $brandingRoot -Force
Copy-Item -LiteralPath (Join-Path $stagingRoot 'SkyGrid-User-1920x1080.png') -Destination $brandingRoot -Force
Copy-Item -LiteralPath (Join-Path $stagingRoot 'SkyGrid-Admin-1920x1080.png') -Destination $brandingRoot -Force
Copy-Item -LiteralPath (Join-Path $stagingRoot 'Apply-SkyGridWallpaper.ps1') -Destination $sysvolRoot -Force

$gpo = Get-GPO -Name $gpoName -ErrorAction SilentlyContinue
if (-not $gpo) {
    $gpo = New-GPO -Name $gpoName -Comment 'Applies SkyGrid user, server, or administrator wallpaper based on logon context.'
}

$runCommand = "powershell.exe -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -WindowStyle Hidden -File `"\\$($domain.DNSRoot)\SYSVOL\$($domain.DNSRoot)\scripts\SkyGrid\Apply-SkyGridWallpaper.ps1`""
Set-GPRegistryValue -Name $gpoName -Key 'HKCU\Software\Microsoft\Windows\CurrentVersion\Run' -ValueName 'SkyGridWallpaper' -Type String -Value $runCommand | Out-Null
Set-GPRegistryValue -Name $gpoName -Key 'HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop' -ValueName 'NoChangingWallPaper' -Type DWord -Value 1 | Out-Null

Set-GPPermissions -Name $gpoName -TargetName 'Authenticated Users' -TargetType Group -PermissionLevel GpoApply -Replace | Out-Null
$existingLink = (Get-GPInheritance -Target $domain.DistinguishedName).GpoLinks |
    Where-Object DisplayName -eq $gpoName
if (-not $existingLink) {
    New-GPLink -Name $gpoName -Target $domain.DistinguishedName -LinkEnabled Yes | Out-Null
} elseif (-not $existingLink.Enabled) {
    Set-GPLink -Name $gpoName -Target $domain.DistinguishedName -LinkEnabled Yes | Out-Null
}

repadmin.exe /syncall /AdeP | Out-Null

$gpo = Get-GPO -Name $gpoName
$link = (Get-GPInheritance -Target $domain.DistinguishedName).GpoLinks |
    Where-Object DisplayName -eq $gpoName

[pscustomobject]@{
    GpoName = $gpo.DisplayName
    GpoId = $gpo.Id
    GpoStatus = $gpo.GpoStatus
    LinkTarget = $domain.DistinguishedName
    LinkEnabled = $link.Enabled
    SysvolPath = $sysvolRoot
    WallpaperFiles = @(Get-ChildItem -LiteralPath $brandingRoot -File | Select-Object -ExpandProperty Name)
    RunCommand = $runCommand
} | ConvertTo-Json -Depth 4
