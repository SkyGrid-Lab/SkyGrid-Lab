$ErrorActionPreference='Stop';Import-Module Veeam.Backup.PowerShell -DisableNameChecking;Connect-VBRServer -Server localhost
try {
 $repo=Get-VBRBackupRepository -Name 'SkyGrid vSAN Repository'
 $name='SkyGrid - Infrastructure';$job=Get-VBRJob -Name $name -ErrorAction SilentlyContinue
 if(!$job){$entities=@(Find-VBRViEntity -Name @('TWITCH01','VCSA01') -VMsAndTemplates);if($entities.Count -ne 2){throw 'Ambiguous inventory'};$job=Add-VBRViBackupJob -Name $name -Entity $entities -BackupRepository $repo}
 foreach($j in Get-VBRJob){if($j.IsRunning){throw 'Active job; leave its options alone'};$o=Get-VBRJobOptions -Job $j;$o.JobOptions.RunManually=$false;$o.BackupStorageOptions.RetainCycles=14;Set-VBRJobOptions -Job $j -Options $o |Out-Null;Enable-VBRJobSchedule -Job $j|Out-Null}
 Set-VBRJobSchedule -Job $job -Daily -DailyKind Everyday -At ([datetime]::Today.AddHours(2).AddMinutes(30))|Out-Null
 Get-VBRJob|ForEach-Object{$o=Get-VBRJobOptions -Job $_;$s=Get-VBRJobScheduleOptions -Job $_;[pscustomobject]@{Name=$_.Name;Manual=$o.JobOptions.RunManually;Next=$s.NextRun;Objects=@(Get-VBRJobObject -Job $_|Select-Object -ExpandProperty Name)}}|ConvertTo-Json -Depth 3
}finally{Disconnect-VBRServer}
