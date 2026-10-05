[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$OutputDirectory,

    [Parameter(Mandatory)]
    [string]$CredentialPath,

    [string]$Python = 'python'
)

$ErrorActionPreference = 'Stop'

function New-StrongPassword {
    $upper = 'ABCDEFGHJKLMNPQRSTUVWXYZ'.ToCharArray()
    $lower = 'abcdefghijkmnopqrstuvwxyz'.ToCharArray()
    $digits = '23456789'.ToCharArray()
    $special = '!@#$%'.ToCharArray()
    $all = $upper + $lower + $digits + $special
    $chars = [System.Collections.Generic.List[char]]::new()
    $chars.Add($upper[(Get-Random -Maximum $upper.Count)])
    $chars.Add($lower[(Get-Random -Maximum $lower.Count)])
    $chars.Add($digits[(Get-Random -Maximum $digits.Count)])
    $chars.Add($special[(Get-Random -Maximum $special.Count)])
    1..16 | ForEach-Object { $chars.Add($all[(Get-Random -Maximum $all.Count)]) }
    -join ($chars | Sort-Object { Get-Random })
}

if (-not (Test-Path -LiteralPath $CredentialPath)) {
    $password = New-StrongPassword
    $credential = [pscredential]::new(
        'SKYGRID\Administrator',
        (ConvertTo-SecureString $password -AsPlainText -Force)
    )
    $credential | Export-Clixml -LiteralPath $CredentialPath
}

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
      <UserData><AcceptEula>true</AcceptEula><FullName>SkyGrid Lab</FullName><Organization>SkyGrid Lab</Organization><ProductKey><Key>VDYBN-27WPP-V4HQT-9VMD4-VMK7H</Key><WillShowUI>Never</WillShowUI></ProductKey></UserData>
    </component>
  </settings>
  <settings pass="specialize">
    <component name="Microsoft-Windows-Shell-Setup" processorArchitecture="amd64" publicKeyToken="31bf3856ad364e35" language="neutral" versionScope="nonSxS">
      <ComputerName>{{HOST}}</ComputerName><RegisteredOwner>SkyGrid Lab</RegisteredOwner><RegisteredOrganization>SkyGrid Lab</RegisteredOrganization><TimeZone>Eastern Standard Time</TimeZone>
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
        <SynchronousCommand wcm:action="add"><Order>1</Order><Description>Run SkyGrid bootstrap</Description><CommandLine>powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$v=Get-Volume | Where-Object FileSystemLabel -eq 'SKYGRID_SEED' | Select-Object -First 1; if($v){Copy-Item ($v.DriveLetter + ':\Bootstrap.ps1') 'C:\ProgramData\SkyGrid-Bootstrap.ps1' -Force; powershell.exe -NoProfile -ExecutionPolicy Bypass -File 'C:\ProgramData\SkyGrid-Bootstrap.ps1'}"</CommandLine></SynchronousCommand>
      </FirstLogonCommands>
    </component>
  </settings>
</unattend>
'@

$bootstrapTemplate = @'
$ErrorActionPreference = 'Stop'
$HostRole = '{{ROLE}}'
$HostAddress = '{{IP}}'
$DomainName = 'ad.skygridlab.com'
$DomainNetbios = 'SKYGRID'
$Password = [Text.Encoding]::Unicode.GetString([Convert]::FromBase64String('{{PASSWORD_B64}}'))
$SecurePassword = ConvertTo-SecureString $Password -AsPlainText -Force
$DomainCredential = [pscredential]::new("$DomainNetbios\Administrator", $SecurePassword)
$TaskName = 'SkyGrid Forest Bootstrap'
$ScriptPath = 'C:\ProgramData\SkyGrid-Bootstrap.ps1'
$LogPath = 'C:\ProgramData\SkyGrid-Bootstrap.log'

Start-Transcript -Path $LogPath -Append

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

function Register-SkyGridTask {
    $action = New-ScheduledTaskAction -Execute 'PowerShell.exe' -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$ScriptPath`""
    $trigger = New-ScheduledTaskTrigger -AtStartup
    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger $trigger -User 'SYSTEM' -RunLevel Highest -Force | Out-Null
}

function Remove-SkyGridTask {
    Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false -ErrorAction SilentlyContinue
}

function Wait-SkyGridDomain {
    for ($attempt = 1; $attempt -le 180; $attempt++) {
        if ((Test-NetConnection '192.168.1.150' -Port 389 -InformationLevel Quiet -WarningAction SilentlyContinue) -and
            (Resolve-DnsName $DomainName -Server '192.168.1.150' -ErrorAction SilentlyContinue)) { return }
        Start-Sleep -Seconds 10
    }
    throw 'The first domain controller did not become ready within 30 minutes.'
}

Set-SkyGridNetwork
Enable-PSRemoting -Force
Set-Service WinRM -StartupType Automatic
Set-ItemProperty 'HKLM:\System\CurrentControlSet\Control\Terminal Server' -Name fDenyTSConnections -Value 0
Enable-NetFirewallRule -DisplayGroup 'Remote Desktop' -ErrorAction SilentlyContinue
Register-SkyGridTask
$computerSystem = Get-CimInstance Win32_ComputerSystem

if ($HostRole -eq 'DC01') {
    if ($computerSystem.DomainRole -lt 4) {
        Install-WindowsFeature AD-Domain-Services, DNS, GPMC -IncludeManagementTools | Out-Null
        Install-ADDSForest -DomainName $DomainName -DomainNetbiosName $DomainNetbios -ForestMode WinThreshold -DomainMode WinThreshold -InstallDns -SafeModeAdministratorPassword $SecurePassword -Force
        exit
    }

    Import-Module ActiveDirectory
    Import-Module DnsServer
    $forest = Get-ADForest
    if ($forest.UPNSuffixes -notcontains 'skygridlab.com') { Set-ADForest -UPNSuffixes @{ Add = 'skygridlab.com' } }
    Set-DnsServerForwarder -IPAddress @('1.1.1.1','8.8.8.8') -UseRootHint $true
    if (-not (Get-DnsServerZone -Name '1.168.192.in-addr.arpa' -ErrorAction SilentlyContinue)) {
        Add-DnsServerPrimaryZone -NetworkId '192.168.1.0/24' -ReplicationScope Forest | Out-Null
    }
    if (-not (Get-ADReplicationSubnet -Filter "Name -eq '192.168.1.0/24'" -ErrorAction SilentlyContinue)) {
        New-ADReplicationSubnet -Name '192.168.1.0/24' -Site 'Default-First-Site-Name' | Out-Null
    }
    $base = 'DC=ad,DC=skygridlab,DC=com'
    foreach ($ou in @('Servers','Workstations','Service Accounts','Administrative Accounts','Groups')) {
        if (-not (Get-ADOrganizationalUnit -LDAPFilter "(ou=$ou)" -SearchBase $base -ErrorAction SilentlyContinue)) {
            New-ADOrganizationalUnit -Name $ou -Path $base -ProtectedFromAccidentalDeletion $true | Out-Null
        }
    }
    $serversOu = "OU=Servers,$base"
    if (-not (Get-ADOrganizationalUnit -LDAPFilter '(ou=Exchange)' -SearchBase $serversOu -ErrorAction SilentlyContinue)) {
        New-ADOrganizationalUnit -Name 'Exchange' -Path $serversOu -ProtectedFromAccidentalDeletion $true | Out-Null
    }
    Remove-SkyGridTask
    'Forest configuration complete.' | Set-Content 'C:\ProgramData\SkyGrid-Forest-Ready.txt'
}
elseif ($HostRole -eq 'DC02') {
    if ($computerSystem.DomainRole -eq 2) {
        Wait-SkyGridDomain
        Add-Computer -DomainName $DomainName -Credential $DomainCredential -Force -Restart
        exit
    }
    if ($computerSystem.DomainRole -eq 3) {
        Install-WindowsFeature AD-Domain-Services, DNS, GPMC -IncludeManagementTools | Out-Null
        Install-ADDSDomainController -DomainName $DomainName -Credential $DomainCredential -InstallDns -NoGlobalCatalog:$false -SafeModeAdministratorPassword $SecurePassword -Force
        exit
    }
    if ($computerSystem.DomainRole -ge 4) {
        Remove-SkyGridTask
        'Replica domain controller configuration complete.' | Set-Content 'C:\ProgramData\SkyGrid-Replica-Ready.txt'
    }
}
else {
    if ($computerSystem.DomainRole -eq 2) {
        Wait-SkyGridDomain
        Add-Computer -DomainName $DomainName -Credential $DomainCredential -Force -Restart
        exit
    }
    if ($computerSystem.DomainRole -eq 3) {
        $features = @(
            'NET-Framework-45-Features','RPC-over-HTTP-proxy','RSAT-Clustering','RSAT-Clustering-CmdInterface',
            'RSAT-Clustering-Mgmt','RSAT-Clustering-PowerShell','Web-Mgmt-Console','WAS-Process-Model',
            'Web-Asp-Net45','Web-Basic-Auth','Web-Client-Auth','Web-Digest-Auth','Web-Dir-Browsing',
            'Web-Dyn-Compression','Web-Http-Errors','Web-Http-Logging','Web-Http-Redirect','Web-Http-Tracing',
            'Web-ISAPI-Ext','Web-ISAPI-Filter','Web-Lgcy-Mgmt-Console','Web-Metabase','Web-Mgmt-Service',
            'Web-Net-Ext45','Web-Request-Monitor','Web-Server','Web-Stat-Compression','Web-Static-Content',
            'Web-Windows-Auth','Web-WMI','Windows-Identity-Foundation','RSAT-ADDS'
        )
        Install-WindowsFeature $features -IncludeManagementTools | Out-Null
        $rawDisk = Get-Disk | Where-Object PartitionStyle -eq 'RAW' | Sort-Object Number | Select-Object -First 1
        if ($rawDisk) {
            Initialize-Disk -Number $rawDisk.Number -PartitionStyle GPT
            New-Partition -DiskNumber $rawDisk.Number -UseMaximumSize -DriveLetter D |
                Format-Volume -FileSystem NTFS -NewFileSystemLabel 'ExchangeData' -Confirm:$false | Out-Null
        }
        Remove-SkyGridTask
        'Exchange prerequisite configuration complete.' | Set-Content 'C:\ProgramData\SkyGrid-Exchange-Prereqs-Ready.txt'
    }
}

Stop-Transcript
'@

$hosts = @(
    @{ Name = 'SKYGRID-DC01'; Address = '192.168.1.150'; Role = 'DC01' },
    @{ Name = 'SKYGRID-DC02'; Address = '192.168.1.151'; Role = 'DC02' },
    @{ Name = 'SKYGRID-EX01'; Address = '192.168.1.152'; Role = 'EX01' },
    @{ Name = 'SKYGRID-EX02'; Address = '192.168.1.153'; Role = 'EX02' }
)

New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$pythonBuilder = Join-Path $PSScriptRoot 'build_seed_iso.py'

foreach ($hostSpec in $hosts) {
    $hostDir = Join-Path $OutputDirectory $hostSpec.Name
    New-Item -ItemType Directory -Path $hostDir -Force | Out-Null
    $answerPath = Join-Path $hostDir 'Autounattend.xml'
    $bootstrapPath = Join-Path $hostDir 'Bootstrap.ps1'
    $isoPath = Join-Path $OutputDirectory "$($hostSpec.Name)-seed.iso"

    $answer = $answerTemplate.Replace('{{HOST}}', $hostSpec.Name).Replace('{{PASSWORD}}', [Security.SecurityElement]::Escape($plainPassword))
    $bootstrap = $bootstrapTemplate.Replace('{{ROLE}}', $hostSpec.Role).Replace('{{IP}}', $hostSpec.Address).Replace('{{PASSWORD_B64}}', $passwordBase64)
    Set-Content -LiteralPath $answerPath -Value $answer -Encoding UTF8
    Set-Content -LiteralPath $bootstrapPath -Value $bootstrap -Encoding UTF8
    & $Python $pythonBuilder --answer $answerPath --bootstrap $bootstrapPath --output $isoPath
    if ($LASTEXITCODE -ne 0) { throw "Failed to build $isoPath" }
}

Write-Output "Created $($hosts.Count) provisioning ISOs in $OutputDirectory"
Write-Output "Bootstrap credential stored with Windows DPAPI at $CredentialPath"
