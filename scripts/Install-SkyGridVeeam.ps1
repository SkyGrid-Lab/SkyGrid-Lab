$ErrorActionPreference='Stop'
$ProgressPreference='SilentlyContinue'
if($env:COMPUTERNAME -ne 'SKYGRID-VBR01'){throw 'Wrong installation target'}
if([Security.Principal.WindowsIdentity]::GetCurrent().IsSystem){throw 'Installer must run as local Administrator, not SYSTEM'}
if(Get-Service VeeamBackupSvc -ErrorAction SilentlyContinue){throw 'Veeam already installed; inspect before rerunning'}
if((Get-Volume -DriveLetter R).FileSystemLabel -ne 'SkyGridBackups'){throw 'Repository is not ready'}
$root='C:\ProgramData\SkyGrid\VeeamSetup'
New-Item -ItemType Directory $root -Force | Out-Null
& icacls.exe $root /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'BUILTIN\Administrators:(OI)(CI)F' | Out-Null
Start-Transcript "$root\provisioning.log" -Append
$archive=Join-Path $root Veeam.tar
& curl.exe --fail --silent --show-error --connect-timeout 15 --retry 3 --output $archive 'http://192.168.1.155:8096/Veeam.tar'
if($LASTEXITCODE){throw 'Private installer transfer failed'}
if((Get-FileHash $archive -Algorithm SHA256).Hash -ne 'D5A784C3E0B9C7D3075D15556F21250A1FE9BECF2D915428C9E749FA17A896FE'){throw 'Installer archive hash mismatch'}
$media=Join-Path $root media
New-Item -ItemType Directory $media -Force | Out-Null
& tar.exe -xf $archive -C $media
if($LASTEXITCODE){throw 'Installer extraction failed'}
$exe=Join-Path $media 'setup\silent\veeam.silent.install.exe'
$sig=Get-AuthenticodeSignature $exe
if($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'Veeam'){throw 'Installer signature not valid'}
$properties=[ordered]@{
 ACCEPT_EULA='1';ACCEPT_LICENSING_POLICY='1';ACCEPT_THIRDPARTY_LICENSES='1';ACCEPT_REQUIRED_SOFTWARE='1'
 VBR_LICENSE_FILE='0';VBR_LICENSE_AUTOUPDATE='1';VBR_SQLSERVER_INSTALL='1';VBR_SQLSERVER_ENGINE='1';VBR_ENTRAID_DATABASE_INSTALL='0'
 VM_CATALOGPATH='C:\VBRCatalog';VBR_IRCACHE='C:\ProgramData\Veeam\Backup\IRCache';VBR_CHECK_UPDATES='1'
 AHV_INSTALL='0';KVM_INSTALL='0';PVE_INSTALL='0';AWS_INSTALL='0';AZURE_INSTALL='0';GCP_INSTALL='0';KASTEN_INSTALL='0';REBOOT_IF_REQUIRED='0'
}
$xml=New-Object Xml.XmlDocument
$cfg=$xml.CreateElement('unattendedInstallationConfiguration')
foreach($pair in @{bundle='Vbr';mode='install';version='1.0'}.GetEnumerator()){$cfg.SetAttribute($pair.Key,$pair.Value)}
[void]$xml.AppendChild($cfg)
$node=$xml.CreateElement('properties');[void]$cfg.AppendChild($node)
foreach($pair in $properties.GetEnumerator()){$p=$xml.CreateElement('property');$p.SetAttribute('name',$pair.Key);$p.SetAttribute('value',$pair.Value);[void]$node.AppendChild($p)}
$answer=Join-Path $root answer.xml;$xml.Save($answer)
$logs=Join-Path $root logs;New-Item -ItemType Directory $logs -Force | Out-Null
$result=Start-Process $exe -ArgumentList @('/AnswerFile', $answer, '/SkipNetworkLogonErrors', '/LogFolder', $logs) -Wait -PassThru
[pscustomobject]@{ExitCode=$result.ExitCode;Completed=(Get-Date).ToString('o');Repository='R:\Backups';Version='12.3.2.4854';BackupJobsConfigured=$false} | ConvertTo-Json | Set-Content "$root\install-result.json"
Stop-Transcript
if($result.ExitCode -notin 0,3010,3011){throw "Veeam installation failed: $($result.ExitCode); inspect setup logs"}
