$ErrorActionPreference='Stop'
$c=& C:\ProgramData\SkyGrid\CredentialVault\Get-SkyGridCredential.ps1 -Name DOMAINADMIN
$base='https://starlink.skygridlab.com/monitoring'
$s=Invoke-RestMethod -Method Post -Uri "$base/login" -ContentType 'application/json' -Body (@{username=$c.UserName;password=$c.GetNetworkCredential().Password}|ConvertTo-Json -Compress)
$h=@{Authorization='Bearer '+$s.token}
try{$a=Invoke-RestMethod -Uri "$base/admin?network=1" -Headers $h;if($a.hosts -or $a.schemaVersion){throw 'Atlas payload still exposed'};if(-not $a.servers){throw 'Existing monitoring unavailable'};Write-Output 'PASS atlas branch removed; existing authenticated monitoring works'}finally{$null=Invoke-RestMethod -Method Post -Uri "$base/logout" -Headers $h}
$r=Invoke-WebRequest 'https://starlink.skygridlab.com/network-map/'
if($r.Content -match 'Network atlas|map.js'){throw 'Atlas shell still served'}
Write-Output 'PASS atlas no longer served'
Get-ScheduledTask -TaskName 'SkyGrid Network Map Refresh' | Select-Object TaskName,State
Invoke-RestMethod "$base/status" | ConvertTo-Json -Depth 5 -Compress
