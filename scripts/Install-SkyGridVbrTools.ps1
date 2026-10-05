$ErrorActionPreference='Stop'
$toolsUri='https://packages.vmware.com/tools/releases/latest/windows/x64/VMware-tools-13.1.5-25544008-x64.exe'
$installer='C:\ProgramData\SkyGrid-VMwareTools.exe'
Invoke-WebRequest -UseBasicParsing -Uri $toolsUri -OutFile $installer
$signature=Get-AuthenticodeSignature $installer
if($signature.Status -ne 'Valid' -or $signature.SignerCertificate.Subject -notmatch 'VMware|Broadcom'){throw 'VMware Tools signature validation failed'}
$process=Start-Process -FilePath $installer -ArgumentList '/s','/v"/qn REBOOT=ReallySuppress"' -Wait -PassThru
if($process.ExitCode -notin 0,3010){throw "VMware Tools installer returned $($process.ExitCode)"}
Set-Content C:\ProgramData\SkyGrid-Vbr01-ToolsReady.txt (Get-Date).ToString('o')
