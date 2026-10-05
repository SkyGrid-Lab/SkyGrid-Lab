$ErrorActionPreference='Stop'
Import-Module ActiveDirectory
$auth=Unprotect-CmsMessage -Path C:\Windows\Temp\SkyGrid-AppDirectory.cms | ConvertFrom-Json
if(-not(Get-ADUser -Filter "SamAccountName -eq 'svc.skygrid.apps'")){
 $data=Unprotect-CmsMessage -Path C:\Windows\Temp\SkyGrid-AppDirectory.cms | ConvertFrom-Json
 New-ADUser -Name 'SkyGrid app directory reader' -SamAccountName svc.skygrid.apps -UserPrincipalName svc.skygrid.apps@skygridlab.com -Path 'CN=Users,DC=ad,DC=skygridlab,DC=com' -Enabled $true -AccountPassword (ConvertTo-SecureString $data.password -AsPlainText -Force) -PasswordNeverExpires $true -CannotChangePassword $true -Description 'Read-only directory lookup for Nextcloud and Gitea. No privileged groups.'
}
$data=$null
$pem=''
foreach($computer in 'SKYGRID-DC01','SKYGRID-DC02'){
 $encoded=Invoke-Command -ComputerName $computer -ScriptBlock {
  $fqdn=$env:COMPUTERNAME.ToLower()+'.ad.skygridlab.com'
  $cert=Get-ChildItem Cert:\LocalMachine\My | Where-Object {$_.FriendlyName -eq 'SkyGrid application LDAPS' -and $_.NotAfter -gt (Get-Date).AddDays(30)} | Select-Object -First 1
  if(-not $cert){$cert=New-SelfSignedCertificate -Type SSLServerAuthentication -DnsName $fqdn -Subject "CN=$fqdn" -FriendlyName 'SkyGrid application LDAPS' -CertStoreLocation Cert:\LocalMachine\My -KeyAlgorithm RSA -KeyLength 3072 -HashAlgorithm SHA256 -Provider 'Microsoft RSA SChannel Cryptographic Provider' -KeySpec KeyExchange -NotAfter (Get-Date).AddYears(1)}
  $cerPath='C:\Windows\Temp\SkyGrid-LDAPS.cer'
  Export-Certificate -Cert $cert -FilePath $cerPath | Out-Null
  Import-Certificate -FilePath $cerPath -CertStoreLocation Cert:\LocalMachine\Root | Out-Null
  $ntds='HKLM:\SOFTWARE\Microsoft\Cryptography\Services\NTDS\SystemCertificates\My\Certificates'
  New-Item $ntds -Force | Out-Null
  Copy-Item "HKLM:\SOFTWARE\Microsoft\SystemCertificates\My\Certificates\$($cert.Thumbprint)" $ntds -Recurse -Force
  [Convert]::ToBase64String($cert.RawData,[Base64FormattingOptions]::InsertLineBreaks)
 }
 $pem+="-----BEGIN CERTIFICATE-----`n$encoded`n-----END CERTIFICATE-----`n"
}
Set-Content C:\Windows\Temp\SkyGrid-LDAPS.pem $pem -Encoding ASCII
$auth=$null
Set-Content C:\Windows\Temp\SkyGrid-AppDirectory.cms 'Consumed'
if(-not(Get-DnsServerResourceRecord -ZoneName ad.skygridlab.com -Name SKYGRID-APP01 -RRType A -ErrorAction SilentlyContinue)){Add-DnsServerResourceRecordA -ZoneName ad.skygridlab.com -Name SKYGRID-APP01 -IPv4Address 192.168.1.155}
Write-Output 'Read-only app directory identity and LDAPS certificates configured. Public trust certificates exported.'
