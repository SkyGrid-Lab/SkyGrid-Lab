param([Parameter(Mandatory)][string]$TemplatePath)
$ErrorActionPreference='Stop'
$vc=Import-Clixml C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml
$domainCredential=Import-Clixml C:\ProgramData\SkyGrid\Credentials\skygridlab-domain-bootstrap.clixml
$script=(Get-Content $TemplatePath -Raw).Replace('SECRETUSER',$domainCredential.UserName.Replace("'","''")).Replace('SECRETPASSWORD',$domainCredential.GetNetworkCredential().Password.Replace("'","''"))
$encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($script))
$env:GOVC_URL='https://192.168.1.135';$env:GOVC_USERNAME=$vc.UserName;$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password;$env:GOVC_GUEST_LOGIN=$domainCredential.UserName+':'+$domainCredential.GetNetworkCredential().Password;$env:GOVC_TLS_CA_CERTS=(Resolve-Path work/vcenter-leaf.pem).Path;$env:GOVC_PERSIST_SESSION='false'
try{& tools/govc/govc.exe guest.run -vm SKYGRID-DC02 C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -EncodedCommand $encoded;if($LASTEXITCODE){throw 'Domain operation failed'}}finally{Remove-Item Env:\GOVC_PASSWORD,Env:\GOVC_GUEST_LOGIN -ErrorAction SilentlyContinue;$script=$null;$encoded=$null;$domainCredential=$null}
