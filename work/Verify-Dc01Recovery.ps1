$ErrorActionPreference='Stop'
Get-Service NTDS,DNS,Netlogon,VMTools | Select Name,Status | ConvertTo-Json
repadmin /showrepl /errorsonly
