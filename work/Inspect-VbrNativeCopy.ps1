Get-CimInstance Win32_Process -Filter "Name='curl.exe'" | Select-Object ProcessId,CommandLine | ConvertTo-Json
Get-NetAdapterStatistics | Select-Object Name,ReceivedBytes,SentBytes | ConvertTo-Json
Get-Content C:\ProgramData\SkyGrid\veeam-install.stderr.log -Tail 8
Get-Item C:\ProgramData\SkyGrid\VeeamSetup\Veeam.tar | Select-Object Length,LastWriteTime | ConvertTo-Json
