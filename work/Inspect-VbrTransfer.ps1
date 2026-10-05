$record=Get-Content C:\ProgramData\SkyGrid\veeam-install-process.json | ConvertFrom-Json
Get-Process -Id $record.Pid | Select-Object Id,CPU,WorkingSet64,Responding | ConvertTo-Json
Get-NetTCPConnection -RemoteAddress 192.168.1.155 -ErrorAction SilentlyContinue | Select-Object State,OwningProcess | ConvertTo-Json
Get-Content C:\ProgramData\SkyGrid\veeam-install.stdout.log -Tail 8
Get-Content C:\ProgramData\SkyGrid\veeam-install.stderr.log -Tail 8
