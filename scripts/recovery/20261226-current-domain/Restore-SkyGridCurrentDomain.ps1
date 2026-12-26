param(
    [string]$BackupRoot = 'F:\SkyGrid-Recovery-20261224',
    [string]$OutputRoot,
    [string]$VM,
    [string]$Name,
    [long]$ReserveBytes = 20GB,
    [switch]$PreflightOnly,
    [switch]$PortableRecovery
)
$ErrorActionPreference = 'Stop'
if ($ReserveBytes -lt 0) { throw 'Reserve must be nonnegative.' }
if ($VM -and $Name) { throw 'Select a VM or a filename, not both.' }
if (-not $VM -and -not $Name -and -not $PreflightOnly) { throw 'Choose one VM or one backup filename to recover.' }
if (-not $PreflightOnly -and -not $OutputRoot) { throw 'Select a private recovery output folder.' }
if (!$PortableRecovery -and ([Environment]::MachineName -ne 'V28CM02' -or (Get-Content (Join-Path $BackupRoot 'controller-transition.json') -Raw | ConvertFrom-Json).state -ne 'v28-primary-active')) { throw 'Controller guard' }
$plans = @('current-app-cold-plan.json','current-ca-cold-plan.json','current-chatgpt-cold-plan.json','current-dc-cold-plan.json','current-dc02-cold-plan.json','current-ex-cold-plan.json','current-game-cold-plan.json','current-rootca-plan.json','current-sec-cold-plan.json','current-twitch-cold-plan.json','current-util-system-only-plan.json')
$rows = @()
foreach ($plan in $plans) {
    $path = Join-Path $BackupRoot $plan
    if (Test-Path -LiteralPath $path) {
        $decoded = Get-Content -LiteralPath $path -Raw | ConvertFrom-Json
        $rows += @($decoded)
    }
}
$chosen = @($rows | Where-Object { ($VM -and $_.vm -eq $VM) -or ($Name -and $_.name -eq $Name) })
if (-not $chosen.Count -and $PreflightOnly -and -not $VM -and -not $Name) { $chosen = @($rows) }
if (-not $chosen.Count) { throw 'The selected recovery item is not in the saved inventory.' }
$age = Join-Path $BackupRoot 'Tools\age\age.exe'
if ((Get-FileHash -LiteralPath $age).Hash.ToLowerInvariant() -ne '9524968f96e3295ff5366c722aa60270e6833f3e4f6886660558fba34fc377a7') {
    throw 'The packaged encryption tool does not match the verified vendor release.'
}
if ($PortableRecovery) {
    . (Join-Path $PSScriptRoot 'SkyGridPortableRecovery.ps1')
    $portable = Get-SkyGridPortableRecovery $BackupRoot
    $identity = $portable.nativeIdentity
} else {
    $identity = Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'identity.cms')
}
if ($PreflightOnly) {
    try {
        foreach ($row in $chosen) {
            if ($row.name -notmatch '^[A-Za-z0-9_.-]+$') { throw 'Invalid saved filename.' }
            $folder = Join-Path $BackupRoot ('payload\' + $row.name)
            $proof = Get-Content -LiteralPath (Join-Path $folder 'complete.json') -Raw | ConvertFrom-Json
            if ($proof.name -ne $row.name -or [long]$proof.bytes -ne [long]$row.bytes -or $proof.sha256 -ne $row.sha256) { throw 'Recovery marker mismatch.' }
            $parts = @(Get-ChildItem -LiteralPath $folder -File -Filter 'part-*.age' | Sort-Object Name)
            if ($parts.Count -ne [int][Math]::Ceiling([double]$row.bytes / 1GB)) { throw 'Encrypted part count mismatch.' }
            for ($i=0; $i -lt $parts.Count; $i++) {
                if ($parts[$i].Name -ne ('part-{0:D6}.age' -f $i)) { throw 'Encrypted part order mismatch.' }
            }
        }
        [ordered]@{utc=[datetime]::UtcNow.ToString('o');files=$chosen.Count;vms=@($chosen.vm|Sort-Object -Unique).Count;identityUnwrapped=$true;toolHashMatched=$true;partMetadataPresent=$true;dataDecrypted=$false;utilDataDiskIncluded=$false} | ConvertTo-Json -Compress
    } finally { $identity=$null; $portable=$null }
    return
}
$output = [IO.Path]::GetFullPath($OutputRoot).TrimEnd('\')
$backupFull = [IO.Path]::GetFullPath($BackupRoot).TrimEnd('\')
if ($output -eq $backupFull -or $output.StartsWith($backupFull + '\',[StringComparison]::OrdinalIgnoreCase)) { throw 'Output must be outside the backup tree.' }
if (-not (Test-Path -LiteralPath $output)) {
    New-Item -ItemType Directory -Path $output -ErrorAction Stop | Out-Null
    $security = [Security.AccessControl.DirectorySecurity]::new()
    $security.SetAccessRuleProtection($true,$false)
    foreach ($id in @([Security.Principal.WindowsIdentity]::GetCurrent().User.Value,'S-1-5-18','S-1-5-32-544')) {
        $security.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new([Security.Principal.SecurityIdentifier]::new($id),'FullControl','ContainerInherit,ObjectInherit','None','Allow'))
    }
    Set-Acl -LiteralPath $output -AclObject $security
}
if (-not (Get-Acl -LiteralPath $output).AreAccessRulesProtected) { throw 'Choose a private recovery working folder.' }
$buffer = [byte[]]::new(4MB)
try {
    foreach ($row in $chosen) {
        if ($row.name -notmatch '^[A-Za-z0-9_.-]+$') { throw 'Invalid saved filename.' }
        $folder = Join-Path $BackupRoot ('payload\' + $row.name)
        $proof = Get-Content -LiteralPath (Join-Path $folder 'complete.json') -Raw | ConvertFrom-Json
        if ($proof.name -ne $row.name -or [long]$proof.bytes -ne [long]$row.bytes -or $proof.sha256 -notmatch '^[a-f0-9]{64}$' -or ($row.sha256 -and $proof.sha256 -ne $row.sha256)) {
            throw 'This recovery file has not passed verification.'
        }
        $relative = if ($row.restorePath) { $row.restorePath } else { 'Native-VM-Backups\' + $row.name }
        if ([IO.Path]::IsPathRooted($relative) -or $relative -match '(^|[\\/])\.\.([\\/]|$)') { throw 'A recovery path escapes the selected folder.' }
        $final = [IO.Path]::GetFullPath((Join-Path $output $relative))
        if (-not $final.StartsWith($output + '\',[StringComparison]::OrdinalIgnoreCase)) { throw 'Unexpected output path.' }
        if (Test-Path -LiteralPath $final) {
            if ((Get-Item -LiteralPath $final).Length -ne [long]$row.bytes -or (Get-FileHash -LiteralPath $final).Hash.ToLowerInvariant() -ne $proof.sha256) {
                throw 'An existing output file differs. Choose another private working folder.'
            }
            Write-Output ('ALREADY_VERIFIED ' + $row.name)
            continue
        }
        $driveLetter = [IO.Path]::GetPathRoot($output).Substring(0,1)
        if ((Get-PSDrive $driveLetter).Free -lt ([long]$row.bytes + $ReserveBytes)) { throw 'Insufficient recovery working space plus reserve.' }
        New-Item -ItemType Directory -Path ([IO.Path]::GetDirectoryName($final)) -Force | Out-Null
        $partial = $final + '.partial'
        if (Test-Path -LiteralPath $partial) { throw 'An incomplete earlier recovery exists. Preserve it and choose another working folder.' }
        $parts = @(Get-ChildItem -LiteralPath $folder -File -Filter 'part-*.age' | Sort-Object Name)
        $expectedCount = [int][Math]::Ceiling([double]$row.bytes / 1GB)
        if ($parts.Count -ne $expectedCount) { throw 'An encrypted backup chunk is missing.' }
        $writePath = if ($partial.Length -ge 240) { '\\?\' + $partial } else { $partial }
        $writer = [IO.File]::Open($writePath,'CreateNew','Write','None')
        $hash = [Security.Cryptography.SHA256]::Create()
        $received = 0L
        try {
            for ($index = 0; $index -lt $parts.Count; $index++) {
                $expectedName = 'part-{0:D6}.age' -f $index
                if ($parts[$index].Name -ne $expectedName) { throw 'Encrypted chunks are out of order.' }
                $info = [Diagnostics.ProcessStartInfo]::new()
                $info.FileName = $age
                $info.Arguments = '--decrypt --identity - "' + $parts[$index].FullName + '"'
                $info.UseShellExecute = $false
                $info.CreateNoWindow = $true
                $info.RedirectStandardInput = $true
                $info.RedirectStandardOutput = $true
                $info.RedirectStandardError = $true
                $reader = [Diagnostics.Process]::Start($info)
                try {
                    $reader.StandardInput.Write($identity)
                    $reader.StandardInput.Close()
                    while (($count = $reader.StandardOutput.BaseStream.Read($buffer,0,$buffer.Length)) -gt 0) {
                        $received += $count
                        if ($received -gt [long]$row.bytes) { throw 'Recovered bytes exceed the declared file size.' }
                        $writer.Write($buffer,0,$count)
                        [void]$hash.TransformBlock($buffer,0,$count,$null,0)
                    }
                    $errorText = $reader.StandardError.ReadToEnd()
                    $reader.WaitForExit()
                    if ($reader.ExitCode -ne 0) { throw 'An encrypted chunk could not be authenticated and decrypted.' }
                } finally {
                    if (-not $reader.HasExited) { $reader.Kill() }
                    $reader.Dispose()
                    $errorText = $null
                }
            }
            [void]$hash.TransformFinalBlock([byte[]]::new(0),0,0)
            $digest = ([BitConverter]::ToString($hash.Hash)).Replace('-','').ToLowerInvariant()
            if ($received -ne [long]$row.bytes -or $digest -ne $proof.sha256) { throw 'The reconstructed file failed its size or SHA-256 check.' }
            $writer.Flush($true)
        } finally {
            $writer.Dispose()
            $hash.Dispose()
        }
        $finalPath = if ($final.Length -ge 240) { '\\?\' + $final } else { $final }
        [IO.File]::Move($writePath,$finalPath)
        [IO.File]::SetLastWriteTimeUtc($finalPath,[datetime]::Parse($row.lastWriteUtc).ToUniversalTime())
        [ordered]@{name=$row.name;output=$final;bytes=$received;sha256=$digest;utc=[DateTime]::UtcNow.ToString('o')} | ConvertTo-Json -Compress
    }
} finally {
    $identity = $null; $portable = $null
}


