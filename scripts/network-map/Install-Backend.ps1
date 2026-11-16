$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\Monitoring'
$path=Join-Path $root 'SkyGrid-MonitorServer.ps1'
$backup='C:\ProgramData\SkyGrid\Maintenance\NetworkMap-20261116'
New-Item -ItemType Directory -Path $backup -Force | Out-Null
$s=[IO.File]::ReadAllText($path)
$anchor="   if(`$path -eq '/updates' -or (`$path -eq '/admin' -and `$context.Request.QueryString['update'])){"
$branch=@'
   # SkyGrid network map: existing Domain Admin session required above this branch.
   if($path -eq '/admin' -and $context.Request.QueryString['network'] -eq '1'){
    if($context.Request.HttpMethod -ne 'GET'){Send-Json $context 405 @{error='Method not allowed'};continue}
    $inventory=Join-Path $root 'network-map.json'
    if(-not (Test-Path -LiteralPath $inventory)){Send-Json $context 503 @{error='Network inventory is not available yet'};continue}
    Send-Json $context 200 (Get-Content -LiteralPath $inventory -Raw|ConvertFrom-Json);continue
   }
'@
if(-not $s.Contains('# SkyGrid network map:')){
 if(-not $s.Contains($anchor)){throw 'Monitoring route anchor changed; refusing blind edit'}
 if(-not (Test-Path "$backup\SkyGrid-MonitorServer.before.ps1")){Copy-Item -LiteralPath $path -Destination "$backup\SkyGrid-MonitorServer.before.ps1";Export-ScheduledTask -TaskName 'SkyGrid Monitoring API' | Set-Content "$backup\MonitoringTask.before.xml"}
 $candidate=$s.Replace($anchor,$branch+"`r`n"+$anchor)
 $errors=$null;$tokens=$null;[void][Management.Automation.Language.Parser]::ParseInput($candidate,[ref]$tokens,[ref]$errors)
 if($errors.Count){throw 'Monitoring candidate failed PowerShell parser'}
 [IO.File]::WriteAllText("$path.new",$candidate,[Text.UTF8Encoding]::new($false))
 try{Stop-ScheduledTask -TaskName 'SkyGrid Monitoring API';Start-Sleep -Seconds 2;Move-Item -LiteralPath "$path.new" -Destination $path -Force;Start-ScheduledTask -TaskName 'SkyGrid Monitoring API';Start-Sleep -Seconds 3
  $status=& curl.exe --silent --show-error --fail --max-time 15 --resolve 'files.skygridlab.com:8091:192.168.1.154' 'https://files.skygridlab.com:8091/status'
  if($LASTEXITCODE -ne 0){throw 'Monitoring health failed'};$null=$status|ConvertFrom-Json
 }catch{Copy-Item -LiteralPath "$backup\SkyGrid-MonitorServer.before.ps1" -Destination $path -Force;Stop-ScheduledTask -TaskName 'SkyGrid Monitoring API';Start-ScheduledTask -TaskName 'SkyGrid Monitoring API';throw}
}
Write-Output 'BACKEND installed; existing admin session gate retained; status healthy'
