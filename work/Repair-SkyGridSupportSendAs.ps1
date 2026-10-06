$ErrorActionPreference='Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn
$m=Get-Mailbox 'support@skygridlab.com'
$u=Get-User 'hunter.adams.da'
Add-ADPermission -Identity $m.DistinguishedName -User $u.DistinguishedName -ExtendedRights 'Send As' | Format-List User,ExtendedRights,Deny
Get-ADPermission -Identity $m.DistinguishedName -User $u.DistinguishedName | Format-List User,ExtendedRights,Deny
