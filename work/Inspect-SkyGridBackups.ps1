$ErrorActionPreference='Stop'
$names='SKYGRID-DC01','SKYGRID-DC02','SKYGRID-EX01','SKYGRID-EX02','SKYGRID-UTIL01'
foreach($name in $names){
 Invoke-Command -ComputerName $name -ScriptBlock {
  [pscustomobject]@{Computer=$env:COMPUTERNAME;BackupServices=@(Get-Service | Where-Object {$_.Name -match 'veeam|backup|acronis|comet|duplicati|urbackup'} | Select-Object Name,Status);BackupTasks=@(Get-ScheduledTask | Where-Object {$_.TaskName -match 'backup|veeam|restic'} | Select-Object TaskName,State);BackupFeature=(Get-WindowsFeature Windows-Server-Backup).Installed;InstalledBackupApps=@(Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue | Where-Object {$_.DisplayName -match 'veeam|backup|acronis|comet|duplicati'} | Select-Object DisplayName,DisplayVersion)} | ConvertTo-Json -Depth 5 -Compress
 }
}
Get-NetIPAddress -AddressFamily IPv4 | Select-Object IPAddress,InterfaceAlias
Get-NetNeighbor -IPAddress 192.168.1.155 -ErrorAction SilentlyContinue
Test-Connection 192.168.1.155 -Count 2 -Quiet
