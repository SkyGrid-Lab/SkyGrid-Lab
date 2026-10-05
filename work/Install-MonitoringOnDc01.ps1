$ErrorActionPreference='Stop'
$target='SKYGRID-DC01.ad.skygridlab.com'
Copy-Item 'C:\Windows\Temp\SkyGrid-Monitoring.zip' "\\$target\c$\Windows\Temp\SkyGrid-Monitoring.zip" -Force
Copy-Item 'C:\Windows\Temp\SkyGrid-ServiceAction.ps1' 'C:\Windows\Temp\monitor-dc01-bootstrap.ps1' -Force
# The installer is already in the monitoring package; run it remotely after extracting the package.
Invoke-Command -ComputerName $target -ScriptBlock {
 New-Item -ItemType Directory -Path 'C:\ProgramData\SkyGrid\Monitoring' -Force | Out-Null
 Expand-Archive 'C:\Windows\Temp\SkyGrid-Monitoring.zip' -DestinationPath 'C:\ProgramData\SkyGrid\Monitoring' -Force
 & 'C:\ProgramData\SkyGrid\Monitoring\Install-SkyGridMonitoring.ps1'
}
