$ErrorActionPreference='Stop'
$share=Get-SmbShare -Name 'Share Drive'
$folder=Join-Path $share.Path 'Software\Veeam'
New-Item -ItemType Directory -Path $folder -Force | Out-Null
[pscustomobject]@{UNC='\\192.168.1.154\Share Drive\Software\Veeam';LocalPath=$folder} | ConvertTo-Json
