$ErrorActionPreference='Stop';$ProgressPreference='SilentlyContinue'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $cred=Get-VBRCredentials | Where-Object {$_.Description -eq 'SkyGrid Windows application-aware processing'} | Select-Object -First 1
 if(!$cred){$cred=Add-VBRCredentials -User 'SECRETUSER' -Password 'SECRETPASSWORD' -Description 'SkyGrid Windows application-aware processing'}
 foreach($name in @('SkyGrid - Domain Controllers','SkyGrid - Exchange')){
  $job=Get-VBRJob -Name $name
  $vss=Get-VBRJobVssOptions -Job $job
  $vss.Enabled=$true;$vss.IgnoreErrors=$false;$vss.VssSnapshotOptions.Enabled=$true;$vss.VssSnapshotOptions.IgnoreErrors=$false
  Set-VBRJobVssOptions -Job $job -Options $vss
  Set-VBRJobVssOptions -Job $job -Credentials $cred
 }
 Get-VBRViProxy | ForEach-Object {Set-VBRViProxy -Proxy $_ -TransportMode Nbd -EnableHostToProxyEncryption -MaxTasks 2 | Out-Null}
 Get-VBRJob | Select-Object Name,IsScheduleEnabled | ConvertTo-Json
 Start-VBRJob -Job (Get-VBRJob -Name 'SkyGrid - Domain Controllers') -RunAsync | Select-Object Name,State,Id | ConvertTo-Json
} finally {Disconnect-VBRServer}
