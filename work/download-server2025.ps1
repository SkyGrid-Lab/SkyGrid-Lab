$ErrorActionPreference = 'Stop'
$dir = (Resolve-Path (Join-Path $PSScriptRoot 'server2025')).Path
$main = Join-Path $dir 'Windows_Server_2025_EVAL_en-us.iso'
$part0 = Join-Path $dir 'ws2025.part000'
if (Test-Path -LiteralPath $main) {
    Move-Item -LiteralPath $main -Destination $part0 -Force
}
$url = 'https://software-static.download.prss.microsoft.com/dbazure/998969d5-f34g-4e03-ac9d-1f9786c66749/26100.32230.260111-0550.lt_release_svc_refresh_SERVER_EVAL_x64FRE_en-us.iso'
$total = [int64]8152356864
$start = (Get-Item -LiteralPath $part0).Length
$count = 6
$chunk = [math]::Ceiling(($total - $start) / $count)
$processes = @()
for ($i = 1; $i -le $count; $i++) {
    $rangeStart = $start + ($i - 1) * $chunk
    $rangeEnd = [math]::Min($total - 1, $rangeStart + $chunk - 1)
    $part = Join-Path $dir ('ws2025.part{0:d3}' -f $i)
    $err = Join-Path $dir ('ws2025.part{0:d3}.log' -f $i)
    $arguments = @('-L', '--fail', '--retry', '3', '--silent', '--show-error', '-r', "$rangeStart-$rangeEnd", $url, '-o', $part)
    $processes += Start-Process -FilePath 'curl.exe' -ArgumentList $arguments -WindowStyle Hidden -RedirectStandardError $err -PassThru
}
$processes | Wait-Process
foreach ($process in $processes) {
    $process.Refresh()
    if ($process.ExitCode -ne 0) {
        throw "Range download failed with exit code $($process.ExitCode)."
    }
}
$output = [IO.File]::Open($main, [IO.FileMode]::Create, [IO.FileAccess]::Write, [IO.FileShare]::None)
try {
    Get-ChildItem -LiteralPath $dir -Filter 'ws2025.part???' | Sort-Object Name | ForEach-Object {
        $inputStream = [IO.File]::OpenRead($_.FullName)
        try { $inputStream.CopyTo($output) } finally { $inputStream.Dispose() }
    }
} finally {
    $output.Dispose()
}
$actual = (Get-Item -LiteralPath $main).Length
if ($actual -ne $total) {
    throw "Combined length $actual did not match expected length $total."
}
Get-FileHash -Algorithm SHA256 -LiteralPath $main | Select-Object Algorithm, Hash, Path | ConvertTo-Json -Compress
