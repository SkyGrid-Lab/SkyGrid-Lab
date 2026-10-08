param([string]$Destination='\\192.168.1.108\F$\SkyGrid-Migration-2026-10-08',[string]$SourceRoot='\\192.168.1.156\R$\Backups')
$ErrorActionPreference='Stop'
$source=$SourceRoot.TrimEnd('\')
$report=Join-Path $Destination 'inventory'
New-Item -ItemType Directory -Path $report -Force | Out-Null
$status=Join-Path $report 'copy-status.json'
function Write-Status($state,$extra){@{state=$state;updatedUtc=[DateTime]::UtcNow.ToString('o');details=$extra}|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $status}
try {
 $lock=[IO.File]::Open((Join-Path $report 'copy.lock'),[IO.FileMode]::OpenOrCreate,[IO.FileAccess]::ReadWrite,[IO.FileShare]::None)
 if($source -eq 'R:\Backups'){
  Import-Module Veeam.Backup.PowerShell -DisableNameChecking
  Connect-VBRServer -Server localhost
  try {if(@(Get-VBRJob | Where-Object IsRunning).Count){throw 'A backup job is running; postpone the preparation copy.'}}finally{Disconnect-VBRServer}
 }
 $before=@(Get-ChildItem -LiteralPath $source -Recurse -File)
 $total=($before|Measure-Object Length -Sum).Sum
 Write-Status 'copying' @{files=$before.Count;bytes=$total}
 # No /MIR, /PURGE or /MOVE: preserve original and destination files.
 $logArgument='/LOG:'+(Join-Path $report 'robocopy.log')
 & robocopy.exe $source (Join-Path $Destination 'backups') /E /Z /J /COPY:DAT /DCOPY:T /R:2 /W:5 /NP $logArgument
 if($LASTEXITCODE -ge 8){throw "Robocopy failed with exit $LASTEXITCODE"}
 Write-Status 'verifying' @{files=$before.Count;bytes=$total}
 $manifest=@();$done=0
 foreach($file in $before){
  $relative=$file.FullName.Substring($source.Length).TrimStart('\')
  $target=Join-Path (Join-Path $Destination 'backups') $relative
  $current=Get-Item -LiteralPath $file.FullName
  if($current.Length -ne $file.Length -or $current.LastWriteTimeUtc -ne $file.LastWriteTimeUtc){throw "Source changed during copy: $relative"}
  if((Get-Item -LiteralPath $target).Length -ne $file.Length){throw "Size mismatch: $relative"}
  $sourceHash=(Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
  $targetHash=(Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash
  if($sourceHash -ne $targetHash){throw "Checksum mismatch: $relative"}
  $manifest+=@{path=('backups/'+$relative.Replace('\','/'));bytes=$file.Length;sha256=$targetHash}
  $manifest|ConvertTo-Json -Depth 4|Set-Content -LiteralPath (Join-Path $report 'SHA256SUMS.json')
  $done++;Write-Status 'verifying' @{verifiedFiles=$done;files=$before.Count;bytes=$total;lastVerified=$relative}
 }
 Write-Status 'verified-preparation-copy' @{verifiedFiles=$done;bytes=$total;note='Final cutover backup and recovery-password preservation remain required.'}
}catch{Write-Status 'failed' @{error=$_.Exception.Message};throw}finally{if($lock){$lock.Dispose()}}
