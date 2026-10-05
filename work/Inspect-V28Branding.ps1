$ErrorActionPreference='Continue'
Import-Module ActiveDirectory
$c=Get-ADComputer V28CM02 -Properties DNSHostName,OperatingSystem,LastLogonDate,DistinguishedName
$c | Select-Object Name,DNSHostName,OperatingSystem,LastLogonDate,DistinguishedName | ConvertTo-Json
Resolve-DnsName $c.DNSHostName -Type A | Select-Object Name,IPAddress | ConvertTo-Json
Import-Module GroupPolicy
Get-GPO -Name 'SkyGrid - Role-Based Desktop Branding' | Select-Object DisplayName,Id,GpoStatus,ComputerVersion,UserVersion | ConvertTo-Json
Invoke-Command -ComputerName $c.DNSHostName -ScriptBlock {Get-CimInstance Win32_ComputerSystem | Select-Object Name,Domain,UserName; Get-ChildItem C:\ProgramData\SkyGrid\Desktop -ErrorAction SilentlyContinue | Select-Object Name; Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Run | Select-Object *SkyGrid*} -ErrorAction Continue
