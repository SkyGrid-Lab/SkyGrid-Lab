[CmdletBinding()]
param(
    [string]$ExecutablePath,
    [string]$Arguments = ''
)

$ErrorActionPreference = 'Stop'
$taskName = 'SkyGrid Desktop Commander Remote'
$installRoot = 'C:\ProgramData\SkyGrid\DesktopCommander'
$launcherPath = Join-Path $installRoot 'Start-DesktopCommanderRemote.ps1'
$logPath = Join-Path $installRoot 'startup.log'

function Resolve-DesktopCommanderLaunch {
    if ($ExecutablePath) {
        if (-not (Test-Path -LiteralPath $ExecutablePath)) {
            throw "Desktop Commander executable was not found: $ExecutablePath"
        }
        return [pscustomobject]@{ Path = (Resolve-Path -LiteralPath $ExecutablePath).Path; Arguments = $Arguments }
    }

    $shortcutRoots = @(
        [Environment]::GetFolderPath('StartMenu'),
        [Environment]::GetFolderPath('CommonStartMenu'),
        [Environment]::GetFolderPath('Desktop'),
        [Environment]::GetFolderPath('CommonDesktopDirectory')
    ) | Where-Object { $_ -and (Test-Path -LiteralPath $_) }

    $shell = New-Object -ComObject WScript.Shell
    foreach ($shortcut in Get-ChildItem -LiteralPath $shortcutRoots -Filter '*.lnk' -Recurse -ErrorAction SilentlyContinue |
        Where-Object Name -match 'Desktop Commander') {
        $resolved = $shell.CreateShortcut($shortcut.FullName)
        if ($resolved.TargetPath -and (Test-Path -LiteralPath $resolved.TargetPath)) {
            return [pscustomobject]@{ Path = $resolved.TargetPath; Arguments = $resolved.Arguments }
        }
    }

    $searchRoots = @($env:LOCALAPPDATA, $env:ProgramFiles, ${env:ProgramFiles(x86)}) |
        Where-Object { $_ -and (Test-Path -LiteralPath $_) }
    $candidate = Get-ChildItem -LiteralPath $searchRoots -Filter '*.exe' -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -match 'desktop.*commander|commander.*desktop' } |
        Select-Object -First 1
    if ($candidate) {
        return [pscustomobject]@{ Path = $candidate.FullName; Arguments = '' }
    }

    throw 'Desktop Commander Remote was not found automatically. Run this script again with -ExecutablePath.'
}

$launch = Resolve-DesktopCommanderLaunch
New-Item -ItemType Directory -Path $installRoot -Force | Out-Null

$launcher = @'
$ErrorActionPreference = 'Stop'
$exe = '__EXECUTABLE__'
$arguments = '__ARGUMENTS__'
$log = '__LOG__'
try {
    $existing = Get-CimInstance Win32_Process -ErrorAction SilentlyContinue |
        Where-Object { $_.CommandLine -match 'desktop.?commander.+remote' } |
        Select-Object -First 1
    if (-not $existing) {
        if ($arguments) { Start-Process -FilePath $exe -ArgumentList $arguments -WindowStyle Hidden }
        else { Start-Process -FilePath $exe -WindowStyle Hidden }
        "$(Get-Date -Format o) Started $exe" | Add-Content -LiteralPath $log
    }
    else {
        "$(Get-Date -Format o) Already running as PID $($existing.ProcessId)" | Add-Content -LiteralPath $log
    }
}
catch {
    "$(Get-Date -Format o) FAILED: $($_.Exception.Message)" | Add-Content -LiteralPath $log
    throw
}
'@
$launcher = $launcher.Replace('__EXECUTABLE__', $launch.Path.Replace("'", "''"))
$launcher = $launcher.Replace('__ARGUMENTS__', ([string]$launch.Arguments).Replace("'", "''"))
$launcher = $launcher.Replace('__LOG__', $logPath.Replace("'", "''"))
Set-Content -LiteralPath $launcherPath -Value $launcher -Encoding UTF8

$action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument (
    '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "{0}"' -f $launcherPath
)
$trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -RestartCount 3 -RestartInterval (New-TimeSpan -Minutes 1)
$principal = New-ScheduledTaskPrincipal -UserId ([System.Security.Principal.WindowsIdentity]::GetCurrent().Name) -LogonType Interactive -RunLevel Limited
$installMode = 'Scheduled task'
try {
    Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings -Principal $principal -Force | Out-Null
    Start-ScheduledTask -TaskName $taskName
}
catch {
    $startupDirectory = [Environment]::GetFolderPath('Startup')
    $startupCommand = Join-Path $startupDirectory 'SkyGrid Desktop Commander Remote.cmd'
    '@echo off' + [Environment]::NewLine +
        'start "" powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "' + $launcherPath + '"' |
        Set-Content -LiteralPath $startupCommand -Encoding Ascii
    $installMode = 'Startup folder'
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File $launcherPath
}
Start-Sleep -Seconds 3

[pscustomobject]@{
    TaskName   = $taskName
    InstallMode = $installMode
    State      = if ($installMode -eq 'Scheduled task') { (Get-ScheduledTask -TaskName $taskName).State } else { 'Installed' }
    Executable = $launch.Path
    Launcher   = $launcherPath
    Log        = $logPath
}
