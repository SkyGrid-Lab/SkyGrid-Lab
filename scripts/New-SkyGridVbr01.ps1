$ErrorActionPreference='Stop'
$base=Split-Path $PSScriptRoot
$vm='SKYGRID-VBR01'
$stage='C:\ProgramData\SkyGrid\Provisioning\VBR01'
New-Item -ItemType Directory -Path $stage -Force | Out-Null
$owner=[Security.Principal.WindowsIdentity]::GetCurrent().Name
& icacls.exe $stage /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'BUILTIN\Administrators:(OI)(CI)F' "${owner}:(OI)(CI)F" | Out-Null
if($LASTEXITCODE){throw 'Cannot secure provisioning folder'}
$credentialPath='C:\ProgramData\SkyGrid\Credentials\skygridlab-vbr01-local.clixml'
if(-not(Test-Path $credentialPath)){
 $bytes=New-Object byte[] 32
 $rng=[Security.Cryptography.RandomNumberGenerator]::Create();$rng.GetBytes($bytes);$rng.Dispose()
 $password='Aa9!'+[Convert]::ToBase64String($bytes)
 [pscredential]::new('Administrator',(ConvertTo-SecureString $password -AsPlainText -Force)) | Export-Clixml $credentialPath
}
$local=Import-Clixml $credentialPath
$source=Get-Content "$PSScriptRoot\New-SkyGridUtil01Media.ps1" -Raw
$start=$source.IndexOf('$answerTemplate = @''')+20
$end=$source.IndexOf("'@",$start)
$answer=$source.Substring($start,$end-$start).Trim()
$answer=$answer.Replace('SKYGRID-UTIL01',$vm).Replace('{{PASSWORD}}',[Security.SecurityElement]::Escape($local.GetNetworkCredential().Password))
$bootstrap=@'
$ErrorActionPreference='Stop'
Start-Transcript C:\ProgramData\SkyGrid-Vbr01-Bootstrap.log -Append
$adapter=Get-NetAdapter | Where-Object Status -ne 'Disabled' | Sort-Object ifIndex | Select-Object -First 1
Set-NetIPInterface -InterfaceIndex $adapter.ifIndex -Dhcp Disabled
Get-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue | Remove-NetIPAddress -Confirm:$false -ErrorAction SilentlyContinue
Get-NetRoute -InterfaceIndex $adapter.ifIndex -DestinationPrefix '0.0.0.0/0' -ErrorAction SilentlyContinue | Remove-NetRoute -Confirm:$false -ErrorAction SilentlyContinue
New-NetIPAddress -InterfaceIndex $adapter.ifIndex -IPAddress '192.168.1.156' -PrefixLength 24 -DefaultGateway '192.168.1.1' | Out-Null
Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ServerAddresses '192.168.1.150','192.168.1.151'
Set-DnsClient -InterfaceIndex $adapter.ifIndex -ConnectionSpecificSuffix 'ad.skygridlab.com'
Set-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon' AutoAdminLogon '0'
Remove-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon' DefaultPassword -ErrorAction SilentlyContinue
Set-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server' fDenyTSConnections 0
Enable-NetFirewallRule -DisplayGroup 'Remote Desktop'
Get-NetFirewallRule -DisplayGroup 'Remote Desktop' | Get-NetFirewallAddressFilter | Set-NetFirewallAddressFilter -RemoteAddress '192.168.1.0/24'
Set-SmbServerConfiguration -EnableSMB1Protocol $false -Confirm:$false
# Only initialize the freshly provisioned 2 TB repository disk, never an existing volume.
$disk=Get-Disk | Where-Object { $_.PartitionStyle -eq 'RAW' -and $_.Size -gt 1900GB -and $_.Size -lt 2100GB }
if(@($disk).Count -ne 1){throw 'Expected exactly one new 2 TB repository disk'}
$disk | Initialize-Disk -PartitionStyle GPT -PassThru | New-Partition -UseMaximumSize -DriveLetter R | Format-Volume -FileSystem ReFS -AllocationUnitSize 65536 -NewFileSystemLabel SkyGridBackups -Confirm:$false | Out-Null
New-Item -ItemType Directory R:\Backups -Force | Out-Null
& icacls.exe R:\Backups /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'BUILTIN\Administrators:(OI)(CI)F' | Out-Null
[pscustomobject]@{Name=$env:COMPUTERNAME;Address='192.168.1.156';DomainJoined=$false;Repository='R:\Backups';VeeamInstalled=$false} | ConvertTo-Json | Set-Content C:\ProgramData\SkyGrid-Vbr01-Ready.json
Stop-Transcript
'@
Set-Content "$stage\Autounattend.xml" $answer -Encoding UTF8
$bootstrap=$bootstrap.Replace("Stop-Transcript",(Get-Content "$PSScriptRoot\Install-SkyGridVbrTools.ps1" -Raw)+"`r`nStop-Transcript")
Set-Content "$stage\Bootstrap.ps1" $bootstrap -Encoding UTF8
$env:PYTHONPATH="$base\work\python-packages"
& 'C:\Users\hunte\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe' "$PSScriptRoot\build_seed_iso.py" --answer "$stage\Autounattend.xml" --bootstrap "$stage\Bootstrap.ps1" --output "$stage\SKYGRID-VBR01-seed.iso"
if($LASTEXITCODE){throw 'Seed ISO build failed'}
$vc=Import-Clixml 'C:\ProgramData\SkyGrid\Credentials\skygridlab-vcenter.clixml'
$env:GOVC_URL='https://192.168.1.135';$env:GOVC_USERNAME=$vc.UserName;$env:GOVC_PASSWORD=$vc.GetNetworkCredential().Password
$env:GOVC_INSECURE='false';$env:GOVC_TLS_CA_CERTS=(Resolve-Path "$base\work\vcenter-leaf.pem").Path;$env:GOVC_PERSIST_SESSION='false'
$govc="$base\tools\govc\govc.exe"
try {
 $existing=& $govc find '/LIVE LAUGH COMM/vm/skygridlab.com' -type m -name $vm
 if($existing){throw 'VBR01 already exists; refusing to reprovision'}
 if(Test-Connection '192.168.1.156' -Count 1 -Quiet){throw 'Proposed IP already responds; stop for address review'}
 & $govc datastore.upload "$stage\SKYGRID-VBR01-seed.iso" skygridlab.com/SKYGRID-VBR01-seed.iso
 if($LASTEXITCODE){throw 'Seed upload failed'}
 & $govc vm.create '-on=false' -ds vsanDatastore -host 192.168.1.134 -folder '/LIVE LAUGH COMM/vm/skygridlab.com' -g windows9Server64Guest -firmware efi -c 8 -m 24576 -net 'VM Network' '-net.adapter' e1000e -disk 200G '-disk.controller' lsilogic-sas -iso skygridlab.com/Windows_Server_2025_EVAL_en-us.iso -annotation 'SkyGrid Veeam backup server. Workgroup isolation. Initial repository on same vSAN; no independent copy yet.' $vm
 if($LASTEXITCODE){throw 'VM creation failed'}
 & $govc vm.disk.create -vm $vm -name $vm/repository -size 2T
 if($LASTEXITCODE){throw 'Repository disk failed'}
 $seedDevice=(& $govc device.cdrom.add -vm $vm).Trim()
 if($LASTEXITCODE){throw 'Seed CD creation failed'}
 & $govc device.cdrom.insert -vm $vm -device $seedDevice skygridlab.com/SKYGRID-VBR01-seed.iso
 if($LASTEXITCODE){throw 'Seed mount failed; inspect device IDs'}
 & $govc vm.power -on $vm
 if($LASTEXITCODE){throw 'VM start failed'}
 & $govc vm.info $vm
} finally {Remove-Item Env:\GOVC_PASSWORD -ErrorAction SilentlyContinue}

