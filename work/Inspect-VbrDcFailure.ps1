Get-ChildItem C:\ProgramData\Veeam\Backup -Directory | Select-Object Name | ConvertTo-Json
Get-ChildItem C:\ProgramData\Veeam\Backup -Recurse -File -Filter '*DC01*' | ForEach-Object {Write-Output $_.FullName;Select-String -Path $_.FullName -Pattern 'not allowed' -Context 3,5 | Select-Object -Last 2 | ForEach-Object {$_.ToString()}}
