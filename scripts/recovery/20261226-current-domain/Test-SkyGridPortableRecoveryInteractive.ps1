param([string]$BackupRoot='F:\SkyGrid-Recovery-20261224')
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'SkyGridPortableRecovery.ps1')
if ([Environment]::MachineName -ne 'V28CM02' -or
    (Get-Content -LiteralPath (Join-Path $BackupRoot 'controller-transition.json') -Raw | ConvertFrom-Json).state -ne 'v28-primary-active') {
    throw 'Controller guard'
}
$kit=Join-Path $BackupRoot 'SkyGrid-Portable-Recovery-v1.json'
$receipt=Join-Path $BackupRoot 'portable-recovery-independent-readback-20261226.json'
if (!(Test-Path -LiteralPath $kit) -or (Test-Path -LiteralPath $receipt)) { throw 'Readback guard' }
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
$form=[Windows.Forms.Form]::new()
$form.Text='SkyGrid portable recovery readback';$form.ClientSize=[Drawing.Size]::new(460,150)
$form.StartPosition='CenterScreen';$form.TopMost=$true;$form.FormBorderStyle='FixedDialog'
$form.MaximizeBox=$false;$form.MinimizeBox=$false
$label=[Windows.Forms.Label]::new();$label.Location=[Drawing.Point]::new(15,12);$label.Size=[Drawing.Size]::new(430,38)
$label.Text='Enter the saved recovery passphrase once to verify the portable package.';$form.Controls.Add($label)
$box=[Windows.Forms.TextBox]::new();$box.Location=[Drawing.Point]::new(15,53);$box.Size=[Drawing.Size]::new(430,25);$box.UseSystemPasswordChar=$true;$form.Controls.Add($box)
$ok=[Windows.Forms.Button]::new();$ok.Location=[Drawing.Point]::new(270,101);$ok.Size=[Drawing.Size]::new(90,30);$ok.Text='Verify';$ok.DialogResult='OK'
$cancel=[Windows.Forms.Button]::new();$cancel.Location=[Drawing.Point]::new(367,101);$cancel.Size=[Drawing.Size]::new(78,30);$cancel.Text='Cancel';$cancel.DialogResult='Cancel'
$form.Controls.Add($ok);$form.Controls.Add($cancel);$form.AcceptButton=$ok;$form.CancelButton=$cancel
$password=$null;$bundle=$null;$plain=$null
try {
    if ($form.ShowDialog() -ne 'OK') { return }
    $password=ConvertTo-SecureString -String $box.Text -AsPlainText -Force
    $box.Clear()
    $envelope=Get-Content -LiteralPath $kit -Raw | ConvertFrom-Json
    $plain=Open-SkyGridPortableEnvelope $envelope $password
    $bundle=$plain | ConvertFrom-Json
    $matches=@(
        $bundle.format -eq 'SkyGrid-recovery-bundle-v1'
        $bundle.nativeIdentity -ceq (Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'identity.cms'))
        $bundle.utilIdentity -ceq (Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'Blue-Boi-UTIL01-Current-20261225\UTIL01-archive-key.cms'))
        $bundle.utilDelta -ceq (Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'Blue-Boi-UTIL01-Current-20261225\UTIL01-current-delta-V28.cms'))
        $bundle.veeamConfig -ceq (Unprotect-CmsMessage -Path (Join-Path $BackupRoot 'UTIL01-current-veeam-config-20261226.cms'))
    )
    if ($matches.Count -ne 5 -or $matches -contains $false) { throw 'Portable content mismatch' }
    [ordered]@{utc=[datetime]::UtcNow.ToString('o');passphraseReadbackAuthenticated=$true;
        allProtectedComponentsMatched=$true;componentCount=4;kitSha256=(Get-FileHash -LiteralPath $kit).Hash;
        fullVmRestoreTested=$false;productionChanged=$false} | ConvertTo-Json | Set-Content -LiteralPath $receipt -Encoding utf8
    [Windows.Forms.MessageBox]::Show('Portable recovery readback verified.','SkyGrid portable recovery') | Out-Null
} catch {
    [Windows.Forms.MessageBox]::Show('Readback failed. Check the passphrase and preserve the existing package.','SkyGrid portable recovery') | Out-Null
} finally {
    $box.Clear();$form.Dispose()
    if ($password) { $password.Dispose() }
    $plain=$null;$bundle=$null
}
