$ErrorActionPreference='Stop'
$credentialPath='C:\ProgramData\SkyGrid\Migration\target-credential.clixml'
$credential=Import-Clixml $credentialPath
Remove-Item -LiteralPath $credentialPath
New-PSDrive -Name SkyGridMigrationTarget -PSProvider FileSystem -Root '\\192.168.1.108\F$' -Credential $credential | Out-Null
& 'C:\ProgramData\SkyGrid\Migration\Copy-SkyGridMigrationBackups.ps1' -SourceRoot 'R:\Backups'
