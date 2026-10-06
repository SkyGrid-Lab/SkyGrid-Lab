$ErrorActionPreference='Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn -ErrorAction SilentlyContinue
Get-OwaVirtualDirectory | Select-Object Server,InternalUrl,ExternalUrl
Get-EcpVirtualDirectory | Select-Object Server,InternalUrl,ExternalUrl
Get-WebServicesVirtualDirectory | Select-Object Server,InternalUrl,ExternalUrl
Get-ActiveSyncVirtualDirectory | Select-Object Server,InternalUrl,ExternalUrl
Get-ClientAccessService | Select-Object Name,AutoDiscoverServiceInternalUri
Get-SendConnector | Select-Object Name,Fqdn,SmartHosts
