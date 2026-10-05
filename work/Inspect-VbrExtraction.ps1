Get-CimInstance Win32_Process | Where-Object {$_.Name -match 'tar|veeam.silent|msiexec'} | Select-Object ProcessId,Name,CommandLine | ConvertTo-Json
Get-ChildItem C:\ProgramData\SkyGrid\VeeamSetup\media -Recurse -File | Measure-Object Length -Sum | Select-Object Count,Sum | ConvertTo-Json
Get-ChildItem C:\ProgramData\SkyGrid\VeeamSetup\logs -ErrorAction SilentlyContinue | Select-Object Name,Length | ConvertTo-Json
