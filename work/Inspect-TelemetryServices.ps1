$ErrorActionPreference='Continue'
Get-NetTCPConnection -State Listen | Where-Object {$_.LocalPort -in @(8088,8091)} | Format-List LocalAddress,LocalPort,OwningProcess
Get-Service | Where-Object {$_.Name -match 'Starlink|Telemetry|Nexus'} | Format-List Name,Status
Get-ScheduledTask | Where-Object {$_.TaskName -match 'Starlink|Telemetry'} | Format-List TaskName,State,Actions
Get-ChildItem C:\ProgramData -Directory | Where-Object {$_.Name -match 'Starlink|Telemetry'} | Select-Object FullName | Format-List
