$ErrorActionPreference='Stop'
Import-Certificate -FilePath 'C:\ProgramData\SkyGrid\vcenter-vmca.der' -CertStoreLocation Cert:\LocalMachine\Root | Select-Object Subject,Thumbprint
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $vc=Get-VBRServer -Name '192.168.1.135'
 Set-VBRvCenter -Server $vc -Force | Out-Null
 Rescan-VBREntity -Entity $vc -ErrorAction Stop | Out-Null
 @{success=$true;server=$vc.Name;utc=[DateTime]::UtcNow.ToString('o')} | ConvertTo-Json | Set-Content C:\ProgramData\SkyGrid\VeeamSetup\certificate-rescan-result.json
} catch {
 @{success=$false;error=$_.Exception.Message} | ConvertTo-Json | Set-Content C:\ProgramData\SkyGrid\VeeamSetup\certificate-rescan-result.json
 throw
} finally { Disconnect-VBRServer }
