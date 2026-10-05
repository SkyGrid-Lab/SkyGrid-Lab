$ErrorActionPreference='Stop'
if($env:COMPUTERNAME -ne 'SKYGRID-VBR01'){throw 'Wrong VM'}
if(Get-Process msiexec,veeam.silent.install -ErrorAction SilentlyContinue){throw 'Installation active; will not reboot'}
Get-Process setup,veeam.setup.wizard -ErrorAction SilentlyContinue | Stop-Process -Force
shutdown.exe /r /t 30 /d p:2:4 /c "SkyGrid: complete pending Windows updates before Veeam setup"
