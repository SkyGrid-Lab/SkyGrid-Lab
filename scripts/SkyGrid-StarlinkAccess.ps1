function Invoke-SkyGridStarlink($context,$sessionInfo){
 if($context.Request.HttpMethod -ne 'POST'){Send-Json $context 405 @{error='Method not allowed'};return}
 if($context.Request.RemoteEndPoint.Address.ToString() -ne '10.90.0.1'){Send-Json $context 403 @{error='Use the HTTPS portal'};return}
 if($sessionInfo){
  Import-Module ActiveDirectory
  $groups=@(Get-ADAccountAuthorizationGroup -Identity $sessionInfo.sid -Server 'SKYGRID-DC01.ad.skygridlab.com' -Credential $sessionInfo.credential | Where-Object {$_.SID.Value -eq 'S-1-5-21-694384734-554665418-1083876635-512'})
  if(!$groups.Count){Send-Json $context 403 @{error='Domain Admin access is required.'};return}
  $data=Read-Json $context
  $endpoint=[string]$data.endpoint;$payload=$data.payload
  if($endpoint -notin @('reboot','stow','clear-obstruction-map','set-config','handle')){Send-Json $context 400 @{error='Unsupported dish control'};return}
  if($endpoint -eq 'handle'){
   $keys=@($payload.request.PSObject.Properties.Name)
   if($keys.Count -ne 1 -or $keys[0] -notin @('dish_inhibit_gps','dish_inhibit_rf','dish_power_save','start_speedtest','report_client_speedtest')){Send-Json $context 400 @{error='Unsupported dish control command'};return}
  }
  if($data.confirmed -ne $true){Send-Json $context 400 @{error='Confirm this dish control before submitting it.'};return}
 }else{$endpoint='handle';$payload=@{request=@{get_diagnostics=@{}}}}
 try{
  $body=if($null -eq $payload){'{}'}else{$payload|ConvertTo-Json -Depth 15 -Compress}
  $response=Invoke-RestMethod -Uri ('http://10.90.0.2:8088/api/dish/'+$endpoint) -Method Post -ContentType application/json -Body $body -TimeoutSec 12
  if($sessionInfo){@{timeUtc=[DateTime]::UtcNow.ToString('o');actor=$sessionInfo.name;action=$endpoint;command=if($endpoint -eq 'handle'){$keys[0]}else{$endpoint}}|ConvertTo-Json -Compress|Add-Content "$root\starlink-audit.jsonl"}
  Send-Json $context 200 $response
 }catch{
  Send-Json $context 502 @{error='The dish could not complete this request. Check its connectivity and supported firmware features.'}
 }
}

