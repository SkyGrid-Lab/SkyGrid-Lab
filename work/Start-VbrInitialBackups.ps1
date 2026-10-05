$ErrorActionPreference='Stop';$ProgressPreference='SilentlyContinue'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 foreach($name in @('SkyGrid - Exchange','SkyGrid - Services')){
  $job=Get-VBRJob -Name $name
  if(!$job.IsRunning){Start-VBRJob -Job $job -RunAsync | Select-Object Name,Id | ConvertTo-Json}
 }
} finally {Disconnect-VBRServer}
