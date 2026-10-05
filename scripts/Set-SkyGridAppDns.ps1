$ErrorActionPreference='Stop'
$saved=Import-Clixml "$env:LOCALAPPDATA\Codex\credentials\skygridlab-cloudflare-token.clixml"
$token=if($saved -is [pscredential]){$saved.GetNetworkCredential().Password}else{[Net.NetworkCredential]::new('',$saved).Password}
$headers=@{Authorization="Bearer $token"};$base='https://api.cloudflare.com/client/v4'
$zone=(Invoke-RestMethod "$base/zones?name=skygridlab.com" -Headers $headers).result
foreach($name in 'drive.skygridlab.com','git.skygridlab.com'){
 $uri="$base/zones/$($zone.id)/dns_records"
 $existing=@((Invoke-RestMethod "$uri`?name=$name" -Headers $headers).result)
 if($existing.Count){if($existing.Count -ne 1 -or $existing[0].type -ne 'A' -or $existing[0].content -ne '129.213.59.247' -or $existing[0].proxied){throw "Conflicting record for $name"}}
 else{Invoke-RestMethod $uri -Method Post -Headers $headers -ContentType application/json -Body (@{type='A';name=$name;content='129.213.59.247';ttl=300;proxied=$false}|ConvertTo-Json)|Out-Null}
 Write-Output "$name points to the existing HTTPS edge"
}
