$ErrorActionPreference='Stop'
$service=Get-Service VMTools
$file=Get-Item 'C:\Program Files\VMware\VMware Tools\vmtoolsd.exe'
[pscustomobject]@{Service=$service.Name;Status=[string]$service.Status;StartType=[string]$service.StartType;ProductVersion=$file.VersionInfo.ProductVersion;FileVersion=$file.VersionInfo.FileVersion} | ConvertTo-Json
