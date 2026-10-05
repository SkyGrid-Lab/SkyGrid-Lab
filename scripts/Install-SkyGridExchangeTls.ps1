$ErrorActionPreference = 'Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn -ErrorAction SilentlyContinue
$secure = ConvertTo-SecureString 'SkyGrid-Deploy-Only-2026!' -AsPlainText -Force
$imported = Import-ExchangeCertificate -FileData ([IO.File]::ReadAllBytes('C:\ProgramData\SkyGrid-ExchangeTLS.pfx')) -Password $secure -PrivateKeyExportable $true
Enable-ExchangeCertificate -Thumbprint $imported.Thumbprint -Services IIS,SMTP -Force
$publicCert = Get-ExchangeCertificate -Thumbprint $imported.Thumbprint
$tlsName = "<I>$($publicCert.Issuer)<S>$($publicCert.Subject)"
Set-ReceiveConnector -Identity "$env:COMPUTERNAME\Default Frontend $env:COMPUTERNAME" -TlsCertificateName $tlsName
Get-ExchangeCertificate -Thumbprint $imported.Thumbprint |
    Select-Object Thumbprint, Subject, CertificateDomains, Services, Status, NotAfter |
    ConvertTo-Json -Depth 4 |
    Set-Content 'C:\ProgramData\SkyGrid-ExchangeTLS.json' -Encoding UTF8
