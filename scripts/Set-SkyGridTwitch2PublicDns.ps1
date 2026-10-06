$ErrorActionPreference='Stop'
$saved=Import-Clixml "$env:LOCALAPPDATA\Codex\credentials\skygridlab-cloudflare-token.clixml"
$token=if($saved -is [pscredential]){$saved.GetNetworkCredential().Password}else{[Net.NetworkCredential]::new('', $saved).Password}
$h=@{Authorization="Bearer $token"};$b='https://api.cloudflare.com/client/v4'
$z=@((Invoke-RestMethod "$b/zones?name=skygridlab.com" -Headers $h).result)
if($z.Count -ne 1){throw 'Expected one SkyGrid zone'}
$uri="$b/zones/$($z[0].id)/dns_records"
foreach($n in @('twitch2')){
 $name="$n.skygridlab.com";$r=@((Invoke-RestMethod ($uri+'?name='+$name) -Headers $h).result)
 if($r.Count){if($r.Count -ne 1 -or $r[0].type -ne 'A' -or $r[0].content -ne '129.213.59.247'){throw "Conflicting $name"};if($r[0].proxied){throw "Existing $name is proxied; review before changing"}}
 else{Invoke-RestMethod -Method Post $uri -Headers $h -ContentType application/json -Body (@{type='A';name=$name;content='129.213.59.247';ttl=300;proxied=$false}|ConvertTo-Json)|Out-Null}
 Write-Output "DNS-only $name ready"
}

