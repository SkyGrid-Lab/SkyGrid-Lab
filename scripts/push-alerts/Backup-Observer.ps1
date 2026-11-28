$ErrorActionPreference='Stop'
$alerts=@();$root='C:\ProgramData\SkyGrid\Monitoring'
try{
 Import-Module Veeam.Backup.PowerShell -WarningAction SilentlyContinue
 $job=Get-VBRBackupSession|Where-Object JobName -eq 'SkyGrid Nightly VM Backup'|Sort-Object CreationTime -Descending|Select-Object -First 1
 $success=Get-VBRBackupSession|Where-Object {$_.JobName -eq 'SkyGrid Nightly VM Backup' -and $_.Result -eq 'Success'}|Sort-Object EndTime -Descending|Select-Object -First 1
 if($job -and $job.State -eq 'Stopped' -and $job.Result -ne 'Success'){$alerts+=@{host='UTIL01';severity='critical';category='backup';message='Latest nightly VM backup requires attention'}}
 if(-not $success -or $success.EndTime.ToUniversalTime() -lt [DateTime]::UtcNow.AddHours(-36)){$alerts+=@{host='UTIL01';severity='critical';category='backup';message='No successful nightly VM backup in 36 hours'}}
 foreach($name in 'VeeamBackupSvc','VeeamMountSvc'){$svc=Get-Service $name;if($svc.Status -ne 'Running'){$alerts+=@{host='UTIL01';severity='critical';category='backup';message=($name+' is not running')}}}
}catch{$alerts+=@{host='UTIL01';severity='warning';category='coverage';message='Backup health check could not complete'}}
$s=@{observedUtc=[DateTime]::UtcNow.ToString('o');alerts=@($alerts)}|ConvertTo-Json -Depth 5 -Compress
[IO.File]::WriteAllText("$root\push-backups.json.new",$s,[Text.UTF8Encoding]::new($false));Move-Item -LiteralPath "$root\push-backups.json.new" -Destination "$root\push-backups.json" -Force

