$ErrorActionPreference='Stop'
if(Get-Process HFWizard,msiexec -ErrorAction SilentlyContinue){throw 'Installer active'}
$roots=@('C:\Program Files\Veeam\Backup and Replication\Backup\Packages','C:\ProgramData\SkyGrid\VeeamSetup\media\packages')
foreach($root in $roots){
 foreach($suffix in @('.tar.gz','.tar.gz.manifest.xml')){
  $old=Join-Path $root ('veeamcdpproxy_12.3.19'+$suffix)
  $correct='VeeamCdpProxy_12.3.19'+$suffix
  $before=(Get-FileHash -LiteralPath $old -Algorithm SHA256).Hash
  Rename-Item -LiteralPath $old -NewName ($correct+'.casefix')
  Rename-Item -LiteralPath (Join-Path $root ($correct+'.casefix')) -NewName $correct
  $after=(Get-FileHash -LiteralPath (Join-Path $root $correct) -Algorithm SHA256).Hash
  if($before -ne $after){throw 'Content hash changed'}
  Write-Output "Corrected $correct; contents unchanged"
 }
}
