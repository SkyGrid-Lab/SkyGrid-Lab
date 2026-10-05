$ErrorActionPreference='Stop'
$stage='C:\ProgramData\SkyGrid\DesktopSource'
New-Item -ItemType Directory -Path $stage -Force | Out-Null
Expand-Archive -Path C:\Windows\Temp\SkyGrid-VbrBranding.zip -DestinationPath $stage -Force
& "$stage\Sync-SkyGridDesktop.ps1" -source $stage
& "$stage\Refresh-SkyGridDesktop.ps1"
Start-Sleep -Seconds 8
$sessions=@()
foreach($process in Get-Process explorer -ErrorAction SilentlyContinue){
 $owner=Invoke-CimMethod -InputObject (Get-CimInstance Win32_Process -Filter "ProcessId=$($process.Id)") -MethodName GetOwner
 $user=$owner.Domain+'\'+$owner.User
 $task=Get-ScheduledTask -TaskName ('SkyGrid Desktop Apply '+$process.SessionId) -ErrorAction SilentlyContinue
 $sessions+=@{User=$user;SessionId=$process.SessionId;TaskState=[string]$task.State;TaskResult=if($task){($task|Get-ScheduledTaskInfo).LastTaskResult}else{$null};RainmeterRunning=@(Get-Process Rainmeter -ErrorAction SilentlyContinue | Where-Object SessionId -eq $process.SessionId).Count -gt 0}
}
@{Computer=$env:COMPUTERNAME;Domain=(Get-CimInstance Win32_ComputerSystem).Domain;LockScreen=(Get-ItemProperty HKLM:\Software\Policies\Microsoft\Windows\Personalization).LockScreenImage;PersistentLogon=(Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Run).SkyGridDesktop;Sessions=$sessions}|ConvertTo-Json -Depth 6
