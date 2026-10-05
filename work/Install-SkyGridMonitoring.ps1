param([switch]$Server)
$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\Monitoring'
New-Item -ItemType Directory -Path $root -Force | Out-Null
Expand-Archive 'C:\Windows\Temp\SkyGrid-Monitoring.zip' -DestinationPath $root -Force
icacls.exe $root /inheritance:r /grant:r '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-544:(OI)(CI)F' | Out-Null
$config=Get-Content "$root\shared.json" -Raw | ConvertFrom-Json
$role=switch -Regex ($env:COMPUTERNAME){'-DC'{'Directory'};'-EX'{'Exchange'};'-UTIL'{'Storage'}}
@{token=$config.token;role=$role;endpoint='https://files.skygridlab.com:8091'}|ConvertTo-Json|Set-Content "$root\agent.json"
if($env:COMPUTERNAME -eq 'SKYGRID-UTIL01'){
 $cert=Get-ChildItem Cert:\LocalMachine\My | Where-Object {$_.Subject -match 'files.skygridlab.com' -and $_.HasPrivateKey} | Sort-Object NotAfter -Descending | Select-Object -First 1
 if(-not $cert){throw 'No file-service TLS certificate found'}
 netsh.exe http add sslcert ipport=0.0.0.0:8091 certhash=$($cert.Thumbprint) appid='{D15B795E-8E33-4A0D-912F-E510F55595F0}' certstorename=MY | Out-Null
 Set-Content "$root\tls-thumbprint.txt" $cert.Thumbprint
 @{token=$config.token}|ConvertTo-Json|Set-Content "$root\server.json"
 $action=New-ScheduledTaskAction -Execute powershell.exe -Argument '-NoProfile -ExecutionPolicy Bypass -File C:\ProgramData\SkyGrid\Monitoring\SkyGrid-MonitorServer.ps1'
 $settings=New-ScheduledTaskSettingsSet -ExecutionTimeLimit ([TimeSpan]::Zero) -RestartCount 10 -RestartInterval (New-TimeSpan -Minutes 1) -StartWhenAvailable -MultipleInstances IgnoreNew
 Register-ScheduledTask -TaskName 'SkyGrid Monitoring API' -Action $action -Trigger (New-ScheduledTaskTrigger -AtStartup) -Settings $settings -User SYSTEM -RunLevel Highest -Force | Out-Null
 if(-not(Get-NetFirewallRule -Name SkyGridMonitoringAPI -ErrorAction SilentlyContinue)){New-NetFirewallRule -Name SkyGridMonitoringAPI -DisplayName 'SkyGrid monitoring agents and edge' -Direction Inbound -Protocol TCP -LocalPort 8091 -RemoteAddress @('192.168.1.150','192.168.1.151','192.168.1.152','192.168.1.153','192.168.1.154','10.90.0.1') -Action Allow -Profile Any | Out-Null}
 Start-ScheduledTask 'SkyGrid Monitoring API';Start-Sleep 3
}
$agentAction=New-ScheduledTaskAction -Execute powershell.exe -Argument '-NoProfile -ExecutionPolicy Bypass -File C:\ProgramData\SkyGrid\Monitoring\SkyGrid-MonitorAgent.ps1'
$trigger=New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 1)
Register-ScheduledTask -TaskName 'SkyGrid Monitoring Agent' -Action $agentAction -Trigger $trigger -Settings (New-ScheduledTaskSettingsSet -ExecutionTimeLimit (New-TimeSpan -Minutes 1) -StartWhenAvailable -MultipleInstances IgnoreNew) -User SYSTEM -RunLevel Highest -Force | Out-Null
Start-ScheduledTask 'SkyGrid Monitoring Agent'
Remove-Item "$root\shared.json" -Force
Write-Output ($env:COMPUTERNAME+' monitoring installed')
