param([string]$VM,[string]$TemplatePath,[string]$GuestCredentialPath)
$ErrorActionPreference='Stop'
$secret=Import-Clixml C:\ProgramData\SkyGrid\Credentials\skygrid-backup-reporting.clixml
$vc=Import-Clixml C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml
$guest=Import-Clixml $GuestCredentialPath
$body=(Get-Content $TemplatePath -Raw).Replace('REPORTINGTOKEN',$secret.GetNetworkCredential().Password)
$encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($body))
$env:GOVC_URL='https://192.168.1.135';$env:GOVC_USERNAME=$vc.UserName;$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password;$env:GOVC_GUEST_LOGIN=$guest.UserName+':'+$guest.GetNetworkCredential().Password;$env:GOVC_TLS_CA_CERTS=(Resolve-Path work/vcenter-leaf.pem).Path;$env:GOVC_PERSIST_SESSION='false'
try {& tools/govc/govc.exe guest.run -vm $VM C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -EncodedCommand $encoded;if($LASTEXITCODE){throw 'Configuration failed'}}finally{Remove-Item Env:\GOVC_PASSWORD,Env:\GOVC_GUEST_LOGIN -ErrorAction SilentlyContinue}
