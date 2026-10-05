$ErrorActionPreference='Stop'
$deadline=(Get-Date).AddHours(4)
$ready=$false
while((Get-Date) -lt $deadline){
 try{
  $check=Invoke-WebRequest -UseBasicParsing -Uri 'http://192.168.1.155:8096/Veeam.tar.sha256' -TimeoutSec 10
  $checksumText=if($check.Content -is [byte[]]){[Text.Encoding]::UTF8.GetString($check.Content)}else{[string]$check.Content}
  if($checksumText -match '^d5a784c3e0b9c7d3075d15556f21250a1fe9becf2d915428c9e749fa17a896fe\s'){
   $ready=$true
   break
  }
 }catch{
  # Media is not yet served while the verified transfer is being prepared.
 }
 Start-Sleep -Seconds 30
}
if(-not $ready){throw 'Verified installation media did not become available within four hours'}
& C:\ProgramData\SkyGrid\Install-SkyGridVeeam.ps1
