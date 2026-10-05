$ProgressPreference='SilentlyContinue'
Import-Module Veeam.Backup.PowerShell -DisableNameChecking
Connect-VBRServer -Server localhost
try {
 $s=Get-VBRBackupSession | Sort-Object CreationTime -Descending | Select-Object -First 3
 $s | Select-Object Name,@{n='State';e={[string]$_.State}},@{n='Result';e={[string]$_.Result}},CreationTime,EndTime | ConvertTo-Json
 foreach($session in $s){Get-VBRTaskSession -Session $session | Select-Object Name,@{n='Status';e={[string]$_.Status}},@{n='Reason';e={$_.Info.Reason}} | ConvertTo-Json}
} finally {Disconnect-VBRServer}

