$ErrorActionPreference = 'Stop'

$serviceRoot = $PSScriptRoot
$executable = Join-Path $serviceRoot 'starlink-telemetry.exe'
$credentialFile = Join-Path $serviceRoot 'auth-password.xml'
$stdoutLog = Join-Path $serviceRoot 'starlink-telemetry.out.log'
$stderrLog = Join-Path $serviceRoot 'starlink-telemetry.err.log'

$zeroTierAddress = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop |
    Where-Object { $_.InterfaceAlias -like 'ZeroTier*' -and $_.IPAddress -notlike '169.254.*' } |
    Select-Object -ExpandProperty IPAddress -First 1

if (-not $zeroTierAddress) {
    throw 'No active ZeroTier IPv4 address was found.'
}

$existingListener = Get-NetTCPConnection -LocalAddress $zeroTierAddress -LocalPort 8088 -State Listen -ErrorAction SilentlyContinue
if ($existingListener) {
    exit 0
}
if (-not (Test-Path -LiteralPath $executable)) {
    throw "Service executable is missing: $executable"
}
if (-not (Test-Path -LiteralPath $credentialFile)) {
    throw "Authentication credential is missing: $credentialFile"
}

$securePassword = Import-Clixml -LiteralPath $credentialFile
$passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)
try {
    $plainPassword = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($passwordPointer)
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
}

$env:HOST = $zeroTierAddress
$env:PORT = '8088'
$env:DISH_ADDRESS = '192.168.100.1:9200'
$env:AUTH_USERNAME = 'telemetry'
$env:AUTH_PASSWORD = $plainPassword

Start-Process -FilePath $executable -WorkingDirectory $serviceRoot -WindowStyle Hidden `
    -RedirectStandardOutput $stdoutLog -RedirectStandardError $stderrLog
