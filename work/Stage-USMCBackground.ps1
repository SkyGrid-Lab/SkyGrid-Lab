$ErrorActionPreference = 'Stop'

$sourceRoot = 'C:\Users\hunte\Documents\Codex\2026-09-27\i-n\work'
$destination = 'C:\ProgramData\USMC\Branding'

New-Item -ItemType Directory -Path $destination -Force | Out-Null
Copy-Item -LiteralPath (Join-Path $sourceRoot 'DoD_SHB_1920x1200.jpg') -Destination $destination -Force
Copy-Item -LiteralPath (Join-Path $sourceRoot 'Apply-USMCBackground.ps1') -Destination $destination -Force

$runKey = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
New-Item -Path $runKey -Force | Out-Null
New-ItemProperty -Path $runKey -Name 'USMC Enforce Desktop Background' -PropertyType String -Value 'powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "C:\ProgramData\USMC\Branding\Apply-USMCBackground.ps1"' -Force | Out-Null

Write-Output 'Local USMC background files and logon enforcement were staged successfully.'
