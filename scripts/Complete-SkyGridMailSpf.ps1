$ErrorActionPreference='Stop'
if([DateTime]::UtcNow -lt [DateTime]'2026-10-03T23:13:00Z'){throw 'Conservative old-MX cache window has not elapsed'}
$saved=Import-Clixml "$env:LOCALAPPDATA\Codex\credentials\skygridlab-cloudflare-token.clixml"
$token=if($saved -is [pscredential]){$saved.GetNetworkCredential().Password}else{[Net.NetworkCredential]::new('',$saved).Password}
$headers=@{Authorization="Bearer $token"};$base='https://api.cloudflare.com/client/v4'
$zone=(Invoke-RestMethod "$base/zones?name=skygridlab.com" -Headers $headers).result
$uri="$base/zones/$($zone.id)/dns_records"
$all=(Invoke-RestMethod "$uri`?per_page=100" -Headers $headers).result
$mx=@($all|Where-Object {$_.type -eq 'MX' -and $_.name -eq 'skygridlab.com'})
if($mx.Count -ne 1 -or $mx[0].content -ne 'edge01.skygridlab.com'){throw 'MX state changed; SPF left unchanged'}
$spf=@($all|Where-Object {$_.type -eq 'TXT' -and $_.name -eq 'skygridlab.com' -and $_.content.Trim('"') -like 'v=spf1*'})
if($spf.Count -ne 1){throw 'Expected a single SPF record'}
$current=$spf[0].content.Trim('"')
if($current -eq 'v=spf1 include:spf.smtp2go.com ~all'){Write-Output 'SPF already finalized';return}
if($current -ne 'v=spf1 include:_spf.mx.cloudflare.net include:spf.smtp2go.com ~all'){throw 'SPF changed unexpectedly; left unchanged'}
Invoke-RestMethod "$uri/$($spf[0].id)" -Method Patch -Headers $headers -ContentType application/json -Body (@{type='TXT';name='skygridlab.com';content='v=spf1 include:spf.smtp2go.com ~all';ttl=300}|ConvertTo-Json)|Out-Null
Write-Output 'Obsolete Cloudflare SPF include removed; SMTP2GO authorization preserved.'
