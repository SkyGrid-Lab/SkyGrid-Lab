$ErrorActionPreference='Stop'
Import-Module ActiveDirectory
$user=Get-ADUser -Identity '62b5d75e-0035-453f-9eab-7524ad842c58' -Server SKYGRID-DC01.ad.skygridlab.com -Properties Enabled
if($user.SamAccountName -ne 'sgtest.4328e0d0' -or $user.Enabled){throw 'Test account identity mismatch'}
Remove-ADUser -Identity $user -Server SKYGRID-DC01.ad.skygridlab.com -Confirm:$false
Write-Output 'Disabled temporary validation account removed.'
