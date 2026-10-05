param(
    [Parameter(Mandatory)]
    [pscredential]$Credential
)

$ErrorActionPreference = 'Stop'

if (-not ('SkyGrid.CredentialNative' -as [type])) {
    Add-Type @'
using System;
using System.Runtime.InteropServices;

namespace SkyGrid {
    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)]
    public struct NativeCredential {
        public UInt32 Flags;
        public UInt32 Type;
        public string TargetName;
        public string Comment;
        public System.Runtime.InteropServices.ComTypes.FILETIME LastWritten;
        public UInt32 CredentialBlobSize;
        public IntPtr CredentialBlob;
        public UInt32 Persist;
        public UInt32 AttributeCount;
        public IntPtr Attributes;
        public string TargetAlias;
        public string UserName;
    }

    public static class CredentialNative {
        [DllImport("advapi32.dll", EntryPoint = "CredReadW", CharSet = CharSet.Unicode, SetLastError = true)]
        public static extern bool CredRead(string target, UInt32 type, UInt32 flags, out IntPtr credential);

        [DllImport("advapi32.dll", SetLastError = true)]
        public static extern void CredFree(IntPtr buffer);
    }
}
'@
}

function Get-StoredDomainCredential {
    param([Parameter(Mandatory)][string]$Target)

    $pointer = [IntPtr]::Zero
    if (-not [SkyGrid.CredentialNative]::CredRead($Target, 2, 0, [ref]$pointer)) {
        throw "Stored Windows credential was not found for $Target."
    }
    try {
        $native = [Runtime.InteropServices.Marshal]::PtrToStructure($pointer, [type][SkyGrid.NativeCredential])
        if ($native.CredentialBlob -eq [IntPtr]::Zero -or $native.CredentialBlobSize -eq 0) {
            $bootstrap = Import-Clixml 'C:\ProgramData\SkyGrid\Credentials\skygridlab-domain-bootstrap.clixml'
            return [pscredential]::new('hunter.adams.da@skygridlab.com', $bootstrap.Password.Copy())
        }
        $password = [Runtime.InteropServices.Marshal]::PtrToStringUni(
            $native.CredentialBlob,
            [int]($native.CredentialBlobSize / 2)
        )
        $securePassword = ConvertTo-SecureString $password -AsPlainText -Force
        [pscredential]::new($native.UserName, $securePassword)
    } finally {
        [SkyGrid.CredentialNative]::CredFree($pointer)
        $password = $null
    }
}

function Test-SequentialTransfer {
    param([string]$Root, [string]$Label)

    $path = Join-Path $Root ('SkyGridSpeedTest-' + [guid]::NewGuid().ToString('N') + '.tmp')
    $sizeMB = 64
    $buffer = New-Object byte[] (1MB)
    [Random]::new(42).NextBytes($buffer)
    try {
        $timer = [Diagnostics.Stopwatch]::StartNew()
        $stream = [IO.File]::Open($path, 'CreateNew', 'Write', 'None')
        try {
            1..$sizeMB | ForEach-Object { $stream.Write($buffer, 0, $buffer.Length) }
            $stream.Flush($true)
        } finally {
            $stream.Dispose()
        }
        $timer.Stop()
        $writeRate = [math]::Round($sizeMB / $timer.Elapsed.TotalSeconds, 2)

        $timer.Restart()
        $stream = [IO.File]::Open($path, 'Open', 'Read', 'Read')
        try {
            $readBuffer = New-Object byte[] (1MB)
            $total = 0L
            while (($count = $stream.Read($readBuffer, 0, $readBuffer.Length)) -gt 0) {
                $total += $count
            }
        } finally {
            $stream.Dispose()
        }
        $timer.Stop()

        [pscustomobject]@{
            Path = $Label
            WriteMBps = $writeRate
            ReadMBps = [math]::Round(($total / 1MB) / $timer.Elapsed.TotalSeconds, 2)
            SizeMB = $sizeMB
        }
    } finally {
        Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
    }
}

$credential = $Credential
$results = [Collections.Generic.List[object]]::new()

Remove-SmbMapping -LocalPath 'S:' -Force -UpdateProfile:$true -ErrorAction SilentlyContinue
foreach ($drive in 'P:','T:') {
    Remove-SmbMapping -LocalPath $drive -Force -UpdateProfile:$false -ErrorAction SilentlyContinue
}
Start-Sleep -Seconds 2

try {
    New-SmbMapping -LocalPath 'P:' -RemotePath '\\files.skygridlab.com\Share Drive' `
        -Persistent $false -RequirePrivacy $true `
        -TransportType QUIC -QuicPort 443 | Out-Null
    foreach ($leftover in @(
        '.skygrid-speedtest-0a64f5dabfc74c1ab0a8b7481f08de74.bin',
        'SkyGridSpeedTest-881ed37dac9845f0bcf8b5b3162898a8.tmp',
        'SkyGridSpeedTest-124efd4735114c5aab7d565bf3a9a8e2.tmp'
    )) {
        Remove-Item -LiteralPath (Join-Path 'P:\' $leftover) -Force -ErrorAction SilentlyContinue
    }
    try {
        $results.Add((Test-SequentialTransfer -Root 'P:\' -Label 'Public QUIC via Oracle/WireGuard'))
    } catch {
        $results.Add([pscustomobject]@{
            Path = 'Public QUIC via Oracle/WireGuard'; WriteMBps = $null; ReadMBps = $null
            SizeMB = 64; Error = $_.Exception.Message
        })
    }
    Remove-SmbMapping -LocalPath 'P:' -Force -UpdateProfile:$false
    Start-Sleep -Seconds 2

    New-SmbMapping -LocalPath 'T:' -RemotePath '\\192.168.1.154\Share Drive' `
        -Persistent $false -RequirePrivacy $true | Out-Null
    try {
        $results.Add((Test-SequentialTransfer -Root 'T:\' -Label 'Direct LAN SMB'))
    } catch {
        $results.Add([pscustomobject]@{
            Path = 'Direct LAN SMB'; WriteMBps = $null; ReadMBps = $null
            SizeMB = 64; Error = $_.Exception.Message
        })
    }
    Remove-SmbMapping -LocalPath 'T:' -Force -UpdateProfile:$false
    Start-Sleep -Seconds 2
} finally {
    Remove-SmbMapping -LocalPath 'P:' -Force -UpdateProfile:$false -ErrorAction SilentlyContinue
    Remove-SmbMapping -LocalPath 'T:' -Force -UpdateProfile:$false -ErrorAction SilentlyContinue
    New-SmbMapping -LocalPath 'S:' -RemotePath '\\files.skygridlab.com\Share Drive' `
        -Persistent $true -RequirePrivacy $true `
        -TransportType QUIC -QuicPort 443 | Out-Null
}

$results
