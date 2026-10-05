$ErrorActionPreference='Stop'
$tokens=$null;$parseErrors=$null
[Management.Automation.Language.Parser]::ParseFile('C:\ProgramData\SkyGrid\Monitoring\SkyGrid-DirectoryAccounts.ps1',[ref]$tokens,[ref]$parseErrors)|Out-Null
if($parseErrors){throw 'Directory helper syntax failed'}
Stop-ScheduledTask 'SkyGrid Monitoring API'
Start-Sleep 1
Start-ScheduledTask 'SkyGrid Monitoring API'
Start-Sleep 2
Start-ScheduledTask 'SkyGrid Monitoring Agent'
Write-Output 'Account endpoint enabled with existing Domain Admin authorization.'
