$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\BackupReporting'
$config=Get-Content "$root\config.json" -Raw | ConvertFrom-Json
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $points=@(Get-VBRRestorePoint)
 $sessions=@(Get-VBRBackupSession | Sort-Object CreationTime -Descending)
 $jobs=@(Get-VBRJob | ForEach-Object {
  $job=$_; $latest=$sessions | Where-Object JobId -eq $job.Id | Select-Object -First 1
  @{name=$job.Name;enabled=[bool]$job.IsScheduleEnabled;state=if($latest){[string]$latest.State}else{'No session'};result=if($latest){[string]$latest.Result}else{'None'};startedUtc=if($latest){$latest.CreationTime.ToUniversalTime().ToString('o')}else{$null};endedUtc=if($latest -and $latest.State -eq 'Stopped'){$latest.EndTime.ToUniversalTime().ToString('o')}else{$null}}
 })
 $vms=@('SKYGRID-DC01','SKYGRID-DC02','SKYGRID-EX01','SKYGRID-EX02','SKYGRID-UTIL01','SKYGRID-APP01','SKYGRID-GAME01','TWITCH01','VCSA01' | ForEach-Object {
  $name=$_; $vmPoints=@($points | Where-Object Name -eq $name | Sort-Object CreationTime -Descending)
  $latest=$vmPoints | Select-Object -First 1
  @{host=$name;restorePoints=$vmPoints.Count;latestRestoreUtc=if($latest){$latest.CreationTime.ToUniversalTime().ToString('o')}else{$null}}
 })
 $disk=Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='R:'"
 $validationPath='C:\ProgramData\SkyGrid\VeeamSetup\RestoreValidation\result.json'
 $validation=if(Test-Path $validationPath){Get-Content $validationPath -Raw | ConvertFrom-Json}else{$null}
 $report=@{observedUtc=[DateTime]::UtcNow.ToString('o');source='SKYGRID-VBR01';jobs=$jobs;vms=$vms;repository=@{name='SkyGrid vSAN Repository';location='Same vSAN cluster';freeBytes=[double]$disk.FreeSpace;sizeBytes=[double]$disk.Size;offclusterCopyConfigured=$false};validation=if($validation){@{host=$validation.VM;result=$validation.Result;time=$validation.Time;scope=$validation.Scope}}else{$null}}
 Invoke-RestMethod -Uri 'https://files.skygridlab.com:8091/backups' -Method Post -Headers @{'X-SkyGrid-Backup'=$config.token} -ContentType application/json -Body ($report | ConvertTo-Json -Depth 8) -TimeoutSec 20 | Out-Null
 $report | ConvertTo-Json -Depth 8 | Set-Content "$root\last-report.json"
 Write-Output 'Backup report accepted.'
} finally {Disconnect-VBRServer}
