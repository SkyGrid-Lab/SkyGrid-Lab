$ErrorActionPreference='Stop'
$saved=Import-Clixml "$env:LOCALAPPDATA\Codex\credentials\skygridlab-cloudflare-token.clixml"
if($saved -is [pscredential]){$token=$saved.GetNetworkCredential().Password}else{$token=[Net.NetworkCredential]::new('', $saved).Password}
$headers=@{Authorization="Bearer $token"};$base='https://api.cloudflare.com/client/v4'
$zone=(Invoke-RestMethod "$base/zones?name=skygridlab.com" -Headers $headers).result
$uri="$base/zones/$($zone.id)/dns_records"
$all=@((Invoke-RestMethod ($uri+'?per_page=100') -Headers $headers).result)
$mx=@($all|Where-Object {$_.type -eq 'MX' -and $_.name -eq 'skygridlab.com'})
if($mx | Where-Object {$_.meta.read_only}){throw 'Email Routing records still locked; no DNS change made.'}
if($mx | Where-Object {$_.content -notlike '*.mx.cloudflare.net' -and $_.content -ne 'edge01.skygridlab.com'}){throw 'Unexpected MX; no DNS change made.'}
if(-not($all|Where-Object {$_.name -eq 'edge01.skygridlab.com' -and $_.type -eq 'A' -and $_.content -eq '129.213.59.247' -and -not $_.proxied})){throw 'Public MX host record invalid'}
if(-not($mx|Where-Object content -eq 'edge01.skygridlab.com')){
 $body=@{type='MX';name='skygridlab.com';content='edge01.skygridlab.com';priority=10;ttl=300}|ConvertTo-Json
 $r=Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -ContentType application/json -Body $body
 if(-not $r.success){throw 'MX creation failed'}
}
foreach($record in $mx|Where-Object content -like '*.mx.cloudflare.net'){
 $r=Invoke-RestMethod -Method Delete -Uri "$uri/$($record.id)" -Headers $headers
 if(-not $r.success){throw 'Old MX removal failed'}
}
$spf=@($all|Where-Object {$_.type -eq 'TXT' -and $_.name -eq 'skygridlab.com' -and $_.content.Trim('"') -like 'v=spf1*'})
if($spf.Count -eq 1 -and $spf[0].content.Trim('"') -eq 'v=spf1 include:_spf.mx.cloudflare.net ~all'){
 $body=@{type='TXT';name='skygridlab.com';content='v=spf1 include:_spf.mx.cloudflare.net include:spf.smtp2go.com ~all';ttl=300}|ConvertTo-Json
 Invoke-RestMethod -Method Patch -Uri "$uri/$($spf[0].id)" -Headers $headers -ContentType application/json -Body $body | Out-Null
}
if(-not($all|Where-Object {$_.type -eq 'TXT' -and $_.name -eq '_dmarc.skygridlab.com'})){
 $body=@{type='TXT';name='_dmarc.skygridlab.com';content='v=DMARC1; p=none; adkim=r; aspf=r';ttl=300}|ConvertTo-Json
 Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -ContentType application/json -Body $body | Out-Null
}
Write-Output 'Inbound MX switched to edge01.skygridlab.com priority10. SMTP2GO CNAMEs retained; transitional SPF and non-enforcing DMARC set.'
