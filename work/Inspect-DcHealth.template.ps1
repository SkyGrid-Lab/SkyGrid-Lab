$ProgressPreference='SilentlyContinue'
$ErrorActionPreference='Stop'
Import-Module ActiveDirectory
$credential=[PSCredential]::new('SECRETUSER',(ConvertTo-SecureString 'SECRETPASSWORD' -AsPlainText -Force))
Get-ADReplicationFailure -Target ad.skygridlab.com -Scope Domain | Select-Object Server,FailureCount,LastError | ConvertTo-Json
foreach($server in 'SKYGRID-DC01','SKYGRID-DC02'){
 Invoke-Command -ComputerName "$server.ad.skygridlab.com" -Credential $credential -ScriptBlock {
  @{Host=$env:COMPUTERNAME;Services=@(Get-Service NTDS,DNS,Netlogon,VMTools | Select-Object Name,Status);Boot=(Get-CimInstance Win32_OperatingSystem).LastBootUpTime;Sysvol=Test-Path C:\Windows\SYSVOL\sysvol\ad.skygridlab.com;Replication=(repadmin /showrepl /errorsonly | Out-String)}|ConvertTo-Json -Depth 5
 }
}
