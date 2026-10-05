$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\Monitoring'
$config=Get-Content "$root\agent.json" -Raw | ConvertFrom-Json
if($env:COMPUTERNAME -eq 'SKYGRID-UTIL01'){
 $current=Get-ChildItem Cert:\LocalMachine\My | Where-Object {$_.Subject -match 'files.skygridlab.com' -and $_.HasPrivateKey} | Sort-Object NotAfter -Descending | Select-Object -First 1
 if($current -and (Get-Content "$root\tls-thumbprint.txt" -Raw).Trim() -ne $current.Thumbprint){netsh.exe http update sslcert ipport=0.0.0.0:8091 certhash=$($current.Thumbprint) appid='{D15B795E-8E33-4A0D-912F-E510F55595F0}' certstorename=MY | Out-Null;if($LASTEXITCODE){throw 'Monitoring TLS update failed'};Set-Content "$root\tls-thumbprint.txt" $current.Thumbprint}
}
$os=Get-CimInstance Win32_OperatingSystem
$cpu=(Get-CimInstance Win32_Processor | Measure-Object LoadPercentage -Average).Average
$disk=@(Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object {[ordered]@{drive=$_.DeviceID;sizeBytes=[double]$_.Size;freeBytes=[double]$_.FreeSpace}})
$services=@(Get-Service | Where-Object {$_.Name -in @('NTDS','DNS','Netlogon','W3SVC','MSExchangeADTopology','MSExchangeIS','MSExchangeTransport','LanmanServer','cloudflared','VMTools') } | ForEach-Object {[ordered]@{name=$_.Name;state=$_.Status.ToString()}})
$certs=@(Get-ChildItem Cert:\LocalMachine\My | Where-Object {$_.Subject -match 'skygridlab\.com' -and $_.NotAfter -gt (Get-Date)} | ForEach-Object {[ordered]@{subject=$_.Subject;expiresUtc=$_.NotAfter.ToUniversalTime().ToString('o')}})
$snapshot=[ordered]@{host=$env:COMPUTERNAME;role=$config.role;observedUtc=[DateTime]::UtcNow.ToString('o');cpuPercent=[double]$cpu;memoryPercent=[math]::Round((1-$os.FreePhysicalMemory/$os.TotalVisibleMemorySize)*100,1);uptimeSeconds=[math]::Round(((Get-Date)-$os.LastBootUpTime).TotalSeconds);disks=$disk;services=$services;certificates=$certs}
Invoke-RestMethod -Uri ($config.endpoint+'/ingest') -Method Post -Headers @{'X-SkyGrid-Agent'=$config.token} -ContentType application/json -Body ($snapshot|ConvertTo-Json -Depth 8) -TimeoutSec 15 | Out-Null
