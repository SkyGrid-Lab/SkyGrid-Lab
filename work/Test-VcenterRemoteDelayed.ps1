$ErrorActionPreference='Stop'
$credential=Import-Clixml C:\ProgramData\SkyGrid\Credentials\skygridlab-hunter-da.clixml
$base='https://starlink.skygridlab.com'
$login=Invoke-RestMethod "$base/monitoring/login" -Method Post -ContentType application/json -Body (@{username=$credential.UserName;password=$credential.GetNetworkCredential().Password}|ConvertTo-Json)
try{
 $remote=Invoke-WebRequest "$base/remote/session" -Method Post -Headers @{Authorization="Bearer $($login.token)";Origin='https://skygridlab.com'} -ContentType application/json -Body '{"target":"vcenter"}' -SessionVariable browser
 $url=($remote.Content|ConvertFrom-Json).url
 $page=Invoke-WebRequest $url -WebSession $browser
 Start-Sleep -Seconds 35
 $data=[Uri]::UnescapeDataString(([Uri]$url).Query.Substring(6))
 $auth=Invoke-RestMethod "$base/remote/api/tokens" -Method Post -Body @{data=$data} -WebSession $browser
 $connections=Invoke-RestMethod "$base/remote/api/session/data/json/connections?token=$([Uri]::EscapeDataString($auth.authToken))" -WebSession $browser
 if(@($connections.PSObject.Properties.Name) -notcontains 'vCenter management desktop'){throw 'Wrong management connection'}; Write-Output "Authorized page: $($page.StatusCode); fixed connections: $(@($connections.PSObject.Properties).Count); credential provider: $($auth.dataSource)"
 Invoke-RestMethod "$base/monitoring/logout" -Method Post -Headers @{Authorization="Bearer $($login.token)"} | Out-Null
 try{Invoke-WebRequest "$base/remote/" -WebSession $browser | Out-Null;throw 'Logout failed to revoke remote access'}catch{if($_.Exception.Response.StatusCode.value__ -ne 401){throw};Write-Output 'Portal logout revokes remote HTTP access: 401'}
}finally{$login=$null;$credential=$null;$auth=$null}


