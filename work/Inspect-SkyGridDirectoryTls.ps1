$ErrorActionPreference='Stop'
foreach($computer in 'SKYGRID-DC01','SKYGRID-DC02'){
 Invoke-Command -ComputerName $computer -ScriptBlock {
  Get-ChildItem Cert:\LocalMachine\My | Select-Object Subject,Thumbprint,NotAfter,@{n='EKU';e={$_.EnhancedKeyUsageList.FriendlyName -join ','}}
  Test-NetConnection localhost -Port 636 -InformationLevel Quiet
 }
}
