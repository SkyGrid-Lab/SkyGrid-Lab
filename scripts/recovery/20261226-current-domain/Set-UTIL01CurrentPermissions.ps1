param(
    [string]$BackupRoot = 'F:\SkyGrid-Recovery-20261224',
    [Parameter(Mandatory)][ValidatePattern('^S-1-5-21-\d+-\d+-\d+$')][string]$DomainSid,
    [ValidatePattern('^[A-Za-z0-9][A-Za-z0-9.-]*$')][string]$DomainController,
    [string]$DestinationRoot,
    [switch]$Apply,
    [switch]$IncludeOwnerAndGroup,
    [switch]$PortableRecovery
)
$ErrorActionPreference = 'Stop'
if (!$PortableRecovery -and ([Environment]::MachineName -ne 'V28CM02' -or
    (Get-Content -LiteralPath (Join-Path $BackupRoot 'controller-transition.json') -Raw | ConvertFrom-Json).state -ne 'v28-primary-active')) {
    throw 'Controller guard'
}
Add-Type -AssemblyName System.IO.Compression
if ($PortableRecovery) {
    . (Join-Path $PSScriptRoot 'SkyGridPortableRecovery.ps1')
    $portable = Get-SkyGridPortableRecovery $BackupRoot
    $source = $portable.utilDelta | ConvertFrom-Json
} else {
    $source = Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'Blue-Boi-UTIL01-Current-20261225\UTIL01-current-delta-V28.cms') | ConvertFrom-Json
}
$bytes = [Convert]::FromBase64String($source.zipBase64)
$sha = [Security.Cryptography.SHA256]::Create()
try { $digest = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-','').ToLowerInvariant() } finally { $sha.Dispose() }
if ($bytes.Length -ne [long]$source.zipBytes -or $digest -ne $source.zipSha256) { throw 'Inventory integrity guard' }
$memory = [IO.MemoryStream]::new($bytes)
$zip = [IO.Compression.ZipArchive]::new($memory)
try {
    $reader = [IO.StreamReader]::new($zip.GetEntry('inventory.json').Open())
    try { $inventory = $reader.ReadToEnd() | ConvertFrom-Json } finally { $reader.Dispose() }
    if ($inventory.files.Count -ne 171 -or $inventory.directories.Count -ne 126) { throw 'Inventory scope guard' }
    $access = [Security.AccessControl.AccessControlSections]::Access
    $all = $access -bor [Security.AccessControl.AccessControlSections]::Owner -bor [Security.AccessControl.AccessControlSections]::Group
    $items = @()
    foreach ($kind in @('file','directory')) {
        $rows = if ($kind -eq 'file') { $inventory.files } else { $inventory.directories }
        foreach ($row in $rows) {
            $relative = [string]$row.relativePath
            if (!$relative -or [IO.Path]::IsPathRooted($relative) -or $relative.Contains(':') -or
                $relative -match '(^|[\\/])\.\.?([\\/]|$)') { throw 'Invalid inventory path' }
            $sddl = ([string]$row.sddl) -replace '(?<=;;;)DA(?=\))',"$DomainSid-512" -replace '(?<=[OG]:)DA(?=[DGS]:|$)',"$DomainSid-512" -replace '(?<=;;;)DU(?=\))',"$DomainSid-513" -replace '(?<=[OG]:)DU(?=[DGS]:|$)',"$DomainSid-513"
            $security = if ($kind -eq 'file') { [Security.AccessControl.FileSecurity]::new() } else { [Security.AccessControl.DirectorySecurity]::new() }
            $sections = if ($IncludeOwnerAndGroup) { $all } else { $access }
            $security.SetSecurityDescriptorSddlForm($sddl,$sections)
            $items += [pscustomobject]@{Kind=$kind; Relative=$relative; Security=$security; Bytes=$row.bytes; Sha256=$row.currentSha256}
        }
    }
    if (!$Apply) {
        [ordered]@{utc=[datetime]::UtcNow.ToString('o'); parsed=$items.Count; files=171; directories=126;
            ownerAndGroupRequested=[bool]$IncludeOwnerAndGroup; targetChecked=$false; permissionsApplied=$false} | ConvertTo-Json -Compress
        return
    }
    if ($DestinationRoot -notmatch '^\\\\(UTIL01|SKYGRID-UTIL01)\\D\$\\?$') {
        throw 'Apply requires the exact restored UTIL01 D$ administrative share'
    }
    if (!$DomainController) { throw 'A restored domain controller is required to verify the domain SID' }
    Add-Type -AssemblyName System.DirectoryServices
    $auth = [DirectoryServices.AuthenticationTypes]::Secure -bor [DirectoryServices.AuthenticationTypes]::Signing -bor [DirectoryServices.AuthenticationTypes]::Sealing
    $rootDse = [DirectoryServices.DirectoryEntry]::new("LDAP://$DomainController/RootDSE",$null,$null,$auth)
    $domainEntry = $null
    try {
        $namingContext = [string]$rootDse.Properties['defaultNamingContext'][0]
        if (!$namingContext) { throw 'Domain naming context unavailable' }
        $domainEntry = [DirectoryServices.DirectoryEntry]::new("LDAP://$DomainController/$namingContext",$null,$null,$auth)
        $actualSid = [Security.Principal.SecurityIdentifier]::new([byte[]]$domainEntry.Properties['objectSid'][0],0).Value
        if ($actualSid -ne $DomainSid) { throw 'Restored domain SID does not match' }
    } finally {
        if ($domainEntry) { $domainEntry.Dispose() }
        $rootDse.Dispose()
    }
    $destination = $DestinationRoot.TrimEnd('\')
    if (!(Test-Path -LiteralPath $destination -PathType Container)) { throw 'Restored target unavailable' }
    # Verify every selected file before changing any permissions.
    foreach ($item in $items) {
        $path = Join-Path $destination $item.Relative
        $parent = $destination
        foreach ($part in ($item.Relative -split '[\\/]')) {
            $parent = Join-Path $parent $part
            if ((Get-Item -LiteralPath $parent -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Reparse points are not permitted' }
        }
        $entry = Get-Item -LiteralPath $path -Force
        if ($entry.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Reparse points are not permitted' }
        if (($item.Kind -eq 'directory') -ne [bool]$entry.PSIsContainer) { throw 'Target type mismatch' }
        if ($item.Kind -eq 'file' -and ($entry.Length -ne [long]$item.Bytes -or
            (Get-FileHash -LiteralPath $path).Hash -ne $item.Sha256)) { throw 'Target content mismatch' }
    }
    $previous = foreach ($item in $items) {
        $path = Join-Path $destination $item.Relative
        $acl = Get-Acl -LiteralPath $path
        [ordered]@{relative=$item.Relative; kind=$item.Kind; sddl=$acl.GetSecurityDescriptorSddlForm($all)}
    }
    $stamp = [datetime]::UtcNow.ToString('yyyyMMdd-HHmmss')
    $extension = if ($PortableRecovery) { 'json' } else { 'cms' }
    $rollback = Join-Path $BackupRoot "UTIL01-permissions-before-$stamp.$extension"
    if (Test-Path -LiteralPath $rollback) { throw 'Rollback receipt already exists' }
    $rollbackContent = $previous | ConvertTo-Json -Depth 5 -Compress
    if ($PortableRecovery) {
        $pass = Read-Host 'Re-enter the portable recovery passphrase for the rollback receipt' -AsSecureString
        try {
            $kit = Get-Content -LiteralPath (Join-Path $BackupRoot 'SkyGrid-Portable-Recovery-v1.json') -Raw | ConvertFrom-Json
            $verified = Open-SkyGridPortableEnvelope $kit $pass
            $verified=$null
            $protected = New-SkyGridPortableEnvelope $rollbackContent $pass | ConvertTo-Json -Compress
            Set-Content -LiteralPath $rollback -Value $protected -Encoding utf8
            $check = Get-Content -LiteralPath $rollback -Raw | ConvertFrom-Json
            if ((Open-SkyGridPortableEnvelope $check $pass) -cne $rollbackContent) { throw 'Rollback readback failed' }
        } finally { $pass.Dispose(); $verified=$null }
    } else {
        $cert = Get-Item 'Cert:\CurrentUser\My\11DA895CBA15E4C30B0C2367FB73F477760772CE'
        if (!$cert.HasPrivateKey) { throw 'Recovery certificate unavailable' }
        $protected = Protect-CmsMessage -To $cert -Content $rollbackContent
        Set-Content -LiteralPath $rollback -Value $protected -Encoding ascii
        if ((Unprotect-CmsMessage -Path $rollback) -ne $rollbackContent) { throw 'Rollback readback failed' }
    }
    $applied = 0
    $verified = 0
    $finalVerified = 0
    try {
        # Apply children first to reduce the chance of losing access to a parent.
        foreach ($item in @($items | Sort-Object { $_.Relative.Length } -Descending)) {
            $path = Join-Path $destination $item.Relative
            Set-Acl -LiteralPath $path -AclObject $item.Security
            $applied++
            $actual = Get-Acl -LiteralPath $path
            function Get-RuleSignature($security) {
                @($security.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier]) | ForEach-Object {
                    '{0}|{1}|{2}|{3}|{4}' -f $_.IdentityReference.Value,[int]$_.AccessControlType,[int]$_.FileSystemRights,[int]$_.InheritanceFlags,[int]$_.PropagationFlags
                } | Sort-Object) -join ';'
            }
            if ((Get-RuleSignature $actual) -ne (Get-RuleSignature $item.Security)) { throw 'DACL readback mismatch' }
            if ($IncludeOwnerAndGroup -and
                ($actual.GetSecurityDescriptorSddlForm([Security.AccessControl.AccessControlSections]::Owner -bor [Security.AccessControl.AccessControlSections]::Group) -ne
                 $item.Security.GetSecurityDescriptorSddlForm([Security.AccessControl.AccessControlSections]::Owner -bor [Security.AccessControl.AccessControlSections]::Group))) {
                throw 'Owner or group readback mismatch'
            }
            $verified++
        }
        # Parent DACL changes can propagate to children. Recheck the final state.
        foreach ($item in $items) {
            $actual = Get-Acl -LiteralPath (Join-Path $destination $item.Relative)
            if ((Get-RuleSignature $actual) -ne (Get-RuleSignature $item.Security)) { throw 'Final DACL readback mismatch' }
            if ($IncludeOwnerAndGroup -and
                ($actual.GetSecurityDescriptorSddlForm([Security.AccessControl.AccessControlSections]::Owner -bor [Security.AccessControl.AccessControlSections]::Group) -ne
                 $item.Security.GetSecurityDescriptorSddlForm([Security.AccessControl.AccessControlSections]::Owner -bor [Security.AccessControl.AccessControlSections]::Group))) {
                throw 'Final owner or group readback mismatch'
            }
            $finalVerified++
        }
    } finally {
        [ordered]@{utc=[datetime]::UtcNow.ToString('o'); applied=$applied; verified=$verified; planned=$items.Count;
            finalVerified=$finalVerified; ownerAndGroupRequested=[bool]$IncludeOwnerAndGroup; rollbackFile=(Split-Path $rollback -Leaf)} |
            ConvertTo-Json | Set-Content -LiteralPath (Join-Path $BackupRoot "UTIL01-permissions-result-$stamp.json") -Encoding utf8
    }
} finally {
    $zip.Dispose(); $memory.Dispose(); [array]::Clear($bytes,0,$bytes.Length)
    $source=$null; $inventory=$null; $previous=$null; $rollbackContent=$null; $protected=$null; $portable=$null
}
