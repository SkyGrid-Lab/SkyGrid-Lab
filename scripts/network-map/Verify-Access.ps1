$ErrorActionPreference='Stop'
$base='https://starlink.skygridlab.com/monitoring'
function Check-Denied($uri,$headers=@{}) {try{$null=Invoke-RestMethod -Uri $uri -Headers $headers;throw 'Unexpected anonymous access'}catch{if([int]$_.Exception.Response.StatusCode -ne 401){throw};Write-Output 'PASS unauthorized request denied401'}}
Check-Denied "$base/admin?network=1"
Check-Denied "$base/admin?network=1" @{Authorization='Bearer invalid-network-map-test'}
$cred=& C:\ProgramData\SkyGrid\CredentialVault\Get-SkyGridCredential.ps1 -Name DOMAINADMIN
$body=@{username=$cred.UserName;password=$cred.GetNetworkCredential().Password}|ConvertTo-Json -Compress
$session=Invoke-RestMethod -Method Post -Uri "$base/login" -ContentType 'application/json' -Body $body
$body=$null;$cred=$null
$headers=@{Authorization='Bearer '+$session.token}
try{
 $map=Invoke-RestMethod -Uri "$base/admin?network=1" -Headers $headers
 if($map.hosts.Count -ne 11 -or $map.edge.id -ne 'EDGE01' -or $map.hypervisor.id -ne 'ESXI01'){throw 'Incomplete map inventory'}
 Write-Output ('PASS authenticated map: '+$map.hosts.Count+' VMs + EDGE; snapshot '+$map.completedUtc)
 try{$null=Invoke-RestMethod -Method Post -Uri "$base/admin?network=1" -Headers $headers;throw 'Unexpected write method accepted'}catch{if([int]$_.Exception.Response.StatusCode -ne 405){throw};Write-Output 'PASS POST denied405'}
}finally{$null=Invoke-RestMethod -Method Post -Uri "$base/logout" -Headers $headers}
Check-Denied "$base/admin?network=1" $headers
$headers.Clear();$session=$null
$shell=Invoke-WebRequest -Uri 'https://starlink.skygridlab.com/network-map/'
if($shell.StatusCode -ne 200 -or $shell.Content -match 'MAP_PREVIEW|192\.168\.|network-map\.json'){throw 'Public shell check failed'}
Write-Output 'PASS public shell200 contains no inventory'
