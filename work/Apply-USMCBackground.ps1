$wallpaper = 'C:\ProgramData\USMC\Branding\DoD_SHB_1920x1200.jpg'

if (-not (Test-Path -LiteralPath $wallpaper)) {
    exit 1
}

$desktopKey = 'HKCU:\Control Panel\Desktop'
$preferenceMask = [byte[]](Get-ItemProperty -Path $desktopKey -Name UserPreferencesMask).UserPreferencesMask
$preferenceMask[1] = $preferenceMask[1] -bor 0x20
Set-ItemProperty -Path $desktopKey -Name UserPreferencesMask -Value $preferenceMask
Set-ItemProperty -Path $desktopKey -Name Wallpaper -Value $wallpaper
Set-ItemProperty -Path $desktopKey -Name WallpaperStyle -Value '6'
Set-ItemProperty -Path $desktopKey -Name TileWallpaper -Value '0'

if (-not ('USMC.NativeWallpaper' -as [type])) {
    Add-Type @'
using System.Runtime.InteropServices;
namespace USMC {
    public static class NativeWallpaper {
        [DllImport("user32.dll", SetLastError = true, CharSet = CharSet.Unicode)]
        public static extern bool SystemParametersInfo(
            int action,
            int parameter,
            string value,
            int flags
        );
    }
}
'@
}

[USMC.NativeWallpaper]::SystemParametersInfo(20, 0, $wallpaper, 3) | Out-Null
