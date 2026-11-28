param([Parameter(Mandatory=$true)][ValidateSet('ESXI01','APP01','GAME01','TWITCH01','CA01','DOMAINADMIN')][string]$Name)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Security
$bytes=[Security.Cryptography.ProtectedData]::Unprotect([IO.File]::ReadAllBytes('C:\ProgramData\SkyGrid\Credentials\PushObserver\credentials.dpapi'),$null,[Security.Cryptography.DataProtectionScope]::LocalMachine)
try{$data=[Text.Encoding]::UTF8.GetString($bytes)|ConvertFrom-Json;$record=$data.$Name;[PSCredential]::new($record.user,(ConvertTo-SecureString $record.password -AsPlainText -Force))}finally{[Array]::Clear($bytes,0,$bytes.Length);$data=$null;$record=$null}

