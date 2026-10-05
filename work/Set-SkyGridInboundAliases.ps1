$ErrorActionPreference='Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn
$mailbox=Get-Mailbox hunter.adams@skygridlab.com
foreach($address in 'hunter@skygridlab.com','postmaster@skygridlab.com'){
 $owner=Get-Recipient -Filter "EmailAddresses -eq 'smtp:$address'" -ErrorAction SilentlyContinue
 if($owner -and $owner.Identity -ne $mailbox.Identity){throw "Alias already owned: $address"}
 if(-not $owner){Set-Mailbox $mailbox.Identity -EmailAddresses @{Add="smtp:$address"}}
}
Write-Output 'Existing hunter and postmaster addresses deliver to Hunter Adams mailbox.'
