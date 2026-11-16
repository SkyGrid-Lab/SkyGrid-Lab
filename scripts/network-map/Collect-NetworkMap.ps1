$ErrorActionPreference='Stop'
$root=$PSScriptRoot
$vault='C:\ProgramData\SkyGrid\CredentialVault\Get-SkyGridCredential.ps1'
$credentials=@{}
foreach($name in @('ESXI01','APP01','GAME01','TWITCH01','CA01','DOMAINADMIN')){
 $credential=& $vault -Name $name
 $credentials[$name]=@{user=$credential.UserName;password=$credential.GetNetworkCredential().Password}
}
try {
 $credentials | ConvertTo-Json -Compress | & C:\Python315\python.exe "$root\collect.py"
 if($LASTEXITCODE -ne 0){throw 'Network inventory collection failed'}
} finally {$credentials.Clear();$credential=$null}
