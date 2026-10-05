$ErrorActionPreference = 'Stop'

$sourceRoot = Join-Path $PSScriptRoot 'Branding'
$localRoot = Join-Path $env:LOCALAPPDATA 'SkyGrid\Branding'
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$groupSids = @($identity.Groups | ForEach-Object Value)

$isPrivileged = $identity.Name -match '\.da$' -or $groupSids -contains 'S-1-5-32-544' -or
    ($groupSids | Where-Object { $_ -match '-(512|518|519)$' }).Count -gt 0

$productType = (Get-CimInstance Win32_OperatingSystem -Property ProductType).ProductType
$wallpaperName = if ($isPrivileged) {
    'SkyGrid-Admin-1920x1080.png'
} elseif ($productType -ne 1) {
    'SkyGrid-Server-1920x1080.png'
} else {
    'SkyGrid-User-1920x1080.png'
}

New-Item -ItemType Directory -Path $localRoot -Force | Out-Null
$sourcePath = Join-Path $sourceRoot $wallpaperName
$localPath = Join-Path $localRoot $wallpaperName
Add-Type -AssemblyName System.Windows.Forms
$display=[Windows.Forms.Screen]::PrimaryScreen.Bounds
$role=if($isPrivileged){'Admin'}elseif($productType -ne 1){'Server'}else{'User'}
$localPath=Join-Path $localRoot ("SkyGrid-$role-$($display.Width)x$($display.Height).png")
. (Join-Path $PSScriptRoot 'Render-SkyGridBackground.ps1')
New-SkyGridBackground -Master (Join-Path $sourceRoot 'SkyGrid-CleanMaster.png') -Destination $localPath -Width $display.Width -Height $display.Height -Role $role

$desktopKey = 'HKCU:\Control Panel\Desktop'
Set-ItemProperty -Path $desktopKey -Name Wallpaper -Value $localPath -Type String
Set-ItemProperty -Path $desktopKey -Name WallpaperStyle -Value '10' -Type String
Set-ItemProperty -Path $desktopKey -Name TileWallpaper -Value '0' -Type String

if (-not ('SkyGrid.NativeMethods' -as [type])) {
    Add-Type @'
using System;
using System.Runtime.InteropServices;
namespace SkyGrid {
    public static class NativeMethods {
        [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
        public static extern bool SystemParametersInfo(int action, int parameter, string value, int flags);
    }
}
'@
}

[void][SkyGrid.NativeMethods]::SystemParametersInfo(20, 0, $localPath, 3)

$logRoot = Join-Path $env:LOCALAPPDATA 'SkyGrid'
New-Item -ItemType Directory -Path $logRoot -Force | Out-Null
"$(Get-Date -Format o) | $wallpaperName | $localPath" |
    Set-Content -LiteralPath (Join-Path $logRoot 'Wallpaper.log') -Encoding UTF8
