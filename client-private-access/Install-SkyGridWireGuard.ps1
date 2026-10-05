$ErrorActionPreference='Stop'
$ProgressPreference='SilentlyContinue'
$log='C:\Users\hunte\.codex\private\skygrid-wireguard\install-result.json'
try{
 $msi='C:\Users\hunte\Documents\Codex\2026-09-27\i-n\work\wireguard-amd64-1.1.1.msi'
 $sig=Get-AuthenticodeSignature $msi
 if($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'WireGuard LLC'){throw 'Installer signature validation failed'}
 if(-not(Test-Path 'C:\Program Files\WireGuard\wireguard.exe')){
  $p=Start-Process msiexec.exe -ArgumentList @('/i',('"'+$msi+'"'),'/qn','/norestart') -Wait -PassThru -WindowStyle Hidden
  if($p.ExitCode -notin @(0,3010)){throw "WireGuard installer exit $($p.ExitCode)"}
 }
 $root='C:\ProgramData\SkyGrid\WireGuard'
 New-Item -ItemType Directory -Path $root -Force|Out-Null
 icacls.exe $root /inheritance:r /grant:r '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-544:(OI)(CI)F'|Out-Null
 Copy-Item 'C:\Users\hunte\.codex\private\skygrid-wireguard\SkyGridLab.conf' "$root\SkyGridLab.conf" -Force
 if(-not(Get-Service 'WireGuardTunnel$SkyGridLab' -ErrorAction SilentlyContinue)){
  $p=Start-Process 'C:\Program Files\WireGuard\wireguard.exe' -ArgumentList @('/installtunnelservice',"$root\SkyGridLab.conf") -PassThru -Wait -WindowStyle Hidden
  if($p.ExitCode){throw 'WireGuard tunnel service installation failed'}
 }
 Start-Service 'WireGuardTunnel$SkyGridLab'
 Start-Sleep 4
 @{result='Success';service=(Get-Service 'WireGuardTunnel$SkyGridLab').Status.ToString();time=(Get-Date).ToString('o')}|ConvertTo-Json|Set-Content $log
}catch{ @{result='Failed';error=$_.Exception.Message;time=(Get-Date).ToString('o')}|ConvertTo-Json|Set-Content $log;exit 1 }
