$ErrorActionPreference = 'Stop'

Import-Module ActiveDirectory
Import-Module GroupPolicy

$domain = Get-ADDomain
$gpoName = 'SkyGrid - Role-Based Desktop Branding'
$sysvolRoot = "C:\Windows\SYSVOL\sysvol\$($domain.DNSRoot)\scripts\SkyGrid"
$gpo = Get-GPO -Name $gpoName
$link = (Get-GPInheritance -Target $domain.DistinguishedName).GpoLinks |
    Where-Object DisplayName -eq $gpoName
$run = Get-GPRegistryValue -Name $gpoName -Key 'HKCU\Software\Microsoft\Windows\CurrentVersion\Run' -ValueName 'SkyGridWallpaper'
$lock = Get-GPRegistryValue -Name $gpoName -Key 'HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\ActiveDesktop' -ValueName 'NoChangingWallPaper'
$permissions = Get-GPPermission -Name $gpoName -All |
    Select-Object @{N='Trustee';E={$_.Trustee.Name}}, Permission

$dcView = [pscustomobject]@{
    DC = $env:COMPUTERNAME
    Id = $gpo.Id
    UserVersion = $gpo.User.DSVersion
    UserSysvolVersion = $gpo.User.SysvolVersion
    ComputerVersion = $gpo.Computer.DSVersion
    ComputerSysvolVersion = $gpo.Computer.SysvolVersion
}

[pscustomobject]@{
    GpoName = $gpo.DisplayName
    GpoId = $gpo.Id
    GpoStatus = $gpo.GpoStatus.ToString()
    LinkEnabled = [bool]$link.Enabled
    LinkOrder = $link.Order
    RunPolicyState = $run.PolicyState.ToString()
    RunCommand = $run.Value
    LockPolicyState = $lock.PolicyState.ToString()
    LockValue = $lock.Value
    Permissions = $permissions
    DomainControllerView = $dcView
    Files = Get-ChildItem -LiteralPath $sysvolRoot -Recurse -File | ForEach-Object {
        [pscustomobject]@{
            RelativePath = $_.FullName.Substring($sysvolRoot.Length).TrimStart('\')
            Length = $_.Length
            SHA256 = (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash
        }
    }
} | ConvertTo-Json -Depth 6
