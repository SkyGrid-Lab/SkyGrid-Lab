$ErrorActionPreference='Stop'
$log='C:\Users\hunte\.codex\private\skygrid-wireguard\cutover-result.json'
try{
 $service=Get-CimInstance Win32_Service -Filter "Name='ZeroTierOneService'"
 if((Get-Service 'WireGuardTunnel$SkyGridLab').Status -ne 'Running'){throw 'Private WireGuard tunnel is not running'}
 Set-Service ZeroTierOneService -StartupType Disabled
 if($service.ProcessId -gt 0){
  $p=Get-Process -Id $service.ProcessId -ErrorAction Stop
  if($p.ProcessName -ne 'zerotier-one_x64'){throw 'ZeroTier process identity did not match'}
  Stop-Process -Id $service.ProcessId -Force
 }
 foreach($store in 'ActiveStore','PersistentStore'){
  Get-NetRoute -AddressFamily IPv4 -DestinationPrefix '192.168.1.135/32' -PolicyStore $store -ErrorAction SilentlyContinue | Where-Object NextHop -eq '10.147.17.251' | Remove-NetRoute -Confirm:$false
 }
 Start-Sleep 3
 foreach($target in @(@('192.168.1.135',443),@('192.168.1.156',3389),@('192.168.1.155',22))){
  $c=[Net.Sockets.TcpClient]::new();try{$t=$c.ConnectAsync($target[0],[int]$target[1]);if(-not $t.Wait(10000) -or -not $c.Connected){throw "Private connection failed: $($target[0])"}}finally{$c.Dispose()}
 }
 @{result='Success';zeroTier=(Get-Service ZeroTierOneService).Status.ToString();zeroTierStart=(Get-Service ZeroTierOneService).StartType.ToString();wireGuard=(Get-Service 'WireGuardTunnel$SkyGridLab').Status.ToString();time=(Get-Date).ToString('o')}|ConvertTo-Json|Set-Content $log
}catch{Set-Service ZeroTierOneService -StartupType Automatic;Start-Service ZeroTierOneService;@{result='Rolled back';error=$_.Exception.Message;time=(Get-Date).ToString('o')}|ConvertTo-Json|Set-Content $log;exit 1}
