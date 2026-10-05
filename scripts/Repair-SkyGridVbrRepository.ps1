$ErrorActionPreference='Stop'
if($env:COMPUTERNAME -ne 'SKYGRID-VBR01'){throw 'Wrong target server'}
$disks=@(Get-Disk | Where-Object {$_.Size -gt 1900GB -and $_.Size -lt 2100GB})
if($disks.Count -ne 1 -or $disks[0].IsBoot -or $disks[0].IsSystem){throw 'Repository disk identity is ambiguous'}
$disk=$disks[0]
$volume=Get-Volume -DriveLetter R -ErrorAction SilentlyContinue
if($volume){
 if($volume.FileSystemLabel -ne 'SkyGridBackups' -or $volume.FileSystem -ne 'ReFS' -or (Get-Partition -DriveLetter R).DiskNumber -ne $disk.Number){throw 'R: already belongs to another volume'}
}else{
 if($disk.PartitionStyle -ne 'GPT'){throw 'Expected previously initialized GPT repository disk'}
 $parts=@(Get-Partition -DiskNumber $disk.Number -ErrorAction SilentlyContinue)
 if(@($parts | Where-Object {$_.Type -ne 'Reserved'}).Count){throw 'Repository already contains a partition; inspect before changing it'}
 $partition=New-Partition -DiskNumber $disk.Number -UseMaximumSize -DriveLetter R
 $partition | Format-Volume -FileSystem ReFS -AllocationUnitSize 65536 -NewFileSystemLabel SkyGridBackups -Confirm:$false | Out-Null
}
New-Item -ItemType Directory R:\Backups -Force | Out-Null
& icacls.exe R:\Backups /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'BUILTIN\Administrators:(OI)(CI)F' | Out-Null
if($LASTEXITCODE){throw 'Repository ACL update failed'}
[pscustomobject]@{Name=$env:COMPUTERNAME;Address='192.168.1.156';DomainJoined=(Get-CimInstance Win32_ComputerSystem).PartOfDomain;Repository='R:\Backups';VeeamInstalled=[bool](Get-Service VeeamBackupSvc -ErrorAction SilentlyContinue);Volume=(Get-Volume -DriveLetter R | Select-Object FileSystem,FileSystemLabel,Size,SizeRemaining)} | ConvertTo-Json -Depth 4 | Set-Content C:\ProgramData\SkyGrid-Vbr01-Ready.json
Get-Content C:\ProgramData\SkyGrid-Vbr01-Ready.json
