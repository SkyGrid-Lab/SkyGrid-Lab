function Invoke-SkyGridDirectoryAccount($context,$sessionInfo){
 Import-Module ActiveDirectory
 $primary='SKYGRID-DC01.ad.skygridlab.com';$secondary='SKYGRID-DC02.ad.skygridlab.com'
 $credential=$sessionInfo.credential
 $authorized=@(Get-ADAccountAuthorizationGroup -Identity $sessionInfo.sid -Server $primary -Credential $credential | Where-Object {$_.SID.Value -eq 'S-1-5-21-694384734-554665418-1083876635-512'})
 if(-not $authorized.Count){Send-Json $context 403 @{error='Domain Admin access is required.'};return}
 if($context.Request.HttpMethod -eq 'POST'){
  $data=Read-Json $context
  $username=([string]$data.username).Trim().ToLowerInvariant();$first=([string]$data.firstName).Trim();$last=([string]$data.lastName).Trim()
  if($username -notmatch '^[a-z0-9][a-z0-9._-]{0,19}$' -or !$first -or !$last -or $first.Length -gt 64 -or $last.Length -gt 64 -or ([string]$data.password).Length -gt 256 -or ([string]$data.password).Length -lt 1){Send-Json $context 400 @{error='Enter first and last names, a valid username (up to 20 characters), and an initial password.'};return}
  if(Get-ADUser -Filter "SamAccountName -eq '$username' -or UserPrincipalName -eq '$username@skygridlab.com'" -Server $primary -Credential $credential){Send-Json $context 409 @{error='That username or sign-in address already exists.'};return}
  $password=ConvertTo-SecureString ([string]$data.password) -AsPlainText -Force;$data.password=$null
  try{
   $user=New-ADUser -Name $username -DisplayName "$first $last" -GivenName $first -Surname $last -SamAccountName $username -UserPrincipalName "$username@skygridlab.com" -Path 'CN=Users,DC=ad,DC=skygridlab,DC=com' -AccountPassword $password -Enabled ([bool]$data.enabled) -ChangePasswordAtLogon ([bool]$data.changePassword) -Server $primary -Credential $credential -PassThru
  }catch{
   $partial=Get-ADUser -Filter "SamAccountName -eq '$username'" -Server $primary -Credential $credential
   if($partial){Send-Json $context 409 @{error='The account exists, but password or activation did not complete. Review it in Active Directory before retrying.';id=$partial.ObjectGUID.ToString()}}
   else{Send-Json $context 400 @{error='Account creation failed. Check the domain password policy and your directory permissions.'}}
   return
  }finally{$password=$null}
  @{timeUtc=[DateTime]::UtcNow.ToString('o');actor=$sessionInfo.name;action='create-user';username=$username;id=$user.ObjectGUID.ToString()} | ConvertTo-Json -Compress | Add-Content "$root\directory-audit.jsonl"
 }elseif($context.Request.HttpMethod -eq 'GET'){
  $guid=[Guid]::Empty
  if(-not [Guid]::TryParse($context.Request.QueryString['id'],[ref]$guid)){Send-Json $context 400 @{error='A valid account ID is required.'};return}
  try{$user=Get-ADUser -Identity $guid -Properties Enabled,UserPrincipalName -Server $primary -Credential $credential}catch [Microsoft.ActiveDirectory.Management.ADIdentityNotFoundException]{Send-Json $context 404 @{error='Account not found on DC01.'};return}
 }else{Send-Json $context 405 @{error='Method not allowed'};return}
 $replicated=$false;$replicationState='Waiting for DC02'
 $user=Get-ADUser -Identity $user.ObjectGUID -Properties Enabled,UserPrincipalName -Server $primary -Credential $credential
 try{$copy=Get-ADUser -Identity $user.ObjectGUID -Properties Enabled,UserPrincipalName -Server $secondary -Credential $credential -ErrorAction Stop;$replicated=($copy.ObjectGUID -eq $user.ObjectGUID -and $copy.Enabled -eq $user.Enabled -and $copy.UserPrincipalName -eq $user.UserPrincipalName);if($replicated){$replicationState='Confirmed on DC01 and DC02'}}catch{$replicationState='DC02 has not confirmed this account yet. Retry the replication check shortly.'}
 Send-Json $context 200 @{id=$user.ObjectGUID.ToString();username=$user.SamAccountName;signIn="$($user.SamAccountName)@skygridlab.com";replicated=$replicated;replicationState=$replicationState;message='Standard AD account. Exchange mailbox creation is separate.'}
}
