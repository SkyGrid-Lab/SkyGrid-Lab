$ErrorActionPreference = 'Continue'

$output = 'C:\Users\hunte\Documents\Codex\2026-09-27\i-n\work\background-system-result.txt'
$stage = 'C:\Users\hunte\Documents\Codex\2026-09-27\i-n\work\Stage-USMCBackground.ps1'

& $stage *> $output
"`r`n=== GPUPDATE ===" | Add-Content -LiteralPath $output
gpupdate.exe /target:computer /force 2>&1 | Add-Content -LiteralPath $output
"`r`n=== GPRESULT ===" | Add-Content -LiteralPath $output
gpresult.exe /scope computer /r 2>&1 | Add-Content -LiteralPath $output
"`r`n=== RECENT GROUP POLICY WARNINGS AND ERRORS ===" | Add-Content -LiteralPath $output
Get-WinEvent -LogName 'Microsoft-Windows-GroupPolicy/Operational' -MaxEvents 160 |
    Where-Object {
        $_.TimeCreated -gt (Get-Date).AddMinutes(-20) -and
        $_.LevelDisplayName -in @('Error', 'Warning')
    } |
    Select-Object TimeCreated, Id, LevelDisplayName, Message |
    Format-List |
    Out-String -Width 240 |
    Add-Content -LiteralPath $output

"`r`nCompleted: $(Get-Date -Format o)" | Add-Content -LiteralPath $output
