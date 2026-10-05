$ProgressPreference='SilentlyContinue'
$ErrorActionPreference='Stop'
. "$env:ExchangeInstallPath\bin\RemoteExchange.ps1"
Connect-ExchangeServer -auto -ClientApplication:ManagementShell
$mailbox=Get-Mailbox -Identity hunter.adams@skygridlab.com
$user=Get-User $mailbox.Identity
$cas=Get-CASMailbox $mailbox.Identity
@{Mailbox=$mailbox.PrimarySmtpAddress.ToString();Aliases=@($mailbox.EmailAddresses|ForEach-Object ToString);UserPrincipalName=$user.UserPrincipalName;SamAccountName=$user.SamAccountName;ActiveSyncEnabled=$cas.ActiveSyncEnabled;ActiveSyncBlockedDeviceIDs=$cas.ActiveSyncBlockedDeviceIDs;VirtualDirectories=@(Get-ActiveSyncVirtualDirectory | Select-Object Identity,ExternalUrl,BasicAuthEnabled,WindowsAuthEnabled);MobilePolicy=(Get-MobileDeviceMailboxPolicy | Select-Object Name,IsDefault,AllowNonProvisionableDevices)}|ConvertTo-Json -Depth 5
