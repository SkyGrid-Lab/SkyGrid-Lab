$ErrorActionPreference='Stop'
. "$env:ExchangeInstallPath\bin\RemoteExchange.ps1"
Connect-ExchangeServer -auto -ClientApplication:ManagementShell
$full=@(Get-MailboxPermission -Identity 'support@skygridlab.com' | Where-Object {$_.User -like '*hunter.adams.da' -and $_.AccessRights -contains 'FullAccess' -and !$_.Deny})
$send=@(Get-ADPermission -Identity (Get-Mailbox 'support@skygridlab.com').DistinguishedName | Where-Object {$_.User -like '*hunter.adams.da' -and $_.ExtendedRights -contains 'Send-As' -and !$_.Deny})
if(!$full.Count){throw 'FullAccess permission missing'}
if(!$send.Count){throw 'SendAs permission missing'}
[pscustomobject]@{Mailbox='support@skygridlab.com';Member='hunter.adams.da';FullAccess=$true;SendAs=$true}|ConvertTo-Json
