$ErrorActionPreference='Stop'
$root='F:\SkyGrid-Recovery-20261224'
if($env:COMPUTERNAME -ne 'V28CM02' -or (Get-Content "$root\controller-transition.json" -Raw|ConvertFrom-Json).state -ne 'v28-primary-active'){throw 'Controller guard'}
$conn=$null
try {
    & "$root\Connect-ESXiRecovery.ps1" -KeepConnected | Out-Null
    $conn=$global:DefaultVIServer
    if(!$conn -or !$conn.IsConnected -or $conn.Name -ne '192.168.1.137'){throw 'Strict TLS session guard'}
    $hostObject=Get-VMHost -Server $conn
    $cli=Get-EsxCli -VMHost $hostObject -V2
    $paths=@($cli.storage.core.path.list.Invoke())
    $adapters=@($cli.storage.core.adapter.list.Invoke())
    $datastores=@(Get-Datastore -VMHost $hostObject)
    $devices=@(foreach($lun in Get-ScsiLun -VMHost $hostObject -LunType disk) {
        $stats=$cli.storage.core.device.stats.get.Invoke(@{device=$lun.CanonicalName})
        [ordered]@{
            serial=$lun.SerialNumber.Trim()
            failedCommands=[long]$stats.FailedCommands
            failedReads=[long]$stats.FailedReadOperations
            failedWrites=[long]$stats.FailedWriteOperations
            adapters=@($paths|Where-Object Device -eq $lun.CanonicalName|Select-Object -ExpandProperty Adapter -Unique)
            datastores=@($datastores|Where-Object {@($_.ExtensionData.Info.Vmfs.Extent.DiskName) -contains $lun.CanonicalName}|Select-Object -ExpandProperty Name)
        }
    })
    $vms=@(Get-VM -Server $conn)
    $prior=Get-Content "$root\RAID-readiness-readonly-20261225-1755.json" -Raw|ConvertFrom-Json
    $increases=@(foreach($d in $devices) {
        $old=@($prior.devices|Where-Object serial -eq $d.serial)
        if($old.Count -eq 1 -and ($d.failedCommands -gt [long]$old[0].failedCommands -or $d.failedReads -gt [long]$old[0].failedReads -or $d.failedWrites -gt [long]$old[0].failedWrites)){$d.serial}
    })
    $affected=@($devices|Where-Object serial -eq 'PHYM816201EH1P9DGN')
    $baselineExceeded=$affected.Count -ne 1 -or $affected[0].failedCommands -gt 22 -or $affected[0].failedReads -gt 20
    $result=[ordered]@{
        utc=[datetime]::UtcNow.ToString('o');hostBuild=$hostObject.Build;vmCount=$vms.Count
        poweredOff=@($vms|Where-Object PowerState -eq 'PoweredOff').Count
        devices=$devices;adapters=@($adapters|Select-Object HBAName,Driver,Description)
        pathsOnMegaRaid=@($paths|Where-Object Adapter -eq 'vmhba2').Count
        increasedSince1755=$increases;fullVmPackagesVerified=10;totalVmPackages=11
        affectedSsdBaselineCommands=22;affectedSsdBaselineReads=20
        affectedSsdBaselineExceeded=$baselineExceeded
        migrationReady=$false;storageChanges=0
    }
    $dest="$root\RAID-readiness-readonly-$([datetime]::UtcNow.ToString('yyyyMMdd-HHmmss')).json"
    if(Test-Path $dest){throw 'Receipt exists'}
    $result|ConvertTo-Json -Depth 6|Set-Content $dest -Encoding utf8
    $result|ConvertTo-Json -Depth 6
} finally {if($conn){Disconnect-VIServer -Server $conn -Confirm:$false|Out-Null}}
