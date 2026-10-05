$ErrorActionPreference='Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn
Get-Recipient -ResultSize Unlimited | ForEach-Object {$_.EmailAddresses | ForEach-Object {if($_.PrefixString -eq 'smtp' -and $_.AddressString -like '*@skygridlab.com'){$_.AddressString.ToLowerInvariant()}}} | Sort-Object -Unique
