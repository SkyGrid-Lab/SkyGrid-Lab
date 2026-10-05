$ErrorActionPreference='Stop'
Import-Module ActiveDirectory
Import-Module GroupPolicy
$credential=[PSCredential]::new('SECRETUSER',(ConvertTo-SecureString 'SECRETPASSWORD' -AsPlainText -Force))
$computers=Get-ADComputer -Filter {Enabled -eq $true} -Properties DNSHostName,OperatingSystem | Where-Object DNSHostName
$results=@()
$package='C:\Windows\Temp\SkyGrid-BrandingRefresh.zip'
Compress-Archive -Path 'C:\Windows\SYSVOL\sysvol\ad.skygridlab.com\scripts\SkyGrid\*' -DestinationPath $package -Force
$packageBytes=[IO.File]::ReadAllBytes($package)
foreach($computer in $computers){
 try{
  $result=Invoke-Command -ComputerName $computer.DNSHostName -Credential $credential -ArgumentList (,$packageBytes) -SessionOption (New-PSSessionOption -OpenTimeout 10000 -OperationTimeout 120000) -ScriptBlock {
   param([byte[]]$packageBytes)
   $ErrorActionPreference='Stop'
   $stage='C:\ProgramData\SkyGrid\DesktopSource'
   New-Item -ItemType Directory -Path $stage -Force | Out-Null
   [IO.File]::WriteAllBytes("$stage\Branding.zip",$packageBytes)
   Expand-Archive -Path "$stage\Branding.zip" -DestinationPath $stage -Force
   & powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$stage\Sync-SkyGridDesktop.ps1" -source $stage | Out-Null
   if($LASTEXITCODE){throw 'Local desktop sync failed'}
   & gpupdate.exe /target:computer /force /wait:60 | Out-Null
   & powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$stage\Refresh-SkyGridDesktop.ps1" | Out-Null
   if($LASTEXITCODE){throw 'Active desktop refresh failed'}
   Start-Sleep -Seconds 5
   [pscustomobject]@{Computer=$env:COMPUTERNAME;CachePresent=(Test-Path C:\ProgramData\SkyGrid\Desktop\Rainmeter\Rainmeter.exe);LockScreen=(Get-ItemProperty HKLM:\Software\Policies\Microsoft\Windows\Personalization).LockScreenImage;Tasks=@(Get-ScheduledTask -TaskName 'SkyGrid Desktop Apply *' -ErrorAction SilentlyContinue | ForEach-Object {$info=$_|Get-ScheduledTaskInfo;@{Name=$_.TaskName;State=[string]$_.State;LastResult=$info.LastTaskResult}});RainmeterSessions=@(Get-Process Rainmeter -ErrorAction SilentlyContinue | Select-Object SessionId,Id)}
  }
  $results+=@{Computer=$computer.Name;Applied=$true;Details=$result}
 }catch{
  $scheduled=$false
  try{Invoke-GPUpdate -Computer $computer.DNSHostName -Target Computer -RandomDelayInMinutes 0 -Force -ErrorAction Stop | Out-Null;$scheduled=$true}catch{}
  $results+=@{Computer=$computer.Name;Applied=$false;RefreshScheduled=$scheduled;Error=$_.Exception.Message}
 }
}
$results|ConvertTo-Json -Depth 8
