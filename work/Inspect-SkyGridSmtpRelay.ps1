$ErrorActionPreference='Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn
Get-SendConnector | Select-Object Name,Enabled,DNSRoutingEnabled,SmartHosts,Port,SmartHostAuthMechanism,RequireTLS,TlsAuthLevel,SourceTransportServers | Format-List
Get-Mailbox -ResultSize Unlimited | Select-Object Name,PrimarySmtpAddress | Format-Table
Test-NetConnection mail.smtp2go.com -Port 2525 -InformationLevel Quiet
