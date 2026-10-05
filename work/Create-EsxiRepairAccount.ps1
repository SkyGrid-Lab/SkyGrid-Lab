$ErrorActionPreference='Stop'
$vc=Import-Clixml C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml
$env:GOVC_URL='https://192.168.1.135'; $env:GOVC_USERNAME=$vc.UserName; $env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password; $env:GOVC_TLS_CA_CERTS=(Resolve-Path work/vcenter-leaf.pem).Path; $env:GOVC_PERSIST_SESSION='false'
try {
 $user='skygrid-repair'
 $password='Sg!'+[guid]::NewGuid().ToString('N')+'8aZ'
 $cred=[pscredential]::new($user,(ConvertTo-SecureString $password -AsPlainText -Force))
 $cred | Export-Clixml C:\ProgramData\SkyGrid\Credentials\esxi02-temporary-repair.clixml
 & tools/govc/govc.exe host.esxcli '-host.ip=192.168.1.133' system account add -id $user -password $password -password-confirmation $password -description 'Temporary SkyGrid management-state repair'
 if($LASTEXITCODE){throw 'Account creation failed'}
 & tools/govc/govc.exe host.esxcli '-host.ip=192.168.1.133' system permission set -id $user -role Admin
 if($LASTEXITCODE){throw 'Permission setup failed'}
 Write-Output 'Temporary repair account ready; encrypted recovery credential saved.'
} finally {Remove-Item Env:\GOVC_PASSWORD}
