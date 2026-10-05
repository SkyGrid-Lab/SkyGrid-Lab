Get-Process -Id 8040 -ErrorAction SilentlyContinue | Select-Object Id,SessionId,CPU,MainWindowTitle,MainWindowHandle | ConvertTo-Json
Get-CimInstance Win32_Process | Where-Object {$_.ParentProcessId -eq 8040 -or $_.Name -match 'patch|update|veeam.setup'} | Select-Object Name,ProcessId,ParentProcessId,SessionId,CommandLine | ConvertTo-Json
Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -File | Sort-Object LastWriteTime -Descending | Select-Object -First 2 | ForEach-Object {Write-Output $_.Name;Get-Content $_.FullName -Tail 10}
