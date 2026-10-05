Get-Process setup,veeam.setup.wizard -ErrorAction SilentlyContinue | Select-Object Id,CPU,MainWindowHandle,MainWindowTitle | ConvertTo-Json
Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -File | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object {Get-Content $_.FullName -Tail 15}
Get-Service Winmgmt,msiserver,LanmanServer | Select-Object Name,Status | ConvertTo-Json
