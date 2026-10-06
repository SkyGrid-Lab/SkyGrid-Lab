$ErrorActionPreference='Stop'
$saved=Import-Clixml "$env:LOCALAPPDATA\Codex\credentials\skygridlab-cloudflare-token.clixml"
$token=if($saved -is [pscredential]){$saved.GetNetworkCredential().Password}else{[Net.NetworkCredential]::new('', $saved).Password}
$headers=@{Authorization="Bearer $token"}
$api='https://api.cloudflare.com/client/v4'
$zones=@((Invoke-RestMethod "$api/zones?name=skygridlab.com" -Headers $headers).result)
if($zones.Count -ne 1){throw 'Expected one SkyGrid zone'}
$uri="$api/zones/$($zones[0].id)/dns_records"
$name='vcsa01.skygridlab.com'
$existing=@((Invoke-RestMethod ($uri+'?name='+$name) -Headers $headers).result)
if($existing.Count){
 if($existing.Count -ne 1 -or $existing[0].type -ne 'A' -or $existing[0].content -ne '129.213.59.247' -or $existing[0].proxied){throw 'Conflicting public VCSA01 record; inspect before changing'}
}else{
 Invoke-RestMethod -Method Post $uri -Headers $headers -ContentType application/json -Body (@{type='A';name=$name;content='129.213.59.247';ttl=300;proxied=$false}|ConvertTo-Json)|Out-Null
}
Write-Output 'Public VCSA01 gateway alias ready; internal appliance record unchanged'
$token=$null
