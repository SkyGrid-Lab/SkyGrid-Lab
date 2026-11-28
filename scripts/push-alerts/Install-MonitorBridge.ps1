$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\Monitoring'
$dir='C:\ProgramData\SkyGrid\Credentials\Push'
$backup='C:\ProgramData\SkyGrid\Maintenance\Push-20261128'
New-Item -ItemType Directory -Force $dir,$backup|Out-Null
icacls.exe $dir /inheritance:r /grant:r '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-544:(OI)(CI)F' 'SKYGRID\hunter.adams.da:(OI)(CI)F'|Out-Null
Add-Type -AssemblyName System.Security
$secretPath=Join-Path $dir 'bridge.dpapi'
if(-not (Test-Path $secretPath)){
 $rng=[Security.Cryptography.RandomNumberGenerator]::Create();$a=New-Object byte[] 24;$b=New-Object byte[] 32;$rng.GetBytes($a);$rng.GetBytes($b);$rng.Dispose()
 $secret=@{topic='skygrid-'+([BitConverter]::ToString($a).Replace('-','').ToLower());readToken=([BitConverter]::ToString($b).Replace('-','').ToLower())}
 $bytes=[Text.Encoding]::UTF8.GetBytes(($secret|ConvertTo-Json -Compress));[IO.File]::WriteAllBytes($secretPath,[Security.Cryptography.ProtectedData]::Protect($bytes,$null,[Security.Cryptography.DataProtectionScope]::LocalMachine));[Array]::Clear($bytes,0,$bytes.Length)
}else{$bytes=[Security.Cryptography.ProtectedData]::Unprotect([IO.File]::ReadAllBytes($secretPath),$null,[Security.Cryptography.DataProtectionScope]::LocalMachine);$secret=[Text.Encoding]::UTF8.GetString($bytes)|ConvertFrom-Json;[Array]::Clear($bytes,0,$bytes.Length)}
$path=Join-Path $root 'SkyGrid-MonitorServer.ps1'
$s=[IO.File]::ReadAllText($path)
if(-not $s.Contains('# SkyGrid push read bridge')){
 Copy-Item $path "$backup\MonitorServer.before.ps1"
 $start=$s.IndexOf("   `$rows=@('SKYGRID-DC01'")
 $end=$s.IndexOf("   Send-Json `$context 200 @{observedUtc=[DateTime]::UtcNow.ToString('o');servers=`$rows;operations=`$operations;alerts=`$alerts};continue",$start)
 if($start -lt 0 -or $end -lt 0){throw 'Alert block anchor changed'}
 $calc=$s.Substring($start,$end-$start)
 $fn=@'
# SkyGrid push read bridge: separate read-only token, no administrative capability.
Add-Type -AssemblyName System.Security
$pushBytes=[Security.Cryptography.ProtectedData]::Unprotect([IO.File]::ReadAllBytes('C:\ProgramData\SkyGrid\Credentials\Push\bridge.dpapi'),$null,[Security.Cryptography.DataProtectionScope]::LocalMachine)
$pushSecret=[Text.Encoding]::UTF8.GetString($pushBytes)|ConvertFrom-Json
[Array]::Clear($pushBytes,0,$pushBytes.Length)
function Get-SkyGridPushState {
CALCULATION
 $extraPath=Join-Path $root 'push-observations.json'
 if(Test-Path $extraPath){try{$extra=Get-Content $extraPath -Raw|ConvertFrom-Json;if([DateTime]::Parse($extra.observedUtc).ToUniversalTime() -gt [DateTime]::UtcNow.AddMinutes(-25)){$alerts+=@($extra.alerts)}else{$alerts+=@{host='SkyGrid';severity='warning';category='coverage';message='Extended host/storage observer has not reported in 25 minutes'}}}catch{$alerts+=@{host='SkyGrid';severity='warning';category='coverage';message='Extended host observer output is unreadable'}}}
 $backupPath=Join-Path $root 'push-backups.json'
 if(Test-Path $backupPath){try{$b=Get-Content $backupPath -Raw|ConvertFrom-Json;if([DateTime]::Parse($b.observedUtc).ToUniversalTime() -gt [DateTime]::UtcNow.AddMinutes(-20)){$alerts+=@($b.alerts)}else{$alerts+=@{host='UTIL01';severity='warning';category='coverage';message='Backup observer is stale'}}}catch{}}
 return @{observedUtc=[DateTime]::UtcNow.ToString('o');servers=$rows;operations=$operations;alerts=$alerts}
}
'@
 $fn=$fn.Replace('CALCULATION',$calc)
 $s=$s.Substring(0,$start)+"   `$view=Get-SkyGridPushState;Send-Json `$context 200 `$view;continue"+$s.Substring($end+"   Send-Json `$context 200 @{observedUtc=[DateTime]::UtcNow.ToString('o');servers=`$rows;operations=`$operations;alerts=`$alerts};continue".Length)
 $s=$s.Replace('while($listener.IsListening){',$fn+"`r`nwhile(`$listener.IsListening){")
 $anchor="  if(`$path -eq '/login' -and `$context.Request.HttpMethod -eq 'POST'){"
 $route=@'
  if($path -eq '/admin' -and $context.Request.QueryString['push'] -eq '1'){
   if($context.Request.Headers['X-SkyGrid-Push'] -cne $pushSecret.readToken){Send-Json $context 401 @{error='Unauthorized'};continue}
   if($context.Request.HttpMethod -ne 'GET'){Send-Json $context 405 @{error='Method not allowed'};continue}
   Send-Json $context 200 (Get-SkyGridPushState);continue
  }
'@
 if(-not $s.Contains($anchor)){throw 'Login anchor changed'}
 $s=$s.Replace($anchor,$route+"`r`n"+$anchor)
 $t=$null;$e=$null;[void][Management.Automation.Language.Parser]::ParseInput($s,[ref]$t,[ref]$e);if($e.Count){throw 'Monitoring parser failed'}
 [IO.File]::WriteAllText("$path.new",$s,[Text.UTF8Encoding]::new($false))
 Stop-ScheduledTask -TaskName 'SkyGrid Monitoring API';Start-Sleep -Seconds 2;Move-Item -LiteralPath "$path.new" -Destination $path -Force;Start-ScheduledTask -TaskName 'SkyGrid Monitoring API'
}
# Temporary root-private transport file; no password, admin session, or server private key.
@{topic=$secret.topic;readToken=$secret.readToken;endpoint='https://starlink.skygridlab.com/monitoring/admin?push=1';dashboard='https://skygridlab.com/#admin';enabled=$false}|ConvertTo-Json -Compress|Set-Content "$dir\edge-transfer.json" -Encoding utf8
@{topic=$secret.topic;bridgeInstalled=$true}|ConvertTo-Json -Compress

