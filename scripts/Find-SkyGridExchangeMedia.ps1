$out = @()
foreach ($drive in Get-CimInstance Win32_LogicalDisk) {
    $out += "Drive=$($drive.DeviceID) Type=$($drive.DriveType) Label=$($drive.VolumeName)"
    if ($drive.DriveType -eq 5) {
        $out += Get-ChildItem ($drive.DeviceID + '\') -Force -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName
        $out += Get-ChildItem ($drive.DeviceID + '\') -Filter '*ucma*' -Recurse -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName
    }
}
$out | Set-Content 'C:\ProgramData\SkyGrid-ExchangeMedia.txt'
