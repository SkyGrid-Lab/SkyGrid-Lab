# Dot-source this file. The returned bundle contains secrets and must remain in memory.
if ($PSVersionTable.PSVersion -lt [version]'7.4') { throw 'PowerShell 7.4 or newer is required for portable recovery' }
function Get-SkyGridPasswordBytes([Security.SecureString]$Password) {
    $ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($Password)
    try {
        $text = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr)
        return ,([Text.Encoding]::UTF8.GetBytes($text))
    } finally {
        $text = $null
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr)
    }
}
function New-SkyGridPortableEnvelope([string]$Content,[Security.SecureString]$Password) {
    if ($Password.Length -lt 16) { throw 'Use a recovery passphrase of at least 16 characters' }
    $salt = [Security.Cryptography.RandomNumberGenerator]::GetBytes(32)
    $nonce = [Security.Cryptography.RandomNumberGenerator]::GetBytes(12)
    $pass = Get-SkyGridPasswordBytes $Password
    $plain = [Text.Encoding]::UTF8.GetBytes($Content)
    $key = $null; $aes = $null
    try {
        $key = [Security.Cryptography.Rfc2898DeriveBytes]::Pbkdf2($pass,$salt,600000,[Security.Cryptography.HashAlgorithmName]::SHA256,32)
        $cipher = [byte[]]::new($plain.Length)
        $tag = [byte[]]::new(16)
        $aes = [Security.Cryptography.AesGcm]::new($key,16)
        $aes.Encrypt($nonce,$plain,$cipher,$tag)
        return [ordered]@{format='SkyGrid-portable-v1';kdf='PBKDF2-SHA256';iterations=600000;cipher='AES-256-GCM';
            salt=[Convert]::ToBase64String($salt);nonce=[Convert]::ToBase64String($nonce);tag=[Convert]::ToBase64String($tag);
            ciphertext=[Convert]::ToBase64String($cipher)}
    } finally {
        if ($aes) { $aes.Dispose() }
        foreach ($b in @($pass,$plain,$key)) { if ($null -ne $b) { [array]::Clear($b,0,$b.Length) } }
    }
}
function Open-SkyGridPortableEnvelope($Envelope,[Security.SecureString]$Password) {
    if ($Envelope.format -ne 'SkyGrid-portable-v1' -or $Envelope.kdf -ne 'PBKDF2-SHA256' -or
        $Envelope.iterations -ne 600000 -or $Envelope.cipher -ne 'AES-256-GCM') { throw 'Unsupported recovery envelope' }
    $salt = [Convert]::FromBase64String($Envelope.salt)
    $nonce = [Convert]::FromBase64String($Envelope.nonce)
    $tag = [Convert]::FromBase64String($Envelope.tag)
    $cipher = [Convert]::FromBase64String($Envelope.ciphertext)
    if ($salt.Length -ne 32 -or $nonce.Length -ne 12 -or $tag.Length -ne 16 -or $cipher.Length -gt 32MB) { throw 'Invalid recovery envelope' }
    $pass = Get-SkyGridPasswordBytes $Password
    $plain = [byte[]]::new($cipher.Length); $key = $null; $aes = $null
    try {
        $key = [Security.Cryptography.Rfc2898DeriveBytes]::Pbkdf2($pass,$salt,600000,[Security.Cryptography.HashAlgorithmName]::SHA256,32)
        $aes = [Security.Cryptography.AesGcm]::new($key,16)
        $aes.Decrypt($nonce,$cipher,$tag,$plain)
        return [Text.Encoding]::UTF8.GetString($plain)
    } finally {
        if ($aes) { $aes.Dispose() }
        foreach ($b in @($pass,$plain,$key)) { if ($null -ne $b) { [array]::Clear($b,0,$b.Length) } }
    }
}
function Get-SkyGridPortableRecovery([string]$BackupRoot) {
    $file = Join-Path $BackupRoot 'SkyGrid-Portable-Recovery-v1.json'
    $envelope = Get-Content -LiteralPath $file -Raw | ConvertFrom-Json
    $password = Read-Host 'Enter the portable SkyGrid recovery passphrase' -AsSecureString
    try {
        $content = Open-SkyGridPortableEnvelope $envelope $password
        $bundle = $content | ConvertFrom-Json
        if ($bundle.format -ne 'SkyGrid-recovery-bundle-v1' -or !$bundle.nativeIdentity -or !$bundle.utilIdentity -or
            !$bundle.utilDelta -or !$bundle.veeamConfig) { throw 'Invalid recovery bundle' }
        return $bundle
    } finally { $content=$null; $password.Dispose() }
}
