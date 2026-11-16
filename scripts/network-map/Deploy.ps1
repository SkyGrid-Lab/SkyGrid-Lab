$ErrorActionPreference='Stop'
$credential=& C:\ProgramData\SkyGrid\CredentialVault\Get-SkyGridCredential.ps1 -Name ESXI01
$guest=& C:\ProgramData\SkyGrid\CredentialVault\Get-SkyGridCredential.ps1 -Name DOMAINADMIN
@{user=$credential.UserName;password=$credential.GetNetworkCredential().Password;guestUser=$guest.UserName;guestPassword=$guest.GetNetworkCredential().Password}|ConvertTo-Json -Compress| & C:\Python315\python.exe "$PSScriptRoot\deploy.py"
if($LASTEXITCODE -ne 0){throw 'Deployment failed'}
