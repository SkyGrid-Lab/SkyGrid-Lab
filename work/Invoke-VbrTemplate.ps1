param([Parameter(Mandatory)][string]$TemplatePath,[Parameter(Mandatory)][string]$CredentialPath)
$ErrorActionPreference='Stop'
$secret=Import-Clixml $CredentialPath
$vc=Import-Clixml C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml
$guest=Import-Clixml C:\ProgramData\SkyGrid\Credentials\skygridlab-vbr01-local.clixml
$script=(Get-Content $TemplatePath -Raw).Replace('SECRETUSER',$secret.UserName.Replace("'","''")).Replace('SECRETPASSWORD',$secret.GetNetworkCredential().Password.Replace("'","''"))
$encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($script))
$env:GOVC_URL='https://192.168.1.135';$env:GOVC_USERNAME=$vc.UserName;$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password;$env:GOVC_GUEST_LOGIN=$guest.UserName+':'+$guest.GetNetworkCredential().Password;$env:GOVC_TLS_CA_CERTS=(Resolve-Path work/vcenter-leaf.pem).Path;$env:GOVC_PERSIST_SESSION='false'
try {& tools/govc/govc.exe guest.run -vm SKYGRID-VBR01 C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -EncodedCommand $encoded;if($LASTEXITCODE){throw 'VBR template failed'}}finally{Remove-Item Env:\GOVC_PASSWORD,Env:\GOVC_GUEST_LOGIN -ErrorAction SilentlyContinue}
