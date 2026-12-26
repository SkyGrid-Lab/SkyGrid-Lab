param(
    [string]$BackupRoot='F:\SkyGrid-Recovery-20261224',
    [switch]$StartShutdown
)
$ErrorActionPreference='Stop'
if([Environment]::MachineName -ne 'V28CM02'){throw 'Local-host guard'}
$transition=Get-Content -LiteralPath (Join-Path $BackupRoot 'controller-transition.json') -Raw|ConvertFrom-Json
if($transition.state -ne 'v28-primary-active'){throw 'Single-primary guard'}
$ready=Get-Content -LiteralPath (Join-Path $BackupRoot 'domain-restore-readiness-20261226.json') -Raw|ConvertFrom-Json
$portable=Get-Content -LiteralPath (Join-Path $BackupRoot 'portable-recovery-independent-readback-20261226.json') -Raw|ConvertFrom-Json
if(!$portable.passphraseReadbackAuthenticated){throw 'Recovery-key guard'}
$stamp=[datetime]::UtcNow.ToString('yyyyMMdd-HHmmss')
$receipt=Join-Path $BackupRoot "esxi-graceful-shutdown-raid5-$stamp.json"
if(Test-Path -LiteralPath $receipt){throw 'Receipt exists'}
$expected=@(@('PHYM8162006C1P9DGN','PHYM816200CQ1P9DGN','PHYM816200E61P9DGN','PHYM816201EH1P9DGN')|Sort-Object)
$conn=$null
try{
    & (Join-Path $BackupRoot 'Connect-ESXiRecovery.ps1') -KeepConnected|Out-Null
    $conn=$global:DefaultVIServer
    if(!$conn -or !$conn.IsConnected -or $conn.Name -ne '192.168.1.137'){throw 'Strict-TLS host guard'}
    $hosts=@(Get-VMHost -Server $conn)
    if($hosts.Count -ne 1 -or $hosts[0].Name -ne '192.168.1.137' -or $hosts[0].PowerState -ne 'PoweredOn'){throw 'Exact powered-on ESXI01 endpoint guard'}
    $vms=@(Get-VM -Server $conn)
    if($vms.Count -ne 11 -or @($vms|Where-Object PowerState -ne 'PoweredOff').Count){throw 'All 11 production VMs must be powered off'}
    $tasks=@(Get-Task -Server $conn -Status Running -ErrorAction Stop)
    if($tasks.Count){throw 'An ESXi task is running'}
    $ds=@(Get-Datastore -VMHost $hosts[0]|Where-Object Name -eq 'DATASTORE')
    if($ds.Count -ne 1){throw 'Exact source datastore guard'}
    $canonical=@($ds[0].ExtensionData.Info.Vmfs.Extent|ForEach-Object {$_.DiskName})
    $luns=@(Get-ScsiLun -VMHost $hosts[0] -LunType disk)
    $data=@(foreach($lun in $luns){$names=@($canonical|Where-Object {$_ -eq $lun.CanonicalName});if($names.Count){$lun.SerialNumber.Trim()}})
    if(@(Compare-Object $expected ($data|Sort-Object)).Count){throw 'DATASTORE physical serial guard'}
    $result=[ordered]@{utc=[datetime]::UtcNow.ToString('o');target='ESXI01';endpoint='192.168.1.137';
        sourceDatastore='DATASTORE';sourceDatastoreSerials=$data|Sort-Object;poweredOffVMs=$vms.Count;
        runningTasks=0;force=$false;raidInitialization=$false;productionChangesBeforeShutdown=0;
        currentScopeRecoverySets=$ready.currentScopeRecoverySets;portableRecoveryVerified=$portable.passphraseReadbackAuthenticated;
        maintenanceModeVerified=[bool]$hosts[0].ExtensionData.Runtime.InMaintenanceMode;
        action=if($StartShutdown){'preflight-passed-shutdown-request-pending'}else{'preflight-passed-no-shutdown-requested'}}
    [IO.File]::WriteAllText($receipt,($result|ConvertTo-Json -Depth 4),[Text.UTF8Encoding]::new($false))
    if(!$StartShutdown){$result|ConvertTo-Json -Compress;return}
    if(!$hosts[0].ExtensionData.Runtime.InMaintenanceMode){
        $result.action='entering-maintenance-mode-no-running-vms'
        [IO.File]::WriteAllText($receipt,($result|ConvertTo-Json -Depth 4),[Text.UTF8Encoding]::new($false))
        Set-VMHost -VMHost $hosts[0] -Server $conn -State Maintenance -Confirm:$false -ErrorAction Stop|Out-Null
        $hosts=@(Get-VMHost -Server $conn)
        if($hosts.Count -ne 1 -or !$hosts[0].ExtensionData.Runtime.InMaintenanceMode){throw 'Graceful maintenance-mode transition did not verify'}
        $result.maintenanceModeVerified=$true
    }
    $task=Stop-VMHost -VMHost $hosts[0] -Server $conn -RunAsync -Confirm:$false -ErrorAction Stop
    $result.action='graceful-shutdown-requested-no-force'
    $result.taskState=[string]$task.State
    $result.taskId=[string]$task.Id
    [IO.File]::WriteAllText($receipt,($result|ConvertTo-Json -Depth 4),[Text.UTF8Encoding]::new($false))
    $deadline=[datetime]::UtcNow.AddSeconds(60)
    while([datetime]::UtcNow -lt $deadline){
        try{$current=Get-Task -Id $task.Id -Server $conn -ErrorAction Stop;$result.taskState=[string]$current.State}
        catch{$result.action='shutdown-submitted-management-session-ended';break}
        if($current.State -in @('Success','Error','Stopped')){break}
        Start-Sleep -Seconds 2
    }
    [IO.File]::WriteAllText($receipt,($result|ConvertTo-Json -Depth 4),[Text.UTF8Encoding]::new($false))
    $result|ConvertTo-Json -Compress
}finally{
    if($conn -and $conn.IsConnected){Disconnect-VIServer -Server $conn -Confirm:$false|Out-Null}
}
