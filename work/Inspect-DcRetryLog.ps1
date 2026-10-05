Get-ChildItem 'C:\ProgramData\Veeam\Backup\SkyGrid_-_Domain_Controllers' -Filter '*DC01*' | ForEach-Object {Write-Output $_.Name; Get-Content $_.FullName -Tail 30}
