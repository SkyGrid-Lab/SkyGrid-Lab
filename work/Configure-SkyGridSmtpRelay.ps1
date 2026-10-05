$ErrorActionPreference='Stop'
$data=Unprotect-CmsMessage -Path C:\Windows\Temp\SkyGrid-Relay.cms | ConvertFrom-Json
$client=[Net.Sockets.TcpClient]::new('mail.smtp2go.com',2525)
$stream=$client.GetStream()
function Set-Wire($s){
 $script:reader=[IO.StreamReader]::new($s,[Text.Encoding]::ASCII,$false,1024,$true)
 $script:writer=[IO.StreamWriter]::new($s,[Text.Encoding]::ASCII,1024,$true)
 $script:writer.NewLine="`r`n"; $script:writer.AutoFlush=$true
}
function Read-Reply {
 do{$line=$script:reader.ReadLine();if($null -eq $line){throw 'SMTP connection closed'}}while($line.Length -gt 3 -and $line[3] -eq '-')
 return [int]$line.Substring(0,3)
}
function Command($line,$expect){$script:writer.WriteLine($line);$code=Read-Reply;if($code -ne $expect){throw "SMTP operation returned $code (expected $expect)"}}
try {
 Set-Wire $stream
 if((Read-Reply) -ne 220){throw 'SMTP greeting failed'}
 Command 'EHLO mail.skygridlab.com' 250
 Command 'STARTTLS' 220
 $reader.Dispose();$writer.Dispose()
 $tls=[Net.Security.SslStream]::new($stream,$false)
 $tls.AuthenticateAsClient('mail.smtp2go.com')
 Set-Wire $tls
 Command 'EHLO mail.skygridlab.com' 250
 Command 'AUTH LOGIN' 334
 Command ([Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($data.username))) 334
 Command ([Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($data.password))) 235
 Write-Output "SMTP2GO authentication successful with validated $($tls.SslProtocol) encryption."
 Command 'MAIL FROM:<hunter.adams@skygridlab.com>' 250
 Command 'RSET' 250
 Command 'QUIT' 221
}finally{$client.Dispose()}
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn
$connector=Get-SendConnector -Identity Internet
$backup='C:\ProgramData\SkyGrid\SMTP2GO'
New-Item -ItemType Directory -Path $backup -Force | Out-Null
if(-not (Test-Path "$backup\Internet-before.xml")){$connector | Select-Object Name,Enabled,DNSRoutingEnabled,SmartHosts,Port,SmartHostAuthMechanism,RequireTLS,TlsAuthLevel,SourceTransportServers | Export-Clixml "$backup\Internet-before.xml"}
$credential=[pscredential]::new($data.username,(ConvertTo-SecureString $data.password -AsPlainText -Force))
Set-SendConnector -Identity Internet -DNSRoutingEnabled $false -SmartHosts mail.smtp2go.com -Port 2525 -SmartHostAuthMechanism BasicAuthRequireTLS -AuthenticationCredential $credential -RequireTLS $true -IgnoreSTARTTLS $false -TlsAuthLevel DomainValidation -TlsDomain mail.smtp2go.com -SourceTransportServers SKYGRID-EX01,SKYGRID-EX02 -ProtocolLoggingLevel Verbose
$data.password=$null;$credential=$null
Get-SendConnector Internet | Select-Object Name,Enabled,DNSRoutingEnabled,SmartHosts,Port,SmartHostAuthMechanism,RequireTLS,TlsAuthLevel,TlsDomain,SourceTransportServers | Format-List
Set-Content -Path C:\Windows\Temp\SkyGrid-Relay.cms -Value 'Consumed; no credential remains in this staging file.'
