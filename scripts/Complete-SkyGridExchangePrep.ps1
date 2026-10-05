$ErrorActionPreference = 'Stop'
$log = 'C:\ProgramData\SkyGrid-ExchangePrep-Final.log'
try {
    $dataVolume = Get-Volume -FileSystemLabel 'ExchangeData' -ErrorAction SilentlyContinue
    if (-not $dataVolume) {
        $systemDiskNumber = (Get-Partition -DriveLetter C).DiskNumber
        $dataDisk = Get-Disk | Where-Object { $_.Number -ne $systemDiskNumber } | Sort-Object Number | Select-Object -First 1
        if (-not $dataDisk) { throw 'The Exchange data disk was not found.' }
        if ($dataDisk.IsOffline) {
            Set-Disk -Number $dataDisk.Number -IsOffline $false
        }
        if ($dataDisk.IsReadOnly) {
            Set-Disk -Number $dataDisk.Number -IsReadOnly $false
        }
        if ($dataDisk.PartitionStyle -eq 'RAW') {
            Initialize-Disk -Number $dataDisk.Number -PartitionStyle GPT | Out-Null
            $dataDisk = Get-Disk -Number $dataDisk.Number
        }
        $partition = Get-Partition -DiskNumber $dataDisk.Number -ErrorAction SilentlyContinue | Where-Object Type -ne 'Reserved' | Select-Object -First 1
        if (-not $partition) {
            $partition = New-Partition -DiskNumber $dataDisk.Number -UseMaximumSize -AssignDriveLetter
        }
        if (-not $partition.DriveLetter) {
            $used = (Get-Volume).DriveLetter
            $letter = @('E','F','G','H') | Where-Object { $_ -notin $used } | Select-Object -First 1
            Set-Partition -DiskNumber $dataDisk.Number -PartitionNumber $partition.PartitionNumber -NewDriveLetter $letter
            $partition = Get-Partition -DiskNumber $dataDisk.Number -PartitionNumber $partition.PartitionNumber
        }
        Format-Volume -Partition $partition -FileSystem NTFS -NewFileSystemLabel 'ExchangeData' -Confirm:$false | Out-Null
    }
    Unregister-ScheduledTask -TaskName 'SkyGrid Forest Bootstrap' -Confirm:$false -ErrorAction SilentlyContinue
    Set-Content 'C:\ProgramData\SkyGrid-Exchange-Prereqs-Ready.txt' -Value ("Exchange prerequisite configuration complete " + (Get-Date -Format o))
    Set-Content $log -Value ("SUCCESS " + (Get-Date -Format o))
}
catch {
    Set-Content $log -Value ($_ | Out-String)
    exit 1
}
