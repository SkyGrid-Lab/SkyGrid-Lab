$ErrorActionPreference='Stop'
if($env:COMPUTERNAME -ne 'SKYGRID-VBR01'){throw 'Wrong machine'}
if(Get-Process msiexec -ErrorAction SilentlyContinue){throw 'Windows installer still active'}
$patch=Get-Item 'C:\ProgramData\SkyGrid\VeeamSetup\media\updates\veeambackup&replication_12.3.2.4854_patch_20260605.exe'
$sig=Get-AuthenticodeSignature $patch.FullName
if($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'Veeam'){throw 'Patch signature invalid'}
[pscustomobject]@{Signature=[string]$sig.Status;Publisher=$sig.SignerCertificate.Subject} | ConvertTo-Json
$p=Start-Process -FilePath $patch.FullName -PassThru
[pscustomobject]@{PatchProcessId=$p.Id;Started=(Get-Date).ToString('o')} | ConvertTo-Json
