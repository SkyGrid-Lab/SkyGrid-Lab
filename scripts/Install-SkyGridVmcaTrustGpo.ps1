$ErrorActionPreference='Stop'
Import-Module ActiveDirectory
Import-Module GroupPolicy
$file='C:\Windows\Temp\skygrid-vmca-root.cer'
if((Get-FileHash $file -Algorithm SHA256).Hash -ne '240B16A4810138DF13623A634F715D1FB4D598D1EF90F48D1C763CC07EE5116F'){throw 'Unverified VMCA certificate'}
$cert=[Security.Cryptography.X509Certificates.X509Certificate2]::new($file)
if($cert.Subject -ne $cert.Issuer -or $cert.NotAfter -lt (Get-Date)){throw 'Invalid root certificate'}
$constraints=$cert.Extensions|Where-Object {$_.Oid.Value -eq '2.5.29.19'}
if(-not $constraints -or -not ([Security.Cryptography.X509Certificates.X509BasicConstraintsExtension]$constraints).CertificateAuthority){throw 'Certificate is not a CA'}
$name='SkyGrid - VMware Root Certificate Trust'
$gpo=Get-GPO -Name $name -ErrorAction SilentlyContinue
if(!$gpo){$gpo=New-GPO -Name $name -Comment 'Trust verified SkyGrid VMCA root for internal vCenter and ESXi HTTPS; no private key.'}
$key='HKLM\Software\Policies\Microsoft\SystemCertificates\Root\Certificates\'+$cert.Thumbprint
$blob=$cert.Export([Security.Cryptography.X509Certificates.X509ContentType]::SerializedCert)
Set-GPRegistryValue -Name $name -Key $key -ValueName Blob -Type Binary -Value $blob | Out-Null
Set-GPPermissions -Name $name -TargetName 'Authenticated Users' -TargetType Group -PermissionLevel GpoApply -Replace | Out-Null
$domain=Get-ADDomain
if(-not ((Get-GPInheritance -Target $domain.DistinguishedName).GpoLinks|Where-Object DisplayName -eq $name)){New-GPLink -Name $name -Target $domain.DistinguishedName -LinkEnabled Yes|Out-Null}
repadmin /syncall /AdeP|Out-Null
$value=Get-GPRegistryValue -Name $name -Key $key -ValueName Blob
if($value.Value.Length -ne $blob.Length){throw 'Policy verification failed'}
[pscustomobject]@{Gpo=$name;Thumbprint=$cert.Thumbprint;Subject=$cert.Subject;Expires=$cert.NotAfter;PolicyBytes=$blob.Length;Client='V28CM02 requires computer policy refresh'}|ConvertTo-Json

