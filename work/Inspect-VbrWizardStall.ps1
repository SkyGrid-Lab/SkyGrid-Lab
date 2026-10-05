Get-Process setup,veeam.setup.wizard -ErrorAction SilentlyContinue | Select-Object Id,CPU,Responding,MainWindowTitle,MainWindowHandle | ConvertTo-Json
Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -File | Sort-Object LastWriteTime -Descending | Select-Object -First 4 | ForEach-Object {Write-Output $_.FullName;Get-Content $_.FullName -Tail 35}
Get-CimInstance Win32_Process | Where-Object {$_.ParentProcessId -in 5300,9780} | Select-Object Name,ProcessId,CommandLine | ConvertTo-Json
