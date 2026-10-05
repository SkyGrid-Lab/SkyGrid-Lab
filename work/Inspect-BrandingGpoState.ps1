Import-Module GroupPolicy
$g=Get-GPO -Name 'SkyGrid - Role-Based Desktop Branding'
[pscustomobject]@{Name=$g.DisplayName;Status=[string]$g.GpoStatus;ComputerEnabled=$g.Computer.Enabled;UserEnabled=$g.User.Enabled;WmiFilter=$g.WmiFilter.Name} | ConvertTo-Json
Get-GPInheritance -Target 'DC=ad,DC=skygridlab,DC=com' | Select-Object -ExpandProperty GpoLinks | Select-Object DisplayName,Enabled,Enforced | ConvertTo-Json
Get-GPOReport -Name $g.DisplayName -ReportType Xml -Path C:\Windows\Temp\SkyGridBrandingCurrent.xml
