$ErrorActionPreference='Stop'
$expected='THUMBPRINT'
$client=[Net.Sockets.TcpClient]::new('192.168.1.135',443)
$ssl=[Net.Security.SslStream]::new($client.GetStream(),$false,{param($sender,$cert,$chain,$errors) $cert.GetCertHashString() -eq $expected})
try {$ssl.AuthenticateAsClient('192.168.1.135')} finally {$ssl.Dispose();$client.Dispose()}
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 if(!(Get-VBRServer -Name '192.168.1.135' -ErrorAction SilentlyContinue)){Add-VBRvCenter -Name '192.168.1.135' -User 'svc-veeam@vsphere.local' -Password 'BACKUPSECRET' -Description 'SkyGrid scoped backup account' -Force | Out-Null}
 Get-VBRServer | Select-Object Name,Type | ConvertTo-Json
} finally {Disconnect-VBRServer}
