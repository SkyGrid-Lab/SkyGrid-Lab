param([Parameter(Mandatory=$true)][ValidatePattern('^[A-Fa-f0-9]{40}$')][string]$Thumbprint)
$ErrorActionPreference='Stop'
$p='C:\ProgramData\SkyGrid\PKI\ManagedTLS'
$file=$p+'\pem\management-crt.pem'
$public=New-Object Security.Cryptography.X509Certificates.X509Certificate2($file)
if($public.Thumbprint -ne $Thumbprint){throw 'Issued public certificate mismatch'}
certreq.exe -accept -q -machine $file *> ($p+'\native-accept.log')
$acceptCode=$LASTEXITCODE
if(-not(Test-Path ('Cert:\LocalMachine\My\'+$Thumbprint))){
 Import-Certificate -FilePath $file -CertStoreLocation Cert:\LocalMachine\My|Out-Null
}
$cert=Get-Item ('Cert:\LocalMachine\My\'+$Thumbprint)
if(-not $cert.HasPrivateKey){
 certutil.exe -repairstore My $Thumbprint *> ($p+'\native-key-association.log')
 if($LASTEXITCODE -ne 0){throw 'Native machine key association failed'}
 $cert=Get-Item ('Cert:\LocalMachine\My\'+$Thumbprint)
}
if(-not $cert.HasPrivateKey){throw 'Native private key is unavailable'}
$info=$cert.PrivateKey.CspKeyContainerInfo
if(-not $info.MachineKeyStore){throw 'Expected a machine-bound private key'}
$keyFile=Join-Path "$env:ProgramData\Microsoft\Crypto\RSA\MachineKeys" $info.UniqueKeyContainerName
$acl=Get-Acl $keyFile
$sid=New-Object Security.Principal.SecurityIdentifier('S-1-5-20')
$rule=New-Object Security.AccessControl.FileSystemAccessRule($sid,'Read','Allow')
$acl.AddAccessRule($rule);Set-Acl -Path $keyFile -AclObject $acl
& ($p+'\Apply-ManagementCertificate.ps1') -Thumbprint $Thumbprint
if($LASTEXITCODE -ne 0 -and $acceptCode -eq 0){$global:LASTEXITCODE=0}
