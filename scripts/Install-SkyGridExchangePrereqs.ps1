$ErrorActionPreference = 'Stop'
$log = 'C:\ProgramData\SkyGrid-ExchangeSoftwarePrereqs.log'
try {
    Install-WindowsFeature Server-Media-Foundation | Out-Null
    Set-Service RemoteRegistry -StartupType Automatic

    foreach ($package in @('C:\ProgramData\vcredist_2012_x64.exe', 'C:\ProgramData\vcredist_2013_x64.exe')) {
        $process = Start-Process -FilePath $package -ArgumentList '/install', '/quiet', '/norestart' -Wait -PassThru
        if ($process.ExitCode -notin 0, 1638, 3010) { throw "$package failed with exit code $($process.ExitCode)." }
    }

    $mediaRoot = Get-PSDrive -PSProvider FileSystem | Where-Object { Test-Path (Join-Path $_.Root 'Setup.exe') } | Select-Object -First 1
    if (-not $mediaRoot) { throw 'Exchange installation media was not found.' }
    $ucma = Join-Path $mediaRoot.Root 'UCMARedist\Setup.exe'
    if (Test-Path $ucma) {
        $process = Start-Process -FilePath $ucma -ArgumentList '-q' -Wait -PassThru
    }
    else {
        $ucmaMsi = Join-Path $mediaRoot.Root 'UCMARedist\Chains\UcmaRuntime.msi'
        if (-not (Test-Path $ucmaMsi)) { throw 'UCMA runtime installer was not found on the Exchange media.' }
        $process = Start-Process -FilePath 'msiexec.exe' -ArgumentList '/i', ('"' + $ucmaMsi + '"'), '/qn', '/norestart' -Wait -PassThru
    }
    if ($process.ExitCode -notin 0, 1638, 3010) { throw "UCMA runtime failed with exit code $($process.ExitCode)." }

    Set-Content $log -Value ("SUCCESS " + (Get-Date -Format o) + " Media=" + $mediaRoot.Root)
}
catch {
    Set-Content $log -Value ($_ | Out-String)
    exit 1
}
