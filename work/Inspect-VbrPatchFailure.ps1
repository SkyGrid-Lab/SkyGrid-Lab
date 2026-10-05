$p=Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -Filter '*Patch*log' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
Select-String -Path $p.FullName -Pattern 'error|exception|failed' -Context 2,3 | Select-Object -Last 6 | ForEach-Object {$_.ToString()}
