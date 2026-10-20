[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$RequestedBy,

    [Parameter(Mandatory)]
    [string]$RequestedBySid,

    [Parameter(Mandatory)]
    [string]$SourceAddress
)

$ErrorActionPreference = 'Stop'
$root = 'C:\ProgramData\SkyGrid\Monitoring'
$statePath = Join-Path $root 'domain-shutdown.json'
$configPath = Join-Path $root 'domain-shutdown.config.json'
$logPath = Join-Path $root 'domain-shutdown.log'

function Set-ShutdownState {
    param(
        [Parameter(Mandatory)][string]$State,
        [Parameter(Mandatory)][string]$Message,
        [bool]$Active = $true
    )

    @{
        state       = $State
        message     = $Message
        active      = $Active
        requestedBy = $RequestedBy
        updatedUtc  = [DateTime]::UtcNow.ToString('o')
    } | ConvertTo-Json -Compress | Set-Content -LiteralPath $statePath -Encoding UTF8

    "{0}`t{1}`t{2}`t{3}`t{4}" -f [DateTime]::UtcNow.ToString('o'), $State, $RequestedBy, $SourceAddress, $Message |
        Add-Content -LiteralPath $logPath -Encoding UTF8
}

function Wait-ForPoweredOff {
    param(
        [Parameter(Mandatory)][string[]]$Names,
        [Parameter(Mandatory)][int]$TimeoutSeconds
    )

    $deadline = [DateTime]::UtcNow.AddSeconds($TimeoutSeconds)
    do {
        $remaining = @(Get-VM -Name $Names -ErrorAction Stop | Where-Object PowerState -eq 'PoweredOn')
        if (-not $remaining) { return }
        Set-ShutdownState -State 'stopping-guests' -Message ("Waiting for: {0}" -f ($remaining.Name -join ', '))
        Start-Sleep -Seconds 10
    } while ([DateTime]::UtcNow -lt $deadline)

    throw "Graceful shutdown timed out for: $($remaining.Name -join ', '). No guest was force-powered off."
}

function Import-MachineCredential {
    param([Parameter(Mandatory)][string]$Path)

    Add-Type -AssemblyName System.Security -ErrorAction Stop
    $record = Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
    if (-not $record.userName -or -not $record.protectedPassword) {
        throw "Invalid machine credential record: $Path"
    }
    $cipher = [Convert]::FromBase64String([string]$record.protectedPassword)
    $plainBytes = [Security.Cryptography.ProtectedData]::Unprotect(
        $cipher,
        $null,
        [Security.Cryptography.DataProtectionScope]::LocalMachine
    )
    try {
        $plain = [Text.Encoding]::UTF8.GetString($plainBytes)
        $secure = ConvertTo-SecureString $plain -AsPlainText -Force
        return [pscredential]::new([string]$record.userName, $secure)
    }
    finally {
        if ($plainBytes) { [Array]::Clear($plainBytes, 0, $plainBytes.Length) }
        $plain = $null
    }
}

try {
    if (-not (Test-Path -LiteralPath $configPath)) { throw "Missing configuration: $configPath" }
    $config = Get-Content -LiteralPath $configPath -Raw | ConvertFrom-Json
    if (-not (Test-Path -LiteralPath $config.credentialFile)) { throw "Missing ESXi credential record: $($config.credentialFile)" }
    if (-not (Get-Module -ListAvailable -Name VMware.PowerCLI)) { throw 'VMware PowerCLI is not installed on UTIL01.' }

    Set-ShutdownState -State 'validating' -Message 'Validating ESXI01 and the powered-on VM inventory.'
    Import-Module VMware.PowerCLI -ErrorAction Stop
    Set-PowerCLIConfiguration -Scope Session -InvalidCertificateAction Ignore -ParticipateInCEIP:$false -Confirm:$false | Out-Null
    $credential = Import-MachineCredential -Path $config.credentialFile
    $server = Connect-VIServer -Server $config.esxiServer -Credential $credential -ErrorAction Stop

    try {
        $vmHost = Get-VMHost -Server $server -ErrorAction Stop | Select-Object -First 1
        if (-not $vmHost) { throw 'ESXI01 did not return a host object.' }
        if ($vmHost.ConnectionState -ne 'Connected') { throw "ESXI01 is $($vmHost.ConnectionState), not Connected." }

        $poweredOn = @(Get-VM -Server $server | Where-Object PowerState -eq 'PoweredOn')
        $allowed = @($config.shutdownGroups | ForEach-Object { @($_) }) + @($config.utilVmName)
        $unexpected = @($poweredOn | Where-Object Name -notin $allowed)
        if ($unexpected) { throw "Unexpected powered-on VMs: $($unexpected.Name -join ', '). Update the reviewed allowlist before retrying." }
        if ($config.utilVmName -notin $poweredOn.Name) { throw "UTIL01 VM '$($config.utilVmName)' is not powered on or its inventory name changed." }

        foreach ($group in $config.shutdownGroups) {
            $names = @($group)
            $targets = @(Get-VM -Name $names -Server $server -ErrorAction Stop | Where-Object PowerState -eq 'PoweredOn')
            if (-not $targets) { continue }
            Set-ShutdownState -State 'stopping-guests' -Message ("Requesting guest shutdown: {0}" -f ($targets.Name -join ', '))
            foreach ($vm in $targets) {
                if ($vm.ExtensionData.Guest.ToolsRunningStatus -ne 'guestToolsRunning') {
                    throw "VMware Tools is not running in $($vm.Name). No guest was force-powered off."
                }
                Shutdown-VMGuest -VM $vm -Confirm:$false | Out-Null
            }
            Wait-ForPoweredOff -Names $targets.Name -TimeoutSeconds ([int]$config.groupTimeoutSeconds)
        }

        $remaining = @(Get-VM -Server $server | Where-Object PowerState -eq 'PoweredOn')
        if ($remaining.Count -ne 1 -or $remaining[0].Name -ne $config.utilVmName) {
            throw "Only UTIL01 may remain powered on before maintenance mode. Still running: $($remaining.Name -join ', ')."
        }

        Set-ShutdownState -State 'entering-maintenance' -Message 'All other guests are off. ESXI01 maintenance mode is queued; UTIL01 will shut down last.'
        Set-VMHost -VMHost $vmHost -State Maintenance -Evacuate:$false -RunAsync -Confirm:$false | Out-Null
    }
    finally {
        Disconnect-VIServer -Server $server -Confirm:$false -ErrorAction SilentlyContinue
    }

    Set-ShutdownState -State 'util01-shutdown' -Message 'UTIL01 will shut down in 20 seconds. ESXI01 will complete maintenance mode afterward.'
    & shutdown.exe /s /t 20 /d p:4:1 /c 'SkyGrid administrator-requested graceful domain shutdown'
}
catch {
    Set-ShutdownState -State 'failed' -Message $_.Exception.Message -Active $false
    exit 1
}
