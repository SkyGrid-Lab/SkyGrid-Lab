$ErrorActionPreference='Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn
Get-Recipient -Filter "EmailAddresses -eq 'smtp:hunter.adams.da@skygridlab.com'" | Select-Object Name,RecipientTypeDetails,PrimarySmtpAddress
