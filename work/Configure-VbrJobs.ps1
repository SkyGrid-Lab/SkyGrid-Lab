$ErrorActionPreference='Stop';$ProgressPreference='SilentlyContinue'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $repo=Get-VBRBackupRepository -Name 'SkyGrid vSAN Repository'
 $plans=@(@{Name='SkyGrid - Domain Controllers';VMs=@('SKYGRID-DC01','SKYGRID-DC02');At='01:00'},@{Name='SkyGrid - Exchange';VMs=@('SKYGRID-EX01','SKYGRID-EX02');At='01:30'},@{Name='SkyGrid - Services';VMs=@('SKYGRID-UTIL01','SKYGRID-APP01');At='02:00'})
 foreach($plan in $plans){
  $job=Get-VBRJob -Name $plan.Name -ErrorAction SilentlyContinue
  if(!$job){$entities=@(Find-VBRViEntity -Name $plan.VMs -VMsAndTemplates);if($entities.Count -ne 2){throw 'Unexpected VM inventory'};$job=Add-VBRViBackupJob -Name $plan.Name -Entity $entities -BackupRepository $repo}
  $options=Get-VBRJobOptions -Job $job;$options.BackupStorageOptions.RetainCycles=14;Set-VBRJobOptions -Job $job -Options $options | Out-Null
  Set-VBRJobSchedule -Job $job -Daily -DailyKind Everyday -At ([datetime]::Parse($plan.At)) | Out-Null
 }
 Get-VBRJobVssOptions -Job (Get-VBRJob -Name 'SkyGrid - Domain Controllers') | Format-List *
 Get-VBRViProxy | Select-Object Name,TransportMode | ConvertTo-Json
} finally {Disconnect-VBRServer}
