param(
    [string]$BackupRoot = 'F:\SkyGrid-Recovery-20261224',
    [string]$PrivateOutputRoot,
    [long]$ReserveBytes = 10GB,
    [switch]$PreflightOnly,
    [switch]$PortableRecovery
)
$ErrorActionPreference = 'Stop'
if (!$PortableRecovery -and ([Environment]::MachineName -ne 'V28CM02' -or
    (Get-Content -LiteralPath (Join-Path $BackupRoot 'controller-transition.json') -Raw | ConvertFrom-Json).state -ne 'v28-primary-active')) {
    throw 'Controller guard'
}
if ($ReserveBytes -lt 0) { throw 'Invalid reserve' }
$archiveRoot = Join-Path $BackupRoot 'Blue-Boi-UTIL01-Current-20261225'
$archive = Join-Path $archiveRoot 'UTIL01-PrimaryFiles.tar.age'
$age = Join-Path $BackupRoot 'Tools\age\age.exe'
if ((Get-FileHash -LiteralPath $age).Hash.ToLowerInvariant() -ne '9524968f96e3295ff5366c722aa60270e6833f3e4f6886660558fba34fc377a7') { throw 'Tool verification failed' }
$proof = Get-Content -LiteralPath (Join-Path $archiveRoot 'transfer-verified.json') -Raw | ConvertFrom-Json
$archiveProof = @($proof.files | Where-Object name -eq 'UTIL01-PrimaryFiles.tar.age')
if ($archiveProof.Count -ne 1 -or (Get-Item -LiteralPath $archive).Length -ne [long]$archiveProof[0].bytes) { throw 'Archive length mismatch' }
Add-Type -Path (Join-Path $PSScriptRoot 'SkyGridUtilRestoreTar.cs')
Add-Type -AssemblyName System.IO.Compression
if ($PortableRecovery) {
    . (Join-Path $PSScriptRoot 'SkyGridPortableRecovery.ps1')
    $portable = Get-SkyGridPortableRecovery $BackupRoot
    $envelope = $portable.utilDelta | ConvertFrom-Json
} else {
    $envelope = Unprotect-CmsMessage -Path (Join-Path $archiveRoot 'UTIL01-current-delta-V28.cms') | ConvertFrom-Json
}
$zipBytes = [Convert]::FromBase64String($envelope.zipBase64)
$sha = [Security.Cryptography.SHA256]::Create()
try { $zipHash = ([BitConverter]::ToString($sha.ComputeHash($zipBytes))).Replace('-','').ToLowerInvariant() } finally { $sha.Dispose() }
if ($zipBytes.Length -ne [long]$envelope.zipBytes -or $zipHash -ne $envelope.zipSha256) { throw 'Overlay integrity check failed' }
$memory = [IO.MemoryStream]::new($zipBytes)
$zip = [IO.Compression.ZipArchive]::new($memory, [IO.Compression.ZipArchiveMode]::Read)
$proc = $null
$identity = $null
function Assert-RelativePath([string]$Path) {
    if ([string]::IsNullOrWhiteSpace($Path) -or [IO.Path]::IsPathRooted($Path) -or $Path.Contains(':')) { throw 'Invalid relative path' }
    foreach ($part in ($Path -split '[\\/]')) {
        if (!$part -or $part -eq '.' -or $part -eq '..' -or $part -match '[<>:"|?*\x00-\x1f]' -or
            $part -match '[. ]$' -or $part -match '^(?i:CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(\.|$)') { throw 'Invalid path component' }
    }
}
try {
    $invEntry = $zip.GetEntry('inventory.json')
    if (!$invEntry) { throw 'Inventory missing' }
    $reader = [IO.StreamReader]::new($invEntry.Open())
    try { $inventory = $reader.ReadToEnd() | ConvertFrom-Json } finally { $reader.Dispose() }
    if ($inventory.files.Count -ne 171 -or $inventory.directories.Count -ne 126) { throw 'Inventory guard' }
    $keys = @{}
    $overlay = @{}
    $base = @()
    $total = 0L
    foreach ($item in $inventory.files) {
        Assert-RelativePath $item.relativePath
        $key = [SkyUtilRestoreTar]::PathKey([string]$item.relativePath)
        if ($keys.ContainsKey($key) -or $item.currentSha256 -notmatch '^[a-fA-F0-9]{64}$' -or [long]$item.bytes -lt 0) { throw 'Invalid file inventory' }
        $keys[$key] = $item
        $total += [long]$item.bytes
        if (!$item.priorPayload) { $overlay[$key] = $item }
        else { $base += $item }
    }
    foreach ($item in $inventory.directories) { Assert-RelativePath $item.relativePath }
    if ($overlay.Count -ne 8 -or $base.Count -ne 163) { throw 'Overlay scope guard' }
    $overlayEntries = @{}
    foreach ($entry in $zip.Entries) {
        if ($entry.FullName -eq 'inventory.json') { continue }
        $key = [SkyUtilRestoreTar]::PathKey($entry.FullName)
        if (!$overlay.ContainsKey($key) -or $overlayEntries.ContainsKey($key) -or $entry.Length -ne [long]$overlay[$key].bytes) { throw 'Unexpected overlay entry' }
        $stream = $entry.Open()
        $hash = [Security.Cryptography.SHA256]::Create()
        try { $digest = ([BitConverter]::ToString($hash.ComputeHash($stream))).Replace('-','').ToLowerInvariant() }
        finally { $stream.Dispose(); $hash.Dispose() }
        if ($digest -ne $overlay[$key].currentSha256) { throw 'Overlay file hash mismatch' }
        $overlayEntries[$key] = $entry
    }
    if ($overlayEntries.Count -ne $overlay.Count) { throw 'Overlay file missing' }
    $identity = if ($PortableRecovery) { $portable.utilIdentity } else { Unprotect-CmsMessage -Path (Join-Path $archiveRoot 'UTIL01-archive-key.cms') }
    if ($identity -notmatch '^AGE-SECRET-KEY-') { throw 'Identity format guard' }
    if ($PreflightOnly) {
        [ordered]@{utc=[datetime]::UtcNow.ToString('o'); files=171; directories=126; baseFiles=163; overlayFilesHashVerified=8;
            logicalBytes=$total; archiveLengthMatched=$true; toolHashMatched=$true; identityUnwrapped=$true;
            baseStreamRead=$false; permissionsApplied=$false; productionChanged=$false} | ConvertTo-Json -Compress
        return
    }
    if (!$PrivateOutputRoot) { throw 'An existing private encrypted NTFS working folder is required' }
    $root = [IO.Path]::GetFullPath($PrivateOutputRoot).TrimEnd('\')
    $backup = [IO.Path]::GetFullPath($BackupRoot).TrimEnd('\')
    if ($root -eq $backup -or $root.StartsWith($backup+'\',[StringComparison]::OrdinalIgnoreCase)) { throw 'Output must be outside backup tree' }
    $dir = Get-Item -LiteralPath $root -Force
    if (!$dir.PSIsContainer) { throw 'Working folder missing' }
    $ancestor = $dir
    while ($ancestor) {
        if ($ancestor.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Reparse points are not permitted' }
        $ancestor = $ancestor.Parent
    }
    $acl = Get-Acl -LiteralPath $root
    $allowed = @([Security.Principal.WindowsIdentity]::GetCurrent().User.Value,'S-1-5-18','S-1-5-32-544')
    if (!$acl.AreAccessRulesProtected) { throw 'Working folder must have protected access rules' }
    foreach ($rule in $acl.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier])) {
        if ($rule.AccessControlType -eq 'Allow' -and $rule.IdentityReference.Value -notin $allowed) { throw 'Working folder grants access to another identity' }
    }
    $drive = [IO.Path]::GetPathRoot($root).Substring(0,2)
    $volume = Get-Volume -DriveLetter $drive.Substring(0,1)
    if ($volume.FileSystem -ne 'NTFS') { throw 'NTFS required' }
    $encrypted = [bool]($dir.Attributes -band [IO.FileAttributes]::Encrypted)
    if (!$encrypted) {
        $bitlocker = Get-BitLockerVolume -MountPoint $drive -ErrorAction Stop
        $encrypted = $bitlocker.ProtectionStatus -eq 'On' -and $bitlocker.VolumeStatus -eq 'FullyEncrypted'
    }
    if (!$encrypted) { throw 'An encrypted working folder or BitLocker-protected volume is required' }
    if ($volume.SizeRemaining -lt ($total + $ReserveBytes)) { throw 'Insufficient free space' }
    $dest = Join-Path $root 'UTIL01-Current'
    if (Test-Path -LiteralPath $dest) { throw 'Destination exists; preserve it and choose another working folder' }
    [IO.Directory]::CreateDirectory($dest) | Out-Null
    function Get-TargetPath([string]$Relative) {
        Assert-RelativePath $Relative
        $target = [IO.Path]::GetFullPath((Join-Path $dest $Relative))
        if (!$target.StartsWith($dest+'\',[StringComparison]::OrdinalIgnoreCase)) { throw 'Path escapes destination' }
        return $target
    }
    foreach ($item in $inventory.directories) { [IO.Directory]::CreateDirectory((Get-TargetPath $item.relativePath)) | Out-Null }
    $targets = @()
    foreach ($item in $base) {
        $t = [SkyUtilRestoreTarget]::new()
        $t.Key = [SkyUtilRestoreTar]::PathKey([string]$item.relativePath)
        $t.Path = Get-TargetPath $item.relativePath
        $t.Bytes = [long]$item.bytes
        $t.Sha256 = [string]$item.currentSha256
        $targets += $t
    }
    $info = [Diagnostics.ProcessStartInfo]::new()
    $info.FileName = $age
    $info.Arguments = '--decrypt --identity - "' + $archive + '"'
    $info.UseShellExecute = $false
    $info.CreateNoWindow = $true
    $info.RedirectStandardInput = $true
    $info.RedirectStandardOutput = $true
    $info.RedirectStandardError = $true
    $proc = [Diagnostics.Process]::Start($info)
    $stderr = $proc.StandardError.ReadToEndAsync()
    $proc.StandardInput.WriteLine($identity)
    $proc.StandardInput.Close()
    $identity = $null
    $count = [SkyUtilRestoreTar]::Extract($proc.StandardOutput.BaseStream, [SkyUtilRestoreTarget[]]$targets)
    $proc.WaitForExit()
    if ($proc.ExitCode -ne 0 -or $count -ne 163) { throw 'Base archive authentication or count failed' }
    foreach ($key in $overlay.Keys) {
        $target = Get-TargetPath $overlay[$key].relativePath
        [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($target)) | Out-Null
        $partial = $target + '.partial'
        $input = $overlayEntries[$key].Open()
        $output = [IO.File]::Open($partial,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
        $hash = [Security.Cryptography.SHA256]::Create()
        try {
            $buffer = [byte[]]::new(1MB)
            while (($n = $input.Read($buffer,0,$buffer.Length)) -gt 0) {
                $output.Write($buffer,0,$n)
                [void]$hash.TransformBlock($buffer,0,$n,$buffer,0)
            }
            [void]$hash.TransformFinalBlock([byte[]]::new(0),0,0)
            $digest = ([BitConverter]::ToString($hash.Hash)).Replace('-','').ToLowerInvariant()
            if ($digest -ne $overlay[$key].currentSha256) { throw 'Overlay output hash mismatch' }
            $output.Flush($true)
        } finally { $input.Dispose(); $output.Dispose(); $hash.Dispose() }
        [IO.File]::Move($partial,$target)
    }
    foreach ($item in $inventory.files) {
        [IO.File]::SetLastWriteTimeUtc((Get-TargetPath $item.relativePath), [datetime]::Parse($item.lastWriteUtc).ToUniversalTime())
    }
    foreach ($item in @($inventory.directories | Sort-Object { $_.relativePath.Length } -Descending)) {
        [IO.Directory]::SetLastWriteTimeUtc((Get-TargetPath $item.relativePath), [datetime]::Parse($item.lastWriteUtc).ToUniversalTime())
    }
    [ordered]@{utc=[datetime]::UtcNow.ToString('o'); files=171; directories=126; baseArchiveAuthenticated=$true;
        allFileHashesMatched=$true; timestampsRestored=$true; permissionsApplied=$false;
        note='Retain the protected inventory for domain ACL restoration and access validation.'} | ConvertTo-Json -Compress
} finally {
    $identity = $null
    if ($proc) { if (!$proc.HasExited) { $proc.Kill() }; $proc.Dispose() }
    $zip.Dispose(); $memory.Dispose()
    [array]::Clear($zipBytes,0,$zipBytes.Length)
    $inventory = $null; $envelope = $null; $portable = $null
}
