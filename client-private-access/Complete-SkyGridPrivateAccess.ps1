$ErrorActionPreference='Stop'
$log='C:\Users\hunte\.codex\private\skygrid-wireguard\cutover-result.json'
$prior=(Get-Service ZeroTierOneService).StartType.ToString()
try{
 if((Get-Service 'WireGuardTunnel$SkyGridLab').Status -ne 'Running'){throw 'WireGuard is not running'}
 Stop-Service ZeroTierOneService
 Start-Sleep 3
 foreach($target in @(@('192.168.1.135',443),@('192.168.1.156',3389),@('192.168.1.155',22))){
  $client=[Net.Sockets.TcpClient]::new();try{$task=$client.ConnectAsync($target[0],[int]$target[1]);if(-not $task.Wait(10000) -or -not $client.Connected){throw "Private access check failed: $($target[0])"}}finally{$client.Dispose()}
 }
 Set-Service ZeroTierOneService -StartupType Disabled
 @{result='Success';zeroTier='Stopped and disabled on this laptop only';wireGuard='Running';priorZeroTierStart=$prior;time=(Get-Date).ToString('o')}|ConvertTo-Json|Set-Content $log
}catch{
 Set-Service ZeroTierOneService -StartupType $prior
 Start-Service ZeroTierOneService
 @{result='Rolled back';error=$_.Exception.Message;time=(Get-Date).ToString('o')}|ConvertTo-Json|Set-Content $log;exit 1
}
