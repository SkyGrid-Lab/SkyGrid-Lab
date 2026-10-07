$ErrorActionPreference='Stop'
$vc=Import-Clixml C:/ProgramData/SkyGrid/Credentials/skygridlab-vcenter.clixml
$gc=Import-Clixml C:/ProgramData/SkyGrid/Credentials/skygridlab-vbr01-local.clixml
$keyPath='C:\ProgramData\SkyGrid\Credentials\skygridlab-veeam-config-encryption.clixml'
if(!(Test-Path $keyPath)){$bytes=New-Object byte[] 48;[Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes);$secure=ConvertTo-SecureString ([Convert]::ToBase64String($bytes)) -AsPlainText -Force;[PSCredential]::new('Veeam configuration backup',$secure)|Export-Clixml $keyPath}
$key=Import-Clixml $keyPath
$env:GOVC_URL='https://192.168.1.135';$env:GOVC_USERNAME=$vc.UserName;$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password;$env:GOVC_TLS_CA_CERTS=(Resolve-Path work/vcenter-leaf.pem).Path;$env:GOVC_GUEST_LOGIN=$gc.UserName+':'+$gc.GetNetworkCredential().Password
$code=@'
$ErrorActionPreference='Stop';$password=[Console]::ReadLine();Import-Module Veeam.Backup.PowerShell -DisableNameChecking;Connect-VBRServer -Server localhost
try{$key=Get-VBREncryptionKey|Where-Object Description -eq 'SkyGrid configuration recovery';if(!$key){$key=Add-VBREncryptionKey -Password (ConvertTo-SecureString $password -AsPlainText -Force) -Description 'SkyGrid configuration recovery'};$daily=New-VBRDailyOptions -Type Everyday -Period ([TimeSpan]::FromHours(3));$schedule=New-VBRConfigurationBackupScheduleOptions -Enable -Type Daily -DailyOptions $daily;Set-VBRConfigurationBackupJob -Enable -Repository (Get-VBRBackupRepository -Name 'SkyGrid vSAN Repository') -ScheduleOptions $schedule -RestorePointsToKeep 14 -EnableEncryption -EncryptionKey $key|Out-Null;Start-VBRConfigurationBackupJob;Get-VBRConfigurationBackupJob|Select-Object Enabled,NextRun,LastResult,LastState,@{n='Encrypted';e={$_.EncryptionOptions.Enabled}}|ConvertTo-Json}finally{$password=$null;Disconnect-VBRServer}
'@
$encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($code))
try{$key.GetNetworkCredential().Password | & tools/govc/govc.exe guest.run -d - -vm SKYGRID-VBR01 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe' -NoProfile -EncodedCommand $encoded;if($LASTEXITCODE){throw 'Config backup setup failed'}}finally{Remove-Item Env:GOVC_PASSWORD,Env:GOVC_GUEST_LOGIN}

