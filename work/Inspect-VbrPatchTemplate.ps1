Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -Recurse -File -Include *.xml,*.config | Select-String -Pattern 'cdpproxy' -CaseSensitive:$false | Select-Object -First 10 | ForEach-Object {$_.Line}
