param(
    [string]$BackupRoot = 'F:\SkyGrid-Recovery-20261224',
    [string]$PrivateOutputRoot,
    [switch]$PreflightOnly,
    [switch]$PortableRecovery
)
$ErrorActionPreference = 'Stop'
if (!$PortableRecovery -and ([Environment]::MachineName -ne 'V28CM02' -or
    (Get-Content -LiteralPath (Join-Path $BackupRoot 'controller-transition.json') -Raw | ConvertFrom-Json).state -ne 'v28-primary-active')) {
    throw 'Controller guard'
}
$proof = Get-Content -LiteralPath (Join-Path $BackupRoot 'UTIL01-current-veeam-config-verified-20261226.json') -Raw | ConvertFrom-Json
if ($PortableRecovery) {
    . (Join-Path $PSScriptRoot 'SkyGridPortableRecovery.ps1')
    $portable = Get-SkyGridPortableRecovery $BackupRoot
    $bundle = $portable.veeamConfig | ConvertFrom-Json
} else {
    $bundle = Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'UTIL01-current-veeam-config-20261226.cms') | ConvertFrom-Json
}
$bytes = [Convert]::FromBase64String($bundle.contentBase64)
$sha = [Security.Cryptography.SHA256]::Create()
try {
    $digest = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-','').ToLowerInvariant()
    if ($bytes.Length -ne [long]$proof.sourceBytes -or $digest -ne $proof.sourceSha256 -or $digest -ne $bundle.sha256) {
        throw 'Configuration backup integrity check failed'
    }
    $name = [IO.Path]::GetFileName([string]$bundle.sourcePath)
    if ($name -notmatch '^[A-Za-z0-9_. -]+\.bco$') { throw 'Unexpected configuration backup name' }
    if ($PreflightOnly) {
        [ordered]@{utc=[datetime]::UtcNow.ToString('o'); bytes=$bytes.Length; sha256Matched=$true; plaintextWritten=$false; veeamImportTested=$false} | ConvertTo-Json -Compress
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
    $target = Join-Path $root $name
    if ((Test-Path -LiteralPath $target) -or (Test-Path -LiteralPath ($target+'.partial'))) { throw 'Existing output retained' }
    $stream = [IO.File]::Open($target+'.partial',[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
    try { $stream.Write($bytes,0,$bytes.Length); $stream.Flush($true) } finally { $stream.Dispose() }
    if ((Get-FileHash -LiteralPath ($target+'.partial')).Hash -ne $digest) { throw 'Output hash mismatch' }
    [IO.File]::Move($target+'.partial',$target)
    [ordered]@{utc=[datetime]::UtcNow.ToString('o'); bytes=$bytes.Length; sha256Matched=$true; plaintextWritten=$true; veeamImportTested=$false} | ConvertTo-Json -Compress
} finally {
    [array]::Clear($bytes,0,$bytes.Length)
    $bundle=$null; $proof=$null; $portable=$null
    $sha.Dispose()
}
