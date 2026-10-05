$ErrorActionPreference='Stop'
if($env:COMPUTERNAME -ne 'SKYGRID-VBR01'){throw 'Wrong target'}
New-Item -ItemType Directory C:\ProgramData\SkyGrid -Force | Out-Null
& icacls.exe C:\ProgramData\SkyGrid /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'BUILTIN\Administrators:(OI)(CI)F' | Out-Null
if($LASTEXITCODE){throw 'ACL failed'}
Get-Service VMTools | Select-Object Name,Status
