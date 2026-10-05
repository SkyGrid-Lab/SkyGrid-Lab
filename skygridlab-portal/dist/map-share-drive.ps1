$ErrorActionPreference = 'Stop'

$driveName = 'S:'
$sharePath = '\\files.skygridlab.com\Share Drive'

if (Get-SmbMapping -LocalPath $driveName -ErrorAction SilentlyContinue) {
    Write-Host "$driveName is already mapped."
    exit 0
}

New-SmbMapping -LocalPath $driveName -RemotePath $sharePath -TransportType QUIC -Persistent $true -RequirePrivacy $true | Out-Null
Write-Host "Mapped $sharePath to $driveName over SMB over QUIC."
