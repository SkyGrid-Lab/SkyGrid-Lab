$ErrorActionPreference='Stop'
. "$env:ExchangeInstallPath\bin\RemoteExchange.ps1"
Connect-ExchangeServer -auto -ClientApplication:ManagementShell
$admin=Get-User -Identity 'hunter.adams.da'
$mailbox=Get-Mailbox -Identity 'support@skygridlab.com' -ErrorAction SilentlyContinue
if(!$mailbox){$mailbox=New-Mailbox -Shared -Name 'SkyGrid Lab Support' -DisplayName 'SkyGrid Lab Support' -Alias 'support' -PrimarySmtpAddress 'support@skygridlab.com'}
if($mailbox.RecipientTypeDetails -ne 'SharedMailbox'){throw 'Existing support address is not a shared mailbox'}
if(!(Get-MailboxPermission $mailbox.Identity -User $admin.Identity -ErrorAction SilentlyContinue | Where-Object {$_.AccessRights -contains 'FullAccess' -and !$_.Deny})){Add-MailboxPermission $mailbox.Identity -User $admin.Identity -AccessRights FullAccess -InheritanceType All -AutoMapping $true | Out-Null}
if(!(Get-ADPermission $mailbox.Identity -User $admin.Identity -ErrorAction SilentlyContinue | Where-Object {$_.ExtendedRights -contains 'Send-As' -and !$_.Deny})){Add-ADPermission $mailbox.Identity -User $admin.Identity -ExtendedRights 'Send As' | Out-Null}
Get-Mailbox $mailbox.Identity | Select-Object DisplayName,PrimarySmtpAddress,RecipientTypeDetails,Database
Get-MailboxPermission $mailbox.Identity -User $admin.Identity | Select-Object User,AccessRights,Deny
Get-ADPermission $mailbox.Identity -User $admin.Identity | Where-Object {$_.ExtendedRights -contains 'Send-As'} | Select-Object User,ExtendedRights,Deny
