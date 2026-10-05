$ErrorActionPreference='Stop'
hostname
Test-NetConnection 192.168.100.1 -Port 9200 -InformationLevel Quiet
Get-Service cloudflared -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path 'C:\ProgramData\SkyGrid\StarlinkTelemetry' -Force | Out-Null
