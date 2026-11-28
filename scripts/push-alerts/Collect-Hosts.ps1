$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
$vault=Join-Path $PSScriptRoot 'Get-MonitorCredential.ps1'
$credentials=@{}
foreach($name in 'ESXI01','APP01','GAME01','TWITCH01','CA01'){$c=& $vault -Name $name;$credentials[$name]=@{user=$c.UserName;password=$c.GetNetworkCredential().Password}}
try{$credentials|ConvertTo-Json -Compress|& C:\Python315\python.exe "$PSScriptRoot\host_observer.py";if($LASTEXITCODE){throw 'Host observer failed'}}finally{$credentials.Clear();$c=$null}
$data=Get-Content "$PSScriptRoot\observations.local.json" -Raw|ConvertFrom-Json
$data.observedUtc=[DateTime]::UtcNow.ToString('o')
$json=$data|ConvertTo-Json -Depth 7 -Compress
$c=& $vault -Name DOMAINADMIN
Invoke-Command -ComputerName SKYGRID-UTIL01.ad.skygridlab.com -Credential $c -ArgumentList $json -ScriptBlock {param($json)$p='C:\ProgramData\SkyGrid\Monitoring\push-observations.json';[IO.File]::WriteAllText("$p.new",$json,[Text.UTF8Encoding]::new($false));Move-Item -LiteralPath "$p.new" -Destination $p -Force}
'Extended observer published '+@($data.alerts).Count+' current issues'

