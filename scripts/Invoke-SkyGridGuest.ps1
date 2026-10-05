param([string]$VM='SKYGRID-UTIL01',[Parameter(Mandatory)][string]$ScriptPath,[string]$UploadSource,[string]$UploadDestination,[string]$GuestCredentialPath='C:\ProgramData\SkyGrid\Credentials\skygridlab-domain-bootstrap.clixml')
$ErrorActionPreference='Stop'
$vc=Import-Clixml 'C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml'
$guest=Import-Clixml $GuestCredentialPath
$govc=Join-Path $PSScriptRoot '..\tools\govc\govc.exe'
$env:GOVC_URL='https://192.168.1.135'
$env:GOVC_USERNAME=$vc.UserName
$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password
$env:GOVC_GUEST_LOGIN=$guest.UserName+':'+$guest.GetNetworkCredential().Password
$env:GOVC_INSECURE='false'
$env:GOVC_TLS_CA_CERTS=(Resolve-Path (Join-Path $PSScriptRoot '..\work\vcenter-leaf.pem')).Path
$env:GOVC_PERSIST_SESSION='false'
try {
 if($UploadSource){& $govc guest.upload -f -vm $VM $UploadSource $UploadDestination;if($LASTEXITCODE){throw 'Guest upload failed'}}
 $remote='C:\Windows\Temp\SkyGrid-ServiceAction.ps1'
 & $govc guest.upload -f -vm $VM $ScriptPath $remote
 if($LASTEXITCODE){throw 'Guest script upload failed'}
 & $govc guest.run -vm $VM 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe' -NoProfile -ExecutionPolicy Bypass -File $remote
 if($LASTEXITCODE){throw 'Guest script failed'}
}finally{Remove-Item Env:\GOVC_PASSWORD,Env:\GOVC_GUEST_LOGIN -ErrorAction SilentlyContinue}

