Get-NetTCPConnection -OwningProcess 5300 -ErrorAction SilentlyContinue | Select-Object State,RemoteAddress,RemotePort | ConvertTo-Json
Get-Process -Id 5300 | Select-Object StartTime,Handles,WorkingSet64,Threads | Format-List
Get-ChildItem C:\ProgramData\SkyGrid\VeeamSetup\media\setup -File | Select-Object Name,Length | ConvertTo-Json
