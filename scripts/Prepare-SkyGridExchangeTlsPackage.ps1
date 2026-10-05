$ErrorActionPreference = 'Stop'
Import-Module Posh-ACME -Force
$pa = Get-PACertificate 'mail.skygridlab.com'
$sourcePassword = (Import-Clixml (Join-Path $env:LOCALAPPDATA 'Codex\credentials\skygridlab-exchange-cert-pfx.clixml')).GetNetworkCredential().Password
$flags = [Security.Cryptography.X509Certificates.X509KeyStorageFlags]::Exportable
$cert = [Security.Cryptography.X509Certificates.X509Certificate2]::new($pa.PfxFullChain, $sourcePassword, $flags)
$destination = Join-Path $PSScriptRoot '..\work\SkyGrid-ExchangeTLS-deploy.pfx'
[IO.File]::WriteAllBytes($destination, $cert.Export([Security.Cryptography.X509Certificates.X509ContentType]::Pfx, 'SkyGrid-Deploy-Only-2026!'))
$cert.Dispose()
$sourcePassword = $null
Write-Output $destination
