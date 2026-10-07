$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\Monitoring'
$config=Get-Content "$root\server.json" -Raw | ConvertFrom-Json
Add-Type @'
using System;
using System.Runtime.InteropServices;
public class SkyGridLogon {
 [DllImport("advapi32.dll",SetLastError=true,CharSet=CharSet.Unicode)] public static extern bool LogonUser(string username,string domain,string password,int logonType,int provider,out IntPtr token);
 [DllImport("kernel32.dll")] public static extern bool CloseHandle(IntPtr handle);
}
'@
$snapshots=@{}
$history=@{}
$sessions=@{}
$attempts=@{}
. "$root\SkyGrid-DirectoryAccounts.ps1"
. "$root\SkyGrid-StarlinkAccess.ps1"
$operations=$null
$backups=if(Test-Path "$root\backups.json"){Get-Content "$root\backups.json" -Raw | ConvertFrom-Json}else{$null}
$listener=[Net.HttpListener]::new()
$listener.Prefixes.Add('https://+:8091/')
$listener.Start()
function Send-Json($context,$code,$data){$context.Response.StatusCode=$code;$context.Response.ContentType='application/json';$context.Response.Headers['Cache-Control']='no-store';$bytes=[Text.Encoding]::UTF8.GetBytes(($data|ConvertTo-Json -Depth 12 -Compress));$context.Response.ContentLength64=$bytes.Length;$context.Response.OutputStream.Write($bytes,0,$bytes.Length);$context.Response.Close()}
function Read-Json($context,[int]$maxBytes=65536){if($context.Request.ContentLength64 -gt $maxBytes){throw 'Request too large'};$reader=[IO.StreamReader]::new($context.Request.InputStream);try{$body=$reader.ReadToEnd();if($body.Length -gt $maxBytes){throw 'Request too large'};return $body|ConvertFrom-Json}finally{$reader.Dispose()}}
while($listener.IsListening){
 $context=$listener.GetContext()
 foreach($expired in @($sessions.Keys|Where-Object {$sessions[$_].expires -lt [DateTime]::UtcNow})){$sessions.Remove($expired)}
 try{
  $path=$context.Request.Url.AbsolutePath
  if($path -eq '/backups' -and $context.Request.HttpMethod -eq 'POST'){
   if($context.Request.RemoteEndPoint.Address.ToString() -ne '192.168.1.156' -or -not $config.backupToken -or $context.Request.Headers['X-SkyGrid-Backup'] -cne $config.backupToken){Send-Json $context 401 @{error='Unauthorized'};continue}
   $report=Read-Json $context
   if($report.source -ne 'SKYGRID-VBR01' -or @($report.vms).Count -lt 6 -or @($report.vms).Count -gt 20){Send-Json $context 400 @{error='Invalid backup report'};continue}
   $report | Add-Member -NotePropertyName receivedUtc -NotePropertyValue ([DateTime]::UtcNow.ToString('o')) -Force
   $report | ConvertTo-Json -Depth 10 | Set-Content "$root\backups.json"
   $backups=$report
   Send-Json $context 200 @{accepted=$true};continue
  }
  if($path -eq '/starlink/diagnostics'){Invoke-SkyGridStarlink $context $null;continue}
  if($path -eq '/operations' -and $context.Request.HttpMethod -eq 'POST'){
   if($context.Request.RemoteEndPoint.Address.ToString() -ne '10.90.0.1' -or $context.Request.Headers['X-SkyGrid-Agent'] -cne $config.token){Send-Json $context 401 @{error='Unauthorized'};continue}
   $operations=Read-Json $context 524288
   $operations|Add-Member -NotePropertyName receivedUtc -NotePropertyValue ([DateTime]::UtcNow.ToString('o')) -Force
   foreach($server in @($operations.servers)+@($operations.applications.servers)){
    if(-not $server -or $server.host -notin @('SKYGRID-APP01','SKYGRID-EDGE01','VCSA01','ESXI01','ESXI02','ESXI03')){continue}
    $server | Add-Member -NotePropertyName receivedUtc -NotePropertyValue $server.observedUtc -Force
    $snapshots[$server.host]=$server
    $history[$server.host]=@(@($history[$server.host])+@(@{observedUtc=$server.observedUtc;cpuPercent=$server.cpuPercent;memoryPercent=$server.memoryPercent}) | Select-Object -Last 1440)
   }

   Send-Json $context 200 @{accepted=$true};continue
  }
  if($path -eq '/ingest' -and $context.Request.HttpMethod -eq 'POST'){
   $normalAgent=$context.Request.Headers['X-SkyGrid-Agent'] -ceq $config.token
   $vbrAgent=$context.Request.RemoteEndPoint.Address.ToString() -eq '192.168.1.156' -and $config.backupToken -and $context.Request.Headers['X-SkyGrid-Backup'] -ceq $config.backupToken
   if(-not $normalAgent -and -not $vbrAgent){Send-Json $context 401 @{error='Unauthorized'};continue}
   $data=Read-Json $context
   if($data.host -notin @('SKYGRID-DC01','SKYGRID-DC02','SKYGRID-EX01','SKYGRID-EX02','SKYGRID-UTIL01','SKYGRID-VBR01')){Send-Json $context 400 @{error='Unknown host'};continue}
   if($vbrAgent -and $data.host -ne 'SKYGRID-VBR01'){Send-Json $context 403 @{error='Invalid host'};continue}
   $data | Add-Member -NotePropertyName receivedUtc -NotePropertyValue ([DateTime]::UtcNow.ToString('o')) -Force
   $snapshots[$data.host]=$data
   $history[$data.host]=@(@($history[$data.host])+@(@{observedUtc=$data.receivedUtc;cpuPercent=$data.cpuPercent;memoryPercent=$data.memoryPercent}) | Select-Object -Last 1440)
   Send-Json $context 200 @{accepted=$true};continue
  }
  if($path -eq '/login' -and $context.Request.HttpMethod -eq 'POST'){
   if($context.Request.RemoteEndPoint.Address.ToString() -ne '10.90.0.1'){Send-Json $context 403 @{error='Use the HTTPS portal'};continue}
   $ip=$context.Request.Headers['X-SkyGrid-Client-IP'];if(-not $ip){$ip='unknown'}
   $recent=@($attempts[$ip]|Where-Object {$_ -gt [DateTime]::UtcNow.AddMinutes(-5)})
   if($recent.Count -ge 5){Send-Json $context 429 @{error='Too many sign-in attempts. Retry in five minutes.'};continue}
   $data=Read-Json $context
   $name=[string]$data.username;$password=[string]$data.password;$domain='SKYGRID'
   if($name.Contains('@')){$domain=$null}elseif($name.Contains('\')){$parts=$name.Split('\',2);$domain=$parts[0];$name=$parts[1]}
   $token=[IntPtr]::Zero
   $valid=[SkyGridLogon]::LogonUser($name,$domain,$password,3,0,[ref]$token)
   $loginCredential=[PSCredential]::new($name,(ConvertTo-SecureString $password -AsPlainText -Force));$password=$null;$data.password=$null
   $isAdmin=$false
   if($valid){try{$identity=[Security.Principal.WindowsIdentity]::new($token);$isAdmin=@($identity.Groups|Where-Object {$_.Value -eq 'S-1-5-21-694384734-554665418-1083876635-512'}).Count -gt 0;$actorSid=$identity.User.Value;$identity.Dispose()}finally{[void][SkyGridLogon]::CloseHandle($token)}}
   if(-not $isAdmin){$attempts[$ip]=$recent+@([DateTime]::UtcNow);Send-Json $context 401 @{error='Sign in with a SkyGrid Domain Admin account.'};continue}
   $bytes=New-Object byte[] 32;$rng=[Security.Cryptography.RandomNumberGenerator]::Create();$rng.GetBytes($bytes);$rng.Dispose();$session=[Convert]::ToBase64String($bytes)
   $sessions[$session]=@{expires=[DateTime]::UtcNow.AddMinutes(30);credential=$loginCredential;name=$name;sid=$actorSid};$loginCredential=$null
   Send-Json $context 200 @{token=$session;expiresUtc=$sessions[$session].expires.ToString('o')};continue
  }
  if($path -eq '/admin' -or $path -eq '/logout' -or $path -eq '/accounts' -or $path -eq '/starlink/control'){
   $auth=$context.Request.Headers['Authorization'];$session=if($auth -like 'Bearer *'){$auth.Substring(7)}else{''}
   if(-not $sessions.ContainsKey($session) -or $sessions[$session].expires -lt [DateTime]::UtcNow){Send-Json $context 401 @{error='Sign-in expired'};continue}
   if($path -eq '/starlink/control'){Invoke-SkyGridStarlink $context $sessions[$session];continue}
   if($path -eq '/accounts'){if($context.Request.RemoteEndPoint.Address.ToString() -ne '10.90.0.1'){Send-Json $context 403 @{error='Use the HTTPS portal'};continue};Invoke-SkyGridDirectoryAccount $context $sessions[$session];continue}
   if($path -eq '/logout'){$sessions.Remove($session);Send-Json $context 200 @{signedOut=$true};continue}
   $rows=@('SKYGRID-DC01','SKYGRID-DC02','SKYGRID-EX01','SKYGRID-EX02','SKYGRID-UTIL01','SKYGRID-VBR01','SKYGRID-APP01','SKYGRID-EDGE01','VCSA01','ESXI01','ESXI02','ESXI03'|ForEach-Object{if($snapshots.ContainsKey($_)){$snapshots[$_] | Add-Member -NotePropertyName history -NotePropertyValue @($history[$_]) -Force;$snapshots[$_]}else{@{host=$_;state='awaiting agent'}}})
   $alerts=@()
   foreach($server in $rows){
    if($server.powerState -and $server.powerState -ne 'poweredOn'){$alerts+=@{host=$server.host;severity='critical';category='power';message="VM is $($server.powerState)"}}
    if($server.connectionState -and $server.connectionState -ne 'connected'){$alerts+=@{host=$server.host;severity='critical';category='hypervisor';message="Host is $($server.connectionState)"}}
    if(-not $server.receivedUtc -or [DateTime]::Parse($server.receivedUtc).ToUniversalTime() -lt [DateTime]::UtcNow.AddMinutes(-3)){$alerts+=@{host=$server.host;severity='critical';category='monitoring';message='No recent server report'};continue}
    foreach($disk in $server.disks){if($disk.sizeBytes -gt 0 -and ($disk.freeBytes/$disk.sizeBytes) -lt 0.15){$alerts+=@{host=$server.host;severity='warning';category='storage';message="$($disk.drive) has less than 15% free space"}}}
    foreach($svc in $server.services){if($svc.state -ne 'Running'){$alerts+=@{host=$server.host;severity='warning';category='service';message="$($svc.name) is $($svc.state)"}}}
    foreach($cert in $server.certificates){if([DateTime]::Parse($cert.expiresUtc).ToUniversalTime() -lt [DateTime]::UtcNow.AddDays(30)){$alerts+=@{host=$server.host;severity='warning';category='certificate';message="$($cert.subject) expires within 30 days"}}}
    if($server.memoryPercent -gt 90){$alerts+=@{host=$server.host;severity='warning';category='memory';message='Memory usage exceeds 90%'}}
   }
   if(-not $operations -or [DateTime]::Parse($operations.receivedUtc).ToUniversalTime() -lt [DateTime]::UtcNow.AddMinutes(-3)){$alerts+=@{host='SKYGRID-EDGE01';severity='critical';category='operations';message='No recent mail or snapshot collector report'}}
   elseif($operations){
    if($operations.mail.queued -gt 0 -and $operations.mail.oldestSeconds -gt 900){$alerts+=@{host='SKYGRID-EDGE01';severity='warning';category='mail';message='Mail has been queued for over 15 minutes'}}
    foreach($service in $operations.mail.services){if($service.state -ne 'active'){$alerts+=@{host='SKYGRID-EDGE01';severity='critical';category='mail';message="$($service.name) is not active"}}}
    if($operations.applications.error){$alerts+=@{host='SKYGRID-APP01';severity='warning';category='applications';message='App or snapshot collector is unavailable'}}
    elseif($operations.applications){
     if([DateTime]::Parse($operations.applications.observedUtc).ToUniversalTime() -lt [DateTime]::UtcNow.AddMinutes(-3)){$alerts+=@{host='SKYGRID-APP01';severity='warning';category='snapshots';message='Snapshot report is stale'}}
     foreach($vm in $operations.applications.snapshots){foreach($snapshot in $vm.snapshots){if([DateTime]::Parse($snapshot.createdUtc).ToUniversalTime() -lt [DateTime]::UtcNow.AddDays(-3)){$alerts+=@{host=$vm.host;severity='warning';category='snapshot';message="Snapshot $($snapshot.name) is older than 72 hours"}}};if($vm.consolidationNeeded){$alerts+=@{host=$vm.host;severity='warning';category='snapshot';message='Disk consolidation is required'}}}
     foreach($app in $operations.applications.applications){if($app.state -ne 'running'){$alerts+=@{host='SKYGRID-APP01';severity='critical';category='application';message="$($app.name) is $($app.state)"}}}
     $resource=$operations.applications.resources
     if($resource -and $resource.rootSizeBytes -gt 0 -and $resource.rootFreeBytes/$resource.rootSizeBytes -lt 0.15){$alerts+=@{host='SKYGRID-APP01';severity='warning';category='storage';message='Application disk has less than 15% free space'}}
     if($resource -and $resource.memoryPercent -gt 90){$alerts+=@{host='SKYGRID-APP01';severity='warning';category='memory';message='Application server memory usage exceeds 90%'}}
    }
    if($operations.starlink.error){$alerts+=@{host='Starlink';severity='warning';category='network';message='Telemetry cannot be reached'}}
    else{if($operations.starlink.dropRate -gt 0.1){$alerts+=@{host='Starlink';severity='warning';category='network';message='Dish ping loss exceeds 10%'}};foreach($dishAlert in $operations.starlink.alerts){$alerts+=@{host='Starlink';severity='warning';category='dish';message=[string]$dishAlert}}}
   }
   if(-not $backups -or [DateTime]::Parse($backups.receivedUtc).ToUniversalTime() -lt [DateTime]::UtcNow.AddMinutes(-10)){$alerts+=@{host='SKYGRID-VBR01';severity='warning';category='backup';message='No recent Veeam backup report'}}
   else{
    foreach($vm in $backups.vms){if(-not $vm.latestRestoreUtc){$alerts+=@{host=$vm.host;severity='warning';category='backup';message='First backup has not completed yet'};continue};$age=([DateTime]::UtcNow-[DateTime]::Parse($vm.latestRestoreUtc).ToUniversalTime()).TotalHours;if($age -gt 36){$alerts+=@{host=$vm.host;severity=if($age -gt 48){'critical'}else{'warning'};category='backup';message=('Nightly backup overdue: latest restore point is {0:N0} hours old (daily window: 36 hours)' -f $age)}}}
    foreach($job in $backups.jobs){if($job.state -eq 'Stopped' -and $job.result -in @('Failed','Warning')){$alerts+=@{host='SKYGRID-VBR01';severity='warning';category='backup';message="$($job.name): $($job.result)"}}}
    if($backups.repository.sizeBytes -gt 0 -and $backups.repository.freeBytes/$backups.repository.sizeBytes -lt 0.15){$alerts+=@{host='SKYGRID-VBR01';severity='warning';category='backup';message='Backup repository has less than 15% free space'}}
   }
   $alerts+=@{host='SkyGrid Lab';severity='warning';category='backup';message='Veeam backups use the same vSAN cluster. A separate backup copy is not configured.'}
   Send-Json $context 200 @{observedUtc=[DateTime]::UtcNow.ToString('o');servers=$rows;operations=$operations;backups=$backups;alerts=$alerts};continue
  }
  if($path -eq '/status'){
   $groups=@{directory=@('SKYGRID-DC01','SKYGRID-DC02');mail=@('SKYGRID-EX01','SKYGRID-EX02');storage=@('SKYGRID-UTIL01')}
   $result=@()
   foreach($key in $groups.Keys){$healthy=0;$reporting=0;foreach($hostName in $groups[$key]){if($snapshots.ContainsKey($hostName)){$s=$snapshots[$hostName];if([DateTime]::Parse($s.receivedUtc).ToUniversalTime() -gt [DateTime]::UtcNow.AddMinutes(-3)){$reporting++;$required=switch($key){directory{@('NTDS','DNS','Netlogon')};mail{@('MSExchangeADTopology','MSExchangeIS','MSExchangeTransport','W3SVC')};storage{@('LanmanServer')}};$present=@($s.services|Where-Object {$_.name -in $required -and $_.state -eq 'Running'});if($present.Count -eq $required.Count){$healthy++}}}}
    $state=if($healthy -eq $groups[$key].Count){'healthy'}elseif($healthy -gt 0){'degraded'}elseif($reporting -gt 0){'needs attention'}else{'no recent data'}
    $result+=@{service=$key;state=$state;reporting=$reporting;expected=$groups[$key].Count}
   }
   Send-Json $context 200 @{observedUtc=[DateTime]::UtcNow.ToString('o');services=$result};continue
  }
  Send-Json $context 404 @{error='Not found'}
 }catch{try{Send-Json $context 500 @{error='Monitoring request failed'}}catch{}}
}



