Get-Content C:\ProgramData\SkyGrid\VeeamSetup\install-result.json -ErrorAction SilentlyContinue
Get-Content C:\ProgramData\SkyGrid\veeam-install.stderr.log -Tail 15
Get-ChildItem C:\ProgramData\SkyGrid\VeeamSetup\logs\UnattendedInstallationResult* | ForEach-Object {Get-Content $_.FullName}
Get-ChildItem C:\ProgramData\SkyGrid\VeeamSetup\logs\SuiteEngine* | ForEach-Object {Get-Content $_.FullName -Tail 25}
