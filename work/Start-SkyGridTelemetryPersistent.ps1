$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\StarlinkTelemetry'
$env:HOST='10.90.0.2';$env:PORT='8088';$env:DISH_ADDRESS='192.168.100.1:9200';$env:AUTH_USERNAME='';$env:AUTH_PASSWORD=''
while($true){
 while(-not (Get-NetIPAddress -IPAddress '10.90.0.2' -ErrorAction SilentlyContinue)){Start-Sleep 5}
 & "$root\starlink-telemetry.exe" *>> "$root\service.log"
 Start-Sleep 5
}
