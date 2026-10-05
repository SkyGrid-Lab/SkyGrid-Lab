Resolve-DnsName files.skygridlab.com -Type A | Select Name,IPAddress | ConvertTo-Json
Get-DnsClientServerAddress -AddressFamily IPv4 | Select InterfaceAlias,ServerAddresses | ConvertTo-Json
