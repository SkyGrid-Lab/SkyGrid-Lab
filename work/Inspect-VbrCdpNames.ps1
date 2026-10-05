Get-ChildItem 'C:\Program Files\Veeam\Backup and Replication\Backup\Packages' -Filter '*cdpproxy*' | Select-Object Name,FullName | ConvertTo-Json
Get-Content 'C:\ProgramData\SkyGrid\VeeamSetup\media\packages\veeamcdpproxy_12.3.19.tar.gz.manifest.xml' -TotalCount 25
Get-Service VeeamBackupSvc | Select-Object Name,Status,StartType | ConvertTo-Json
