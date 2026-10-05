Get-Process -Id 5300 | Select-Object Id,MainWindowTitle,MainWindowHandle,Responding,CPU | ConvertTo-Json
Get-ChildItem C:\ProgramData\Veeam,C:\Users\Administrator\AppData\Local\Temp -Recurse -File -ErrorAction SilentlyContinue | Where-Object {$_.LastWriteTime -gt (Get-Date).AddMinutes(-20) -and $_.Extension -in '.log','.xml'} | Select-Object FullName,Length,LastWriteTime | ConvertTo-Json
