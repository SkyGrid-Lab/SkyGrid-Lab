$ErrorActionPreference='Stop'
$root='C:\ProgramData\SkyGrid\Monitoring'
$path=Join-Path $root 'SkyGrid-MonitorServer.ps1'
$backup='C:\ProgramData\SkyGrid\Maintenance\NetworkMap-20261116'
$s=[IO.File]::ReadAllText($path)
$pattern='(?ms)^   # SkyGrid network map:.*?^   }\r?\n'
$m=[regex]::Matches($s,$pattern)
if($m.Count -eq 1){
 Copy-Item -LiteralPath $path -Destination "$backup\SkyGrid-MonitorServer.before-retirement.ps1" -Force
 $candidate=[regex]::Replace($s,$pattern,'')
 $errors=$null;$tokens=$null;[void][Management.Automation.Language.Parser]::ParseInput($candidate,[ref]$tokens,[ref]$errors)
 if($errors.Count){throw 'Parser failure'}
 Stop-ScheduledTask -TaskName 'SkyGrid Monitoring API'
 Start-Sleep -Seconds 2
 [IO.File]::WriteAllText($path,$candidate,[Text.UTF8Encoding]::new($false))
 Start-ScheduledTask -TaskName 'SkyGrid Monitoring API'
 Start-Sleep -Seconds 3
}elseif($m.Count -ne 0){throw 'Unexpected branch count'}
if(Test-Path "$root\network-map.json"){Move-Item -LiteralPath "$root\network-map.json" -Destination "$backup\network-map.retired.json" -Force}
$edgeCode=@'
from pathlib import Path
import shutil
p=Path('/srv/skygrid/telemetry/network-map')
d=Path('/var/backups/skygrid/network-map-retired-20261116')
assert p.resolve()==Path('/srv/skygrid/telemetry/network-map')
assert not p.is_symlink()
if p.exists():
 assert not d.exists(), 'Retirement destination already exists'
 shutil.move(str(p),str(d));d.chmod(0o700)
print('Atlas static directory retired to protected recovery; Caddy unchanged')
'@
$b64=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($edgeCode))
$d='C:\ProgramData\SkyGrid\Credentials\EDGE01'
& "$env:WINDIR\System32\OpenSSH\ssh.exe" -n -i "$d\id_ed25519" -o "UserKnownHostsFile=$d\known_hosts" -o StrictHostKeyChecking=yes -o IdentitiesOnly=yes -o BatchMode=yes -o ConnectTimeout=10 -o ServerAliveInterval=5 -o ServerAliveCountMax=2 skygrid-admin@129.213.59.247 "echo $b64 | base64 -d | sudo -n python3 -"
if($LASTEXITCODE -ne 0){throw 'EDGE retirement failed'}
& curl.exe --silent --show-error --fail --max-time 15 --resolve 'files.skygridlab.com:8091:192.168.1.154' 'https://files.skygridlab.com:8091/status'
if($LASTEXITCODE -ne 0){throw 'Monitoring health failed'}
Write-Output 'ATLAS_RETIRED_MONITOR_HEALTHY'
