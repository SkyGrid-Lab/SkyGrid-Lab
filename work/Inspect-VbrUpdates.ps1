Get-ChildItem C:\ProgramData\SkyGrid\VeeamSetup\media\updates -Recurse -File | Select-Object FullName,Length | ConvertTo-Json
Get-ChildItem C:\ProgramData\Veeam\Setup\Temp -Filter 'SuiteEngine*' | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | ForEach-Object {Get-Content $_.FullName -Tail 8}
