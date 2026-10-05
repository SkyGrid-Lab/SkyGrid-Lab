$env:COMPUTERNAME
Get-NetIPAddress -AddressFamily IPv4 | Select-Object IPAddress,InterfaceAlias
Get-NetTCPConnection -State Listen | Where-Object {$_.LocalPort -in @(8088,8091)} | Select-Object LocalAddress,LocalPort,OwningProcess
Get-Content 'C:\ProgramData\SkyGrid\Monitoring\server.json' -Raw | ConvertFrom-Json | Select-Object port
try{$r=Invoke-RestMethod http://192.168.1.125:8088/health -TimeoutSec 2;$r|ConvertTo-Json}catch{}
