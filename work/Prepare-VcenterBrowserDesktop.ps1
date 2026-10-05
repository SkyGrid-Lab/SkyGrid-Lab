$ErrorActionPreference='Stop'
$edge='C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe'
if(-not(Test-Path $edge)){$edge='C:\Program Files\Microsoft\Edge\Application\msedge.exe'}
if(-not(Test-Path $edge)){throw 'Microsoft Edge is not installed'}
$shell=New-Object -ComObject WScript.Shell
$desktop=[Environment]::GetFolderPath('CommonDesktopDirectory')
$shortcut=$shell.CreateShortcut((Join-Path $desktop 'vCenter.lnk'))
$shortcut.TargetPath=$edge
$shortcut.Arguments='--new-window https://192.168.1.135/ui/'
$shortcut.Description='SkyGrid vCenter - private lab browser access'
$shortcut.Save()
Import-Certificate -FilePath C:\ProgramData\SkyGrid\vcenter-vmca.der -CertStoreLocation Cert:\LocalMachine\Root | Select-Object Subject,Thumbprint
$response=Invoke-WebRequest https://192.168.1.135/ui/ -UseBasicParsing
if($response.StatusCode -ne 200){throw 'vCenter UI could not be reached'}
Write-Output 'vCenter desktop shortcut created; existing pinned certificate trusted; private vCenter UI returned HTTP 200.'
