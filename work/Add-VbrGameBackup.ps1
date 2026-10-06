$ErrorActionPreference='Stop';$ProgressPreference='SilentlyContinue'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $job=Get-VBRJob -Name 'SkyGrid - Services'
 if($job.IsRunning){throw 'Services backup is running; do not change its object list'}
 $objects=@(Get-VBRJobObject -Job $job)
 if(!($objects|Where-Object Name -eq 'SKYGRID-GAME01')) {
  $entity=@(Find-VBRViEntity -Name 'SKYGRID-GAME01' -VMsAndTemplates)
  if($entity.Count -ne 1){throw 'Game VM inventory is ambiguous'}
  Add-VBRViJobObject -Job $job -Entities $entity | Out-Null
 }
 Get-VBRJobObject -Job $job | Select-Object Name,Type | ConvertTo-Json
} finally {Disconnect-VBRServer}
