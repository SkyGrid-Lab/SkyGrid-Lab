param(
    [string]$Root = 'S:\',
    [int]$SizeMB = 8,
    [string]$Label = 'Public SMB over QUIC'
)

$ErrorActionPreference = 'Stop'

$testPath = Join-Path $Root ('SkyGridSpeedTest-' + [guid]::NewGuid().ToString('N') + '.tmp')
$buffer = New-Object byte[] (1MB)
[Random]::new(42).NextBytes($buffer)

try {
    $timer = [Diagnostics.Stopwatch]::StartNew()
    $stream = [IO.File]::Open($testPath, 'CreateNew', 'Write', 'None')
    try {
        1..$SizeMB | ForEach-Object { $stream.Write($buffer, 0, $buffer.Length) }
        $stream.Flush($true)
    } finally {
        $stream.Dispose()
    }
    $timer.Stop()
    $writeRate = [math]::Round($SizeMB / $timer.Elapsed.TotalSeconds, 2)

    $timer.Restart()
    $stream = [IO.File]::Open($testPath, 'Open', 'Read', 'Read')
    $readBuffer = New-Object byte[] (1MB)
    $total = 0L
    try {
        while (($count = $stream.Read($readBuffer, 0, $readBuffer.Length)) -gt 0) {
            $total += $count
        }
    } finally {
        $stream.Dispose()
    }
    $timer.Stop()

    [pscustomobject]@{
        Path = $Label
        SizeMB = $SizeMB
        WriteMBps = $writeRate
        ReadMBps = [math]::Round(($total / 1MB) / $timer.Elapsed.TotalSeconds, 2)
    }
} finally {
    Remove-Item -LiteralPath $testPath -Force -ErrorAction SilentlyContinue
}

$leftovers = @(Get-ChildItem $Root -Force | Where-Object Name -match 'SkyGridSpeedTest')
"LeftoverTestFiles=$($leftovers.Count)"
