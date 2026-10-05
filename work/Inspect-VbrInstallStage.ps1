$ErrorActionPreference='Continue'
$r=Invoke-WebRequest -UseBasicParsing -Uri 'http://192.168.1.155:8096/Veeam.tar.sha256' -TimeoutSec 10
[pscustomobject]@{Status=$r.StatusCode;Type=$r.Content.GetType().FullName;Content=[string]$r.Content} | ConvertTo-Json
Get-ChildItem C:\ProgramData\SkyGrid\VeeamSetup -ErrorAction SilentlyContinue | Select-Object Name,Length | ConvertTo-Json
Get-Content C:\ProgramData\SkyGrid\veeam-install.stderr.log -Tail 15
