$ErrorActionPreference='Stop'
$vc=Import-Clixml 'C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml'
$guest=Import-Clixml 'C:\ProgramData\SkyGrid\Credentials\skygridlab-domain-bootstrap.clixml'
$env:GOVC_URL='https://192.168.1.135';$env:GOVC_USERNAME=$vc.UserName;$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password;$env:GOVC_GUEST_LOGIN=$guest.UserName+':'+$guest.GetNetworkCredential().Password;$env:GOVC_INSECURE='true';$env:GOVC_PERSIST_SESSION='false'
try{
 $command="Get-Content 'C:\ProgramData\SkyGrid\Monitoring\server.json' -Raw"
 $encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($command))
 $raw=& "$PSScriptRoot\..\tools\govc\govc.exe" guest.run -vm SKYGRID-UTIL01 C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -EncodedCommand $encoded
 if($LASTEXITCODE){throw 'Unable to read monitoring configuration'}
 $config=($raw -join "`n")|ConvertFrom-Json
 ssh -o BatchMode=yes -i C:\ProgramData\SkyGrid\Keys\skygrid-edge01-automation ubuntu@129.213.59.247 'sudo install -d -m 700 /opt/skygrid-operations'
 @{token=$config.token}|ConvertTo-Json -Compress|ssh -o BatchMode=yes -i C:\ProgramData\SkyGrid\Keys\skygrid-edge01-automation ubuntu@129.213.59.247 'sudo tee /opt/skygrid-operations/config.json >/dev/null; sudo chmod 600 /opt/skygrid-operations/config.json'
 if($LASTEXITCODE){throw 'Secure token transfer failed'}
 $config=$null;$raw=$null
 Write-Output 'Operations collector credential transferred directly to root-only gateway configuration.'
}finally{Remove-Item Env:\GOVC_PASSWORD,Env:\GOVC_GUEST_LOGIN -ErrorAction SilentlyContinue}
