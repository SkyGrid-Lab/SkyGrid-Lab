$ErrorActionPreference='Stop'
if(Get-Process HFWizard,msiexec -ErrorAction SilentlyContinue){throw 'Patch/rollback still active; no changes made'}
foreach($root in @('C:\Program Files\Veeam\Backup and Replication\Backup\Packages','C:\ProgramData\SkyGrid\VeeamSetup\media\packages')){
 foreach($prefix in @('VeeamDeploymentSvc','VeeamTapeProxy','VeeamCdpProxy')){
  foreach($file in Get-ChildItem -LiteralPath $root -Filter ($prefix+'_*.tar.gz*')){
   $correct=$prefix+$file.Name.Substring($prefix.Length)
   if($file.Name -ceq $correct){continue}
   $hash=(Get-FileHash -LiteralPath $file.FullName).Hash
   Rename-Item -LiteralPath $file.FullName -NewName ($correct+'.casefix')
   Rename-Item -LiteralPath (Join-Path $root ($correct+'.casefix')) -NewName $correct
   if((Get-FileHash -LiteralPath (Join-Path $root $correct)).Hash -ne $hash){throw 'Content changed'}
   Write-Output "Corrected $correct; hash unchanged"
  }
 }
}
