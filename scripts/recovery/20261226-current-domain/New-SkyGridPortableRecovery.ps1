param([string]$BackupRoot='F:\SkyGrid-Recovery-20261224')
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'SkyGridPortableRecovery.ps1')
if ([Environment]::MachineName -ne 'V28CM02' -or
    (Get-Content -LiteralPath (Join-Path $BackupRoot 'controller-transition.json') -Raw | ConvertFrom-Json).state -ne 'v28-primary-active') {
    throw 'Controller guard'
}
$out = Join-Path $BackupRoot 'SkyGrid-Portable-Recovery-v1.json'
$status = Join-Path $BackupRoot 'portable-recovery-setup-status.json'
if (Test-Path -LiteralPath $out) { throw 'Portable recovery package already exists' }
function Write-SetupStatus([string]$State) {
    [ordered]@{utc=[datetime]::UtcNow.ToString('o');state=$State;productionChanged=$false} |
        ConvertTo-Json | Set-Content -LiteralPath $status -Encoding utf8
}
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
$form = [Windows.Forms.Form]::new()
$form.Text = 'SkyGrid portable recovery'
$form.ClientSize = [Drawing.Size]::new(470,205)
$form.StartPosition = 'CenterScreen'
$form.TopMost = $true
$form.FormBorderStyle = 'FixedDialog'
$form.MaximizeBox = $false
$form.MinimizeBox = $false
$label = [Windows.Forms.Label]::new()
$label.Location = [Drawing.Point]::new(16,12)
$label.Size = [Drawing.Size]::new(440,42)
$label.Text = 'Enter a new recovery passphrase (16+ characters). Save it in your password manager separately from the backup drive.'
$form.Controls.Add($label)
$first = [Windows.Forms.TextBox]::new()
$first.Location = [Drawing.Point]::new(16,58); $first.Size = [Drawing.Size]::new(438,25); $first.UseSystemPasswordChar=$true
$form.Controls.Add($first)
$second = [Windows.Forms.TextBox]::new()
$second.Location = [Drawing.Point]::new(16,91); $second.Size = [Drawing.Size]::new(438,25); $second.UseSystemPasswordChar=$true
$form.Controls.Add($second)
$hint = [Windows.Forms.Label]::new()
$hint.Location = [Drawing.Point]::new(16,121); $hint.Size = [Drawing.Size]::new(438,25)
$hint.Text = 'Enter the same passphrase twice. It cannot be recovered from this file.'
$form.Controls.Add($hint)
$ok = [Windows.Forms.Button]::new()
$ok.Location = [Drawing.Point]::new(270,157); $ok.Size = [Drawing.Size]::new(110,32); $ok.Text = 'Create package'
$cancel = [Windows.Forms.Button]::new()
$cancel.Location = [Drawing.Point]::new(387,157); $cancel.Size = [Drawing.Size]::new(67,32); $cancel.Text = 'Cancel'; $cancel.DialogResult='Cancel'
$form.Controls.Add($ok); $form.Controls.Add($cancel)
$form.AcceptButton=$ok; $form.CancelButton=$cancel
$ok.Add_Click({
    if ($first.Text.Length -lt 16 -or $first.Text -cne $second.Text) {
        $hint.Text = 'Passphrases must match and contain at least 16 characters.'
        return
    }
    $form.DialogResult = 'OK'
})
$password=$null; $bundle=$null; $content=$null; $check=$null
try {
    Write-SetupStatus 'awaiting-local-passphrase'
    if ($form.ShowDialog() -ne 'OK') { Write-SetupStatus 'cancelled'; return }
    $password = ConvertTo-SecureString -String $first.Text -AsPlainText -Force
    $first.Clear(); $second.Clear()
    $native = Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'identity.cms')
    $util = Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'Blue-Boi-UTIL01-Current-20261225\UTIL01-archive-key.cms')
    if ($native -notmatch 'AGE-SECRET-KEY-' -or $util -notmatch 'AGE-SECRET-KEY-') { throw 'Recovery identity format guard' }
    $bundle = [ordered]@{
        format='SkyGrid-recovery-bundle-v1'
        nativeIdentity=$native
        utilIdentity=$util
        utilDelta=(Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'Blue-Boi-UTIL01-Current-20261225\UTIL01-current-delta-V28.cms'))
        veeamConfig=(Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'UTIL01-current-veeam-config-20261226.cms'))
    }
    $content = $bundle | ConvertTo-Json -Depth 5 -Compress
    $envelope = New-SkyGridPortableEnvelope $content $password
    $encoded = $envelope | ConvertTo-Json -Compress
    $check = Open-SkyGridPortableEnvelope ($encoded | ConvertFrom-Json) $password
    if ($check -cne $content) { throw 'Portable recovery readback mismatch' }
    $stream = [IO.File]::Open($out,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
    try {
        $bytes=[Text.Encoding]::UTF8.GetBytes($encoded)
        $stream.Write($bytes,0,$bytes.Length); $stream.Flush($true)
    } finally { $stream.Dispose() }
    $readback = Get-Content -LiteralPath $out -Raw | ConvertFrom-Json
    $check = Open-SkyGridPortableEnvelope $readback $password
    if ($check -cne $content) { throw 'Portable recovery disk readback mismatch' }
    Write-SetupStatus 'created-and-authenticated'
} catch {
    Write-SetupStatus ('failed-' + $_.Exception.GetType().Name)
    [Windows.Forms.MessageBox]::Show('Recovery package setup failed. Preserve any existing file and review the status receipt.','SkyGrid portable recovery') | Out-Null
} finally {
    $first.Clear(); $second.Clear(); $form.Dispose()
    if ($password) { $password.Dispose() }
    $native=$null; $util=$null; $bundle=$null; $content=$null; $check=$null
}
