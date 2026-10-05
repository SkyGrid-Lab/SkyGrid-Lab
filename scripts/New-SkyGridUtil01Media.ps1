[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$OutputDirectory,

    [Parameter(Mandatory)]
    [string]$CredentialPath,

    [string]$Python = 'python'
)

$ErrorActionPreference = 'Stop'
$credential = Import-Clixml -LiteralPath $CredentialPath
$plainPassword = $credential.GetNetworkCredential().Password
$passwordBase64 = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($plainPassword))

$answerTemplate = @'
<?xml version="1.0" encoding="utf-8"?>
<unattend xmlns="urn:schemas-microsoft-com:unattend">
  <settings pass="windowsPE">
    <component name="Microsoft-Windows-International-Core-WinPE" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS" xmlns:wcm="http://schemas.microsoft.com/WMIConfig/2002/State">
      <SetupUILanguage><UILanguage>en-US</UILanguage></SetupUILanguage>
      <InputLocale>en-US</InputLocale><SystemLocale>en-US</SystemLocale><UILanguage>en-US</UILanguage><UserLocale>en-US</UserLocale>
    </component>
    <component name="Microsoft-Windows-Setup" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS" xmlns:wcm="http://schemas.microsoft.com/WMIConfig/2002/State">
      <DiskConfiguration>
        <Disk wcm:action="add">
          <DiskID>0</DiskID><WillWipeDisk>true</WillWipeDisk>
          <CreatePartitions>
            <CreatePartition wcm:action="add"><Order>1</Order><Size>100</Size><Type>EFI</Type></CreatePartition>
            <CreatePartition wcm:action="add"><Order>2</Order><Size>16</Size><Type>MSR</Type></CreatePartition>
            <CreatePartition wcm:action="add"><Order>3</Order><Extend>true</Extend><Type>Primary</Type></CreatePartition>
          </CreatePartitions>
          <ModifyPartitions>
            <ModifyPartition wcm:action="add"><Format>FAT32</Format><Label>System</Label><Order>1</Order><PartitionID>1</PartitionID></ModifyPartition>
            <ModifyPartition wcm:action="add"><Format>NTFS</Format><Label>Windows</Label><Letter>C</Letter><Order>2</Order><PartitionID>3</PartitionID></ModifyPartition>
          </ModifyPartitions>
        </Disk>
      </DiskConfiguration>
      <ImageInstall><OSImage><InstallFrom><MetaData wcm:action="add"><Key>/IMAGE/INDEX</Key><Value>2</Value></MetaData></InstallFrom><InstallTo><DiskID>0</DiskID><PartitionID>3</PartitionID></InstallTo><WillShowUI>OnError</WillShowUI></OSImage></ImageInstall>
      <UserData><AcceptEula>true</AcceptEula><FullName>SkyGrid Lab</FullName><Organization>SkyGrid Lab</Organization></UserData>
    </component>
  </settings>
  <settings pass="specialize">
    <component name="Microsoft-Windows-Shell-Setup" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS">
      <ComputerName>SKYGRID-UTIL01</ComputerName><RegisteredOwner>SkyGrid Lab</RegisteredOwner><RegisteredOrganization>SkyGrid Lab</RegisteredOrganization><TimeZone>Eastern Standard Time</TimeZone>
    </component>
  </settings>
  <settings pass="oobeSystem">
    <component name="Microsoft-Windows-International-Core" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS">
      <InputLocale>en-US</InputLocale><SystemLocale>en-US</SystemLocale><UILanguage>en-US</UILanguage><UserLocale>en-US</UserLocale>
    </component>
    <component name="Microsoft-Windows-Shell-Setup" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS" xmlns:wcm="http://schemas.microsoft.com/WMIConfig/2002/State">
      <UserAccounts><AdministratorPassword><Value>{{PASSWORD}}</Value><PlainText>true</PlainText></AdministratorPassword></UserAccounts>
      <AutoLogon><Password><Value>{{PASSWORD}}</Value><PlainText>true</PlainText></Password><Enabled>true</Enabled><LogonCount>1</LogonCount><Username>Administrator</Username></AutoLogon>
      <OOBE><HideEULAPage>true</HideEULAPage><HideLocalAccountScreen>true</HideLocalAccountScreen><HideOnlineAccountScreens>true</HideOnlineAccountScreens><NetworkLocation>Work</NetworkLocation><ProtectYourPC>3</ProtectYourPC><SkipMachineOOBE>true</SkipMachineOOBE><SkipUserOOBE>true</SkipUserOOBE></OOBE>
      <FirstLogonCommands>
        <SynchronousCommand wcm:action="add"><Order>1</Order><Description>Run SkyGrid UTIL01 bootstrap</Description><CommandLine>powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$v=Get-Volume | Where-Object FileSystemLabel -eq 'SKYGRID_SEED' | Select-Object -First 1; if($v){Copy-Item ($v.DriveLetter + ':\Bootstrap.ps1') 'C:\ProgramData\SkyGrid-Util01-Bootstrap.ps1' -Force; powershell.exe -NoProfile -ExecutionPolicy Bypass -File 'C:\ProgramData\SkyGrid-Util01-Bootstrap.ps1'}"</CommandLine></SynchronousCommand>
      </FirstLogonCommands>
    </component>
  </settings>
</unattend>
'@

$bootstrapTemplate = @'
$ErrorActionPreference = 'Stop'
$DomainName = 'ad.skygridlab.com'
$DomainNetbios = 'SKYGRID'
$HostAddress = '192.168.1.154'
$Password = [Text.Encoding]::Unicode.GetString([Convert]::FromBase64String('{{PASSWORD_B64}}'))
$SecurePassword = ConvertTo-SecureString $Password -AsPlainText -Force
$DomainCredential = [pscredential]::new("$DomainNetbios\Administrator", $SecurePassword)
$TaskName = 'SkyGrid UTIL01 Bootstrap'
$ScriptPath = 'C:\ProgramData\SkyGrid-Util01-Bootstrap.ps1'
$LogPath = 'C:\ProgramData\SkyGrid-Util01-Bootstrap.log'

Start-Transcript -Path $LogPath -Append

function Register-SkyGridTask {
    $action = New-ScheduledTaskAction -Execute 'PowerShell.exe' -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$ScriptPath`""
    $trigger = New-ScheduledTaskTrigger -AtStartup
    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger -User 'SYSTEM' -RunLevel Highest -Force | Out-Null
}

function Set-SkyGridNetwork {
    $adapter = Get-NetAdapter | Where-Object Status -ne 'Disabled' | Sort-Object ifIndex | Select-Object -First 1
    if (-not $adapter) { throw 'No enabled network adapter was found.' }
    Get-NetIPAddress -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue |
        Where-Object PrefixOrigin -ne 'WellKnown' | Remove-NetIPAddress -Confirm:$false -ErrorAction SilentlyContinue
    Get-NetRoute -InterfaceIndex $adapter.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue |
        Where-Object DestinationPrefix -eq '0.0.0.0/0' | Remove-NetRoute -Confirm:$false -ErrorAction SilentlyContinue
    New-NetIPAddress -InterfaceIndex $adapter.ifIndex -IPAddress $HostAddress -PrefixLength 24 -DefaultGateway '192.168.1.1' -ErrorAction SilentlyContinue | Out-Null
    Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ServerAddresses @('192.168.1.150','192.168.1.151')
}

Set-SkyGridNetwork
Enable-PSRemoting -Force
Set-Service WinRM -StartupType Automatic
Set-ItemProperty 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name fDenyTSConnections -Value 0
Enable-NetFirewallRule -DisplayGroup 'Remote Desktop' -ErrorAction SilentlyContinue
Register-SkyGridTask

$computerSystem = Get-CimInstance Win32_ComputerSystem
if (-not $computerSystem.PartOfDomain) {
    for ($attempt = 1; $attempt -le 120; $attempt++) {
        if (Test-NetConnection '192.168.1.150' -Port 389 -InformationLevel Quiet -WarningAction SilentlyContinue) { break }
        Start-Sleep -Seconds 10
    }
    Add-Computer -DomainName $DomainName -OUPath 'OU=Servers,DC=ad,DC=skygridlab,DC=com' -Credential $DomainCredential -Force -Restart
    exit
}

Install-WindowsFeature FS-FileServer,FS-Data-Deduplication,RSAT-AD-PowerShell -IncludeManagementTools | Out-Null
Import-Module ActiveDirectory

$groupOu = 'OU=Groups,DC=ad,DC=skygridlab,DC=com'
foreach ($group in @(
    @{Name='SG-ShareDrive-RW';Description='Modify access to the SkyGrid shared drive'},
    @{Name='SG-ShareDrive-Admins';Description='Administrative access to the SkyGrid shared drive'}
)) {
    if (-not (Get-ADGroup -Filter "SamAccountName -eq '$($group.Name)'" -ErrorAction SilentlyContinue)) {
        New-ADGroup -Name $group.Name -SamAccountName $group.Name -GroupCategory Security -GroupScope Global -Path $groupOu -Description $group.Description -Credential $DomainCredential | Out-Null
    }
}
Add-ADGroupMember -Identity 'SG-ShareDrive-Admins' -Members 'hunter.adams.da' -Credential $DomainCredential -ErrorAction SilentlyContinue
Add-ADGroupMember -Identity 'SG-ShareDrive-RW' -Members 'Domain Users' -Credential $DomainCredential -ErrorAction SilentlyContinue

$rawDisk = Get-Disk | Where-Object PartitionStyle -eq 'RAW' | Sort-Object Size -Descending | Select-Object -First 1
if ($rawDisk) {
    Initialize-Disk -Number $rawDisk.Number -PartitionStyle GPT
    New-Partition -DiskNumber $rawDisk.Number -UseMaximumSize -DriveLetter D |
        Format-Volume -FileSystem NTFS -NewFileSystemLabel 'SkyGridData' -AllocationUnitSize 65536 -Confirm:$false | Out-Null
}

$sharePath = 'D:\Shares\Share Drive'
New-Item -ItemType Directory -Path $sharePath -Force | Out-Null
$acl = Get-Acl $sharePath
$acl.SetAccessRuleProtection($true, $false)
foreach ($rule in @(
    [Security.AccessControl.FileSystemAccessRule]::new('SYSTEM','FullControl','ContainerInherit,ObjectInherit','None','Allow'),
    [Security.AccessControl.FileSystemAccessRule]::new('SKYGRID\Domain Admins','FullControl','ContainerInherit,ObjectInherit','None','Allow'),
    [Security.AccessControl.FileSystemAccessRule]::new('SKYGRID\SG-ShareDrive-Admins','FullControl','ContainerInherit,ObjectInherit','None','Allow'),
    [Security.AccessControl.FileSystemAccessRule]::new('SKYGRID\SG-ShareDrive-RW','Modify','ContainerInherit,ObjectInherit','None','Allow')
)) { $acl.AddAccessRule($rule) }
Set-Acl -Path $sharePath -AclObject $acl

if (-not (Get-SmbShare -Name 'Share Drive' -ErrorAction SilentlyContinue)) {
    New-SmbShare -Name 'Share Drive' -Path $sharePath -FullAccess 'SKYGRID\Domain Admins','SKYGRID\SG-ShareDrive-Admins' -ChangeAccess 'SKYGRID\SG-ShareDrive-RW' -EncryptData $true | Out-Null
}
Set-SmbServerConfiguration -EnableSMB1Protocol $false -RequireSecuritySignature $true -EncryptData $true -Confirm:$false
Set-SmbServerConfiguration -EnableSMBQUIC $true -Confirm:$false -ErrorAction SilentlyContinue
Enable-NetFirewallRule -DisplayGroup 'File and Printer Sharing' -ErrorAction SilentlyContinue
Get-NetFirewallRule -DisplayGroup 'File and Printer Sharing' -ErrorAction SilentlyContinue |
    Get-NetFirewallAddressFilter | Set-NetFirewallAddressFilter -RemoteAddress 'LocalSubnet'

Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false -ErrorAction SilentlyContinue
[pscustomobject]@{
    ComputerName = $env:COMPUTERNAME
    Domain = $computerSystem.Domain
    Address = $HostAddress
    Share = '\\SKYGRID-UTIL01\Share Drive'
    OperatingSystem = (Get-CimInstance Win32_OperatingSystem).Caption
} | ConvertTo-Json | Set-Content 'C:\ProgramData\SkyGrid-Util01-Ready.json'
Stop-Transcript
'@

New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$answerPath = Join-Path $OutputDirectory 'Autounattend.xml'
$bootstrapPath = Join-Path $OutputDirectory 'Bootstrap.ps1'
$isoPath = Join-Path (Split-Path $OutputDirectory -Parent) 'SKYGRID-UTIL01-seed.iso'
$answer = $answerTemplate.Replace('{{PASSWORD}}', [Security.SecurityElement]::Escape($plainPassword))
$bootstrap = $bootstrapTemplate.Replace('{{PASSWORD_B64}}', $passwordBase64)
Set-Content -LiteralPath $answerPath -Value $answer -Encoding UTF8
Set-Content -LiteralPath $bootstrapPath -Value $bootstrap -Encoding UTF8
& $Python (Join-Path $PSScriptRoot 'build_seed_iso.py') --answer $answerPath --bootstrap $bootstrapPath --output $isoPath
if ($LASTEXITCODE -ne 0) { throw "Failed to build $isoPath" }
Write-Output $isoPath
