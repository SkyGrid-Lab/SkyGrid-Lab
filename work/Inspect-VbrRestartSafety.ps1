Get-Process msiexec,veeam.silent.install -ErrorAction SilentlyContinue | Select-Object Id,ProcessName | ConvertTo-Json
Get-CimInstance Win32_OperatingSystem | Select-Object LastBootUpTime,FreePhysicalMemory | ConvertTo-Json
Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending','HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired' -ErrorAction SilentlyContinue | Select-Object PSPath | ConvertTo-Json
