$ErrorActionPreference = 'Continue'

$timer = [Diagnostics.Stopwatch]::StartNew()
$items = @(Get-ChildItem -LiteralPath 'D:\Shares\Share Drive' -Force)
$timer.Stop()

[pscustomobject]@{
    LocalDirectoryItems = $items.Count
    LocalEnumerationMilliseconds = [math]::Round($timer.Elapsed.TotalMilliseconds, 1)
    CpuLoadPercent = (Get-CimInstance Win32_Processor | Measure-Object LoadPercentage -Average).Average
    FreeMemoryMB = [math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1KB)
} | Format-List

Get-CimInstance Win32_PerfFormattedData_PerfDisk_PhysicalDisk |
    Select-Object Name, AvgDiskQueueLength, DiskReadsPersec, DiskWritesPersec, PercentDiskTime |
    Format-Table -AutoSize

Get-Process | Sort-Object CPU -Descending |
    Select-Object -First 12 Name, Id, CPU, WorkingSet64 |
    Format-Table -AutoSize
