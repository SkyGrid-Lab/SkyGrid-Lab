Import-Module ActiveDirectory
Get-ADUser hunter.adams.da -Properties mail,userPrincipalName | Select-Object SamAccountName,mail,userPrincipalName
Get-DnsServerResourceRecord -ZoneName 1.168.192.in-addr.arpa -Name 135 -ErrorAction SilentlyContinue | Select-Object HostName,@{n='PTR';e={$_.RecordData.PtrDomainName}}
