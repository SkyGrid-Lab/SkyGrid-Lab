$ErrorActionPreference='Stop'
$saved=Import-Clixml "$env:LOCALAPPDATA\Codex\credentials\skygridlab-cloudflare-token.clixml"
if($saved -is [pscredential]){$token=$saved.GetNetworkCredential().Password}else{$token=[Net.NetworkCredential]::new('', $saved).Password}
$headers=@{Authorization="Bearer $token"}
$base='https://api.cloudflare.com/client/v4'
$zone=(Invoke-RestMethod -Uri "$base/zones?name=skygridlab.com" -Headers $headers).result
if(@($zone).Count -ne 1){throw 'Expected exactly one zone'}
$records=@(@{name='em1019812.skygridlab.com';content='return.smtp2go.net'},@{name='s1019812._domainkey.skygridlab.com';content='dkim.smtp2go.net'},@{name='link.skygridlab.com';content='track.smtp2go.net'})
foreach($record in $records){
 $uri="$base/zones/$($zone.id)/dns_records"
 $existing=@((Invoke-RestMethod -Uri ($uri+'?name='+$record.name) -Headers $headers).result)
 if($existing.Count){
  if($existing.Count -ne 1 -or $existing[0].type -ne 'CNAME' -or $existing[0].content.TrimEnd('.') -ne $record.content){throw "Conflicting record: $($record.name)"}
  if($existing[0].proxied){Invoke-RestMethod -Method Patch -Uri "$uri/$($existing[0].id)" -Headers $headers -ContentType 'application/json' -Body '{"proxied":false}' | Out-Null}
  Write-Output "Verified existing DNS-only CNAME $($record.name)"
 }else{
  $body=@{type='CNAME';name=$record.name;content=$record.content;ttl=300;proxied=$false}|ConvertTo-Json
  $r=Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -ContentType 'application/json' -Body $body
  if(-not $r.success){throw 'DNS write failed'}
  Write-Output "Created DNS-only CNAME $($record.name)"
 }
}
$token=$null
