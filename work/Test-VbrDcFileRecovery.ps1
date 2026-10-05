$ErrorActionPreference='Stop'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
$flr=$null
try {
 $point=Get-VBRRestorePoint -Name SKYGRID-DC01 | Sort CreationTime -Descending | Select -First 1
 $flr=Start-VBRWindowsFileRestore -RestorePoint $point -Reason 'SkyGrid initial backup non-destructive file recovery validation'
 $flr | Select * | Format-List | Out-String | Write-Output
 $root='C:\VeeamFLR'
 $file=@(@($flr.Drives) | ForEach-Object { ([string]$_).Split(',') } | ForEach-Object { $candidate=Join-Path ([string]$_).Trim() 'Windows\System32\drivers\etc\hosts'; if(Test-Path -LiteralPath $candidate){Get-Item -LiteralPath $candidate} }) | Select-Object -First 1
 if(!$file){throw 'Validation file not found in mounted backup'}
 $dest='C:\ProgramData\SkyGrid\VeeamSetup\RestoreValidation'
 New-Item -ItemType Directory -Path $dest -Force | Out-Null
 $target=Join-Path $dest 'DC01-hosts'
 Copy-Item -LiteralPath $file.FullName -Destination $target
 $before=Get-FileHash $file.FullName -Algorithm SHA256
 $after=Get-FileHash $target -Algorithm SHA256
 if($before.Hash -ne $after.Hash){throw 'Recovered file checksum differs'}
 @{VM='SKYGRID-DC01';RestorePoint=$point.CreationTime;RecoveredFile=$target;SHA256=$after.Hash;Result='Success';Scope='File recovery only; no VM boot/application restore test';Time=(Get-Date).ToString('o')} | ConvertTo-Json | Tee-Object -FilePath (Join-Path $dest 'result.json')
}finally {if($flr){Stop-VBRWindowsFileRestore -FileRestore $flr}; Disconnect-VBRServer}


