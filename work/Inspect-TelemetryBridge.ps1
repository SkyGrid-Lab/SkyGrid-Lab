netsh interface portproxy show all
Get-NetTCPConnection -LocalPort 8088 -ErrorAction SilentlyContinue | Select-Object LocalAddress,State
foreach($addr in @('127.0.0.1','10.90.0.2','192.168.1.154')){try{$r=Invoke-RestMethod -Uri "http://${addr}:8088/api/dish/status" -Method Post -Body '{}' -ContentType application/json -TimeoutSec 3;Write-Output "$addr status=$($r.status)"}catch{Write-Output "$addr failed: $($_.Exception.Message)"}}
