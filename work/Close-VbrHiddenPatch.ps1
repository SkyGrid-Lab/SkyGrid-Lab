$ErrorActionPreference='Stop'
if(Get-Process msiexec -ErrorAction SilentlyContinue){throw 'Installer active; will not stop'}
$child=Get-CimInstance Win32_Process -Filter 'ProcessId=9940'
$parent=Get-CimInstance Win32_Process -Filter 'ProcessId=8040'
if($child.Name -ne 'HFWizard.exe' -or $child.SessionId -ne 0 -or $child.ParentProcessId -ne 8040){throw 'Unexpected wizard state'}
if($parent.SessionId -ne 0 -or $parent.Name -notmatch '4854_patch'){throw 'Unexpected patch state'}
Stop-Process -Id 9940 -Force
Stop-Process -Id 8040 -Force -ErrorAction SilentlyContinue
Write-Output 'Only background-session patch wizard closed; ready for interactive launch'
