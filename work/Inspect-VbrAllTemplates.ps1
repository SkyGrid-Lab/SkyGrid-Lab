Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -Recurse -File -Filter *.xml | Select-String -SimpleMatch '{Version}' | ForEach-Object {$_.Line.Trim()} | Sort-Object -Unique
Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -Filter '*Patch*log' | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object {Get-Content $_.FullName -Tail 6}
Get-Process HFWizard,msiexec -ErrorAction SilentlyContinue | Select-Object Id,ProcessName | ConvertTo-Json
