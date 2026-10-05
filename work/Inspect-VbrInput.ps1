$ErrorActionPreference='Stop'
Get-CimInstance Win32_PointingDevice | Select-Object Name,Status,PNPDeviceID | ConvertTo-Json
Get-Service VMTools | Select-Object Name,Status | ConvertTo-Json
Get-PnpDevice -Class Mouse -ErrorAction SilentlyContinue | Select-Object FriendlyName,Status,InstanceId | ConvertTo-Json
