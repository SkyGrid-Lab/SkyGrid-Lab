function Invoke-SkyGridDomainShutdownRequest {
    param(
        [Parameter(Mandatory)]$Context,
        [Parameter(Mandatory)]$Session,
        [Parameter(Mandatory)][string]$Root
    )

    if ($Context.Request.RemoteEndPoint.Address.ToString() -ne '10.90.0.1') {
        Send-Json $Context 403 @{ error = 'Use the HTTPS portal' }
        return
    }

    $statePath = Join-Path $Root 'domain-shutdown.json'
    if ($Context.Request.HttpMethod -eq 'GET') {
        if (Test-Path -LiteralPath $statePath) {
            $state = Get-Content -LiteralPath $statePath -Raw | ConvertFrom-Json
        }
        else {
            $state = @{ state = 'ready'; message = 'Ready for a graceful domain shutdown.'; active = $false }
        }
        Send-Json $Context 200 $state
        return
    }

    if ($Context.Request.HttpMethod -ne 'POST') {
        Send-Json $Context 405 @{ error = 'Method not allowed' }
        return
    }

    $data = Read-Json $Context
    if ([string]$data.confirm -cne 'SHUT DOWN DOMAIN') {
        Send-Json $Context 400 @{ error = 'Invalid confirmation' }
        return
    }

    if (Test-Path -LiteralPath $statePath) {
        $current = Get-Content -LiteralPath $statePath -Raw | ConvertFrom-Json
        if ($current.active) {
            Send-Json $Context 409 @{ error = 'A domain shutdown is already running.' }
            return
        }
    }

    $sourceAddress = [string]$Context.Request.Headers['X-SkyGrid-Client-IP']
    if (-not $sourceAddress) { $sourceAddress = 'unknown' }
    @{
        state       = 'starting'
        message     = 'Graceful domain shutdown accepted.'
        active      = $true
        requestedBy = $Session.name
        updatedUtc  = [DateTime]::UtcNow.ToString('o')
    } | ConvertTo-Json -Compress | Set-Content -LiteralPath $statePath -Encoding UTF8

    Start-Process powershell.exe -WindowStyle Hidden -ArgumentList @(
        '-NoProfile',
        '-ExecutionPolicy', 'Bypass',
        '-File', (Join-Path $Root 'Invoke-SkyGridDomainShutdown.ps1'),
        '-RequestedBy', [string]$Session.name,
        '-RequestedBySid', [string]$Session.sid,
        '-SourceAddress', $sourceAddress
    )

    Send-Json $Context 202 @{
        state   = 'starting'
        message = 'Shutdown sequence started. Monitoring will become unavailable when UTIL01 stops.'
        active  = $true
    }
}
