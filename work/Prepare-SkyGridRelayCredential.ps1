$ErrorActionPreference='Stop'
$cert=New-SelfSignedCertificate -Type DocumentEncryptionCert -Subject 'CN=SkyGrid SMTP relay deployment' -CertStoreLocation Cert:\CurrentUser\My -NotAfter (Get-Date).AddDays(1)
Export-Certificate -Cert $cert -FilePath C:\Windows\Temp\SkyGrid-Relay.cer | Out-Null
Write-Output 'Relay credential encryption certificate prepared.'
