Import-Module GroupPolicy
Get-GPRegistryValue -Name 'SkyGrid - Role-Based Desktop Branding' -Key 'HKLM\Software\Policies\Microsoft\Windows\System' | Select-Object ValueName,Value | ConvertTo-Json -Depth 4
(Get-ADObject 'CN={3345FBCB-7F17-429A-8508-7570B9E24189},CN=Policies,CN=System,DC=ad,DC=skygridlab,DC=com' -Properties gPCMachineExtensionNames).gPCMachineExtensionNames
