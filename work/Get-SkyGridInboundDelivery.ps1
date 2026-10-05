$ErrorActionPreference='Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn
foreach($server in 'SKYGRID-EX01','SKYGRID-EX02'){
 Get-MessageTrackingLog -Server $server -Start (Get-Date).AddMinutes(-30) -Recipients hunter.adams@skygridlab.com -ResultSize 50 | Select-Object Timestamp,ServerHostname,EventId,Source,MessageSubject,Recipients,RecipientStatus | Format-List
 Get-Queue -Server $server | Where-Object MessageCount -gt 0 | Select-Object Identity,Status,MessageCount,LastError | Format-List
}
