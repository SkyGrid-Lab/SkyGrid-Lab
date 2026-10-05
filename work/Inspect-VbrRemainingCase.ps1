Get-Process HFWizard -ErrorAction SilentlyContinue | Select-Object Id,SessionId,MainWindowTitle,MainWindowHandle,CPU | ConvertTo-Json
Get-Service VeeamBackupSvc | Select-Object Status,StartType | ConvertTo-Json
Get-ChildItem 'C:\Program Files\Veeam\Backup and Replication\Backup\Packages' -Filter '*.tar.gz*' | Select-Object Name | ConvertTo-Json
