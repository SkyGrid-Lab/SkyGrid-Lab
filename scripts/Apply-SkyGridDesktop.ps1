$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Path (Join-Path $env:LOCALAPPDATA 'SkyGrid') -Force | Out-Null
Start-Transcript -Path (Join-Path $env:LOCALAPPDATA 'SkyGrid\DesktopDeployment.log') -Force
& (Join-Path $PSScriptRoot 'Apply-SkyGridWallpaper.ps1')
$root = Join-Path $env:LOCALAPPDATA 'SkyGrid\Rainmeter'
Get-Process Rainmeter -ErrorAction SilentlyContinue | Where-Object SessionId -eq ([Diagnostics.Process]::GetCurrentProcess().SessionId) | Stop-Process -Force
Start-Sleep -Milliseconds 500
New-Item -ItemType Directory -Path $root -Force | Out-Null
$source = Join-Path $PSScriptRoot 'Rainmeter'
Copy-Item "$source\*" $root -Recurse -Force
Add-Type -AssemblyName System.Windows.Forms
$screen = [Windows.Forms.Screen]::PrimaryScreen.Bounds
$skinScale=[math]::Min(1.0, ($screen.Height-100)/420.0)
$skinScale=[math]::Max(0.25,$skinScale)
$x=[int]($screen.Width-24-12-200*$skinScale)
$y=56
foreach($file in Get-ChildItem (Join-Path $root 'Skins\JTCW') -Recurse -File | Where-Object Extension -in '.ini','.inc') {
    $text=Get-Content $file.FullName -Raw
    $text=[regex]::Replace($text,'(?m)^(X|Y|W|H|FontSize\w*|WidgetWidth)=(\d+(?:\.\d+)?)([rR]?)\s*$', {
        param($match)
        $match.Groups[1].Value+'='+[math]::Round([double]$match.Groups[2].Value*$skinScale,2)+$match.Groups[3].Value
    })
    Set-Content $file.FullName $text -Encoding UTF8
}
$config = @"
[Rainmeter]
SkinPath=$root\Skins\
DisableDragging=1
Logging=0
"@
$sections = @(@('GeneralInfo',0),@('System',102),@('Network',249))
foreach($section in $sections) {
    $name=$section[0]; $pos=$y+[int]([int]$section[1]*$skinScale)
    $config += "`r`n[JTCW\$name]`r`nActive=1`r`nWindowX=$x`r`nWindowY=$pos`r`nClickThrough=1`r`nDraggable=0`r`nKeepOnScreen=1`r`nAlwaysOnTop=0`r`n"
}
$ini=Join-Path $root 'Rainmeter.ini'
$config | Set-Content $ini -Encoding Unicode
Get-Process Rainmeter -ErrorAction SilentlyContinue | Where-Object SessionId -eq ([Diagnostics.Process]::GetCurrentProcess().SessionId) | Stop-Process
Start-Process (Join-Path $root 'Rainmeter.exe') -WorkingDirectory $root
[pscustomobject]@{Width=$screen.Width;Height=$screen.Height;WidgetX=$x;WidgetY=$y;Scale=$skinScale} | ConvertTo-Json | Set-Content (Join-Path $env:LOCALAPPDATA 'SkyGrid\WidgetPlacement.json')
Stop-Transcript
