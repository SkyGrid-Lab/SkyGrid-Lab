$ErrorActionPreference='Stop'
throw 'Superseded: this historical publisher restores telemetry authentication and overwrites monitoring routes. Use outputs/service-migration/Caddyfile.current as the current configuration reference.'
$key='C:\ProgramData\SkyGrid\Keys\skygrid-edge01-automation'
$endpoint='ubuntu@129.213.59.247'
$secure=Import-Clixml "$env:LOCALAPPDATA\StarlinkTelemetry\auth-password.xml"
$password=[System.Net.NetworkCredential]::new('', $secure).Password
$hashProcess=[Diagnostics.Process]::new()
$hashProcess.StartInfo=[Diagnostics.ProcessStartInfo]::new('ssh.exe')
$hashProcess.StartInfo.Arguments='-o BatchMode=yes -i C:\ProgramData\SkyGrid\Keys\skygrid-edge01-automation ubuntu@129.213.59.247 "caddy hash-password --algorithm bcrypt"'
$hashProcess.StartInfo.UseShellExecute=$false
$hashProcess.StartInfo.CreateNoWindow=$true
$hashProcess.StartInfo.RedirectStandardInput=$true
$hashProcess.StartInfo.RedirectStandardOutput=$true
$hashProcess.StartInfo.RedirectStandardError=$true
[void]$hashProcess.Start()
$hashProcess.StandardInput.Write($password+"`n")
$hashProcess.StandardInput.Close()
$hash=$hashProcess.StandardOutput.ReadToEnd().Trim()
$hashError=$hashProcess.StandardError.ReadToEnd()
$hashProcess.WaitForExit()
$password=$null
if($hashProcess.ExitCode -or $hash -notlike '$2*'){throw 'Password hashing failed'}
$config=@'
{
 email hunter@skygridlab.com
 servers {
  protocols h1 h2
 }
}
edge01.skygridlab.com {
 encode zstd gzip
 header {
  Content-Type application/json
  Strict-Transport-Security "max-age=31536000; includeSubDomains"
  X-Content-Type-Options nosniff
  X-Frame-Options DENY
 }
 respond `{"service":"SKYGRID-EDGE01","status":"online","transport":"wireguard+quic"}` 200
}
starlink.skygridlab.com {
 encode zstd gzip
 @allowedOrigin header_regexp Origin ^https://(skygridlab\.com|skygrid-lab-portal\.hunter-adams-0112\.chatgpt\.site)$
 header @allowedOrigin Access-Control-Allow-Origin {http.request.header.Origin}
 header {
  Content-Security-Policy "frame-ancestors https://skygridlab.com https://skygrid-lab-portal.hunter-adams-0112.chatgpt.site"
  Strict-Transport-Security "max-age=31536000"
  X-Content-Type-Options nosniff
  Referrer-Policy strict-origin-when-cross-origin
 }
 @options method OPTIONS
 handle @options {
  header Access-Control-Allow-Methods "GET, POST, OPTIONS"
  header Access-Control-Allow-Headers "Authorization, Content-Type"
  respond "" 204
 }
 @api path /api/*
 handle @api {
  header Cache-Control no-store
  basicauth {
   telemetry __HASH__
  }
  reverse_proxy 10.90.0.2:8088 {
   header_up -X-Dish-Address
  }
 }
 handle {
  root * /srv/skygrid/telemetry
  try_files {path} /index.html
  file_server
 }
}
'@
$config=$config.Replace('__HASH__',$hash)
$config | ssh -o BatchMode=yes -i $key $endpoint 'cat > /tmp/skygrid-caddy-next'
if($LASTEXITCODE){throw 'Config transfer failed'}
ssh -o BatchMode=yes -i $key $endpoint 'sudo caddy validate --config /tmp/skygrid-caddy-next --adapter caddyfile && sudo cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.before-service-migration && sudo install -m 644 /tmp/skygrid-caddy-next /etc/caddy/Caddyfile && sudo systemctl reload caddy && rm /tmp/skygrid-caddy-next'
if($LASTEXITCODE){throw 'Caddy validation or reload failed'}
$cloudflare=Import-Clixml "$env:LOCALAPPDATA\Codex\credentials\skygridlab-cloudflare-token.clixml"
$token=if($cloudflare -is [pscredential]){$cloudflare.GetNetworkCredential().Password}else{[System.Net.NetworkCredential]::new('', $cloudflare).Password}
$headers=@{Authorization='Bearer '+$token}
$zone=(Invoke-RestMethod 'https://api.cloudflare.com/client/v4/zones?name=skygridlab.com' -Headers $headers).result | Select-Object -First 1
if(-not $zone.id){throw 'Zone not found'}
$uri='https://api.cloudflare.com/client/v4/zones/'+$zone.id+'/dns_records'
$record=(Invoke-RestMethod ($uri+'?name=starlink.skygridlab.com&type=A') -Headers $headers).result | Select-Object -First 1
$body=@{type='A';name='starlink.skygridlab.com';content='129.213.59.247';ttl=300;proxied=$false} | ConvertTo-Json
if($record){$result=Invoke-RestMethod ($uri+'/'+$record.id) -Method Put -Headers $headers -ContentType application/json -Body $body}else{$result=Invoke-RestMethod $uri -Method Post -Headers $headers -ContentType application/json -Body $body}
if(-not $result.success){throw 'DNS update failed'}
Write-Output 'Starlink HTTPS route and DNS configured.'
