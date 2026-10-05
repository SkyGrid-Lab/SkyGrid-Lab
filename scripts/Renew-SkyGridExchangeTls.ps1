$ErrorActionPreference = 'Stop'

# Task Scheduler can start an interactive-token task without the usual profile
# environment variables. Pin the current service user's profile so Posh-ACME
# and the DPAPI-protected credentials resolve to the same locations as setup.
$env:USERPROFILE = 'C:\Users\hunte'
$env:HOME = $env:USERPROFILE
$env:LOCALAPPDATA = Join-Path $env:USERPROFILE 'AppData\Local'
$env:POSHACME_HOME = 'C:\ProgramData\SkyGrid\Posh-ACME'

$root = Split-Path $PSScriptRoot -Parent
$stateDir = 'C:\ProgramData\SkyGrid'
$stateFile = Join-Path $stateDir 'exchange-tls-thumbprint.txt'
$deployPfx = Join-Path $env:TEMP 'SkyGrid-ExchangeTLS-deploy.pfx'
$govc = Join-Path $root 'tools\govc\govc.exe'
$guestInstaller = Join-Path $PSScriptRoot 'Install-SkyGridExchangeTls.ps1'

New-Item -ItemType Directory -Path $stateDir -Force | Out-Null
Start-Transcript -Path (Join-Path $stateDir 'exchange-tls-renewal.log') -Append | Out-Null

Import-Module Posh-ACME -Force
Set-PAServer LE_PROD
Set-PAAccount -ID '3808461416'
Submit-Renewal
$pa = Get-PACertificate 'mail.skygridlab.com'
if (-not $pa) { throw 'The SkyGrid Exchange ACME certificate was not found.' }

$lastThumbprint = if (Test-Path $stateFile) { (Get-Content $stateFile -Raw).Trim() } else { '' }
if ($lastThumbprint -eq $pa.Thumbprint) {
    Stop-Transcript | Out-Null
    return
}

$credentialDir = 'C:\ProgramData\SkyGrid\Credentials'
$vc = Import-Clixml (Join-Path $credentialDir 'skygridlab-vcenter.clixml')
$dc = Import-Clixml (Join-Path $credentialDir 'skygridlab-domain-bootstrap.clixml')
$sourcePassword = (Import-Clixml (Join-Path $credentialDir 'skygridlab-exchange-cert-pfx.clixml')).GetNetworkCredential().Password
$flags = [Security.Cryptography.X509Certificates.X509KeyStorageFlags]::Exportable
$cert = [Security.Cryptography.X509Certificates.X509Certificate2]::new($pa.PfxFullChain, $sourcePassword, $flags)
try {
    [IO.File]::WriteAllBytes($deployPfx, $cert.Export([Security.Cryptography.X509Certificates.X509ContentType]::Pfx, 'SkyGrid-Deploy-Only-2026!'))
} finally {
    $cert.Dispose()
    $sourcePassword = $null
}

$env:GOVC_URL = 'https://192.168.1.135'
$env:GOVC_USERNAME = $vc.UserName
$env:GOVC_PASSWORD = $vc.GetNetworkCredential().Password
$env:GOVC_INSECURE = '1'
$env:GOVC_DATACENTER = 'LIVE LAUGH COMM'
$env:GOVC_GUEST_LOGIN = $dc.UserName + ':' + $dc.GetNetworkCredential().Password

try {
    foreach ($name in 'SKYGRID-EX01', 'SKYGRID-EX02') {
        $vm = "/LIVE LAUGH COMM/vm/skygridlab.com/$name"
        & $govc guest.upload -vm $vm $deployPfx 'C:\ProgramData\SkyGrid-ExchangeTLS.pfx' | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "PFX upload failed on $name." }
        & $govc guest.upload -vm $vm $guestInstaller 'C:\ProgramData\Install-SkyGridExchangeTls.ps1' | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "Installer upload failed on $name." }
        & $govc guest.run -vm $vm 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe' '-NoProfile' '-ExecutionPolicy' 'Bypass' '-File' 'C:\ProgramData\Install-SkyGridExchangeTls.ps1'
        if ($LASTEXITCODE -ne 0) { throw "Certificate deployment failed on $name." }
        & $govc guest.run -vm $vm 'C:\Windows\System32\cmd.exe' '/c' 'del /q C:\ProgramData\SkyGrid-ExchangeTLS.pfx C:\ProgramData\Install-SkyGridExchangeTls.ps1'
    }
    Set-Content -LiteralPath $stateFile -Value $pa.Thumbprint -Encoding ASCII
} finally {
    if (Test-Path $deployPfx) { Remove-Item -LiteralPath $deployPfx -Force }
}

Stop-Transcript | Out-Null
