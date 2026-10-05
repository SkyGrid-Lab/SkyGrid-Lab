$ErrorActionPreference = 'Stop'
$log = 'C:\ProgramData\SkyGrid-PostForest-Final.log'
try {
    Import-Module ActiveDirectory
    Import-Module DnsServer
    Set-Service ADWS -StartupType Automatic
    Start-Service ADWS

    $domain = Get-ADDomain -Server localhost
    $dn = $domain.DistinguishedName
    foreach ($name in @('Servers', 'Workstations', 'Service Accounts', 'Administrative Accounts', 'Groups')) {
        if (-not (Get-ADOrganizationalUnit -Server localhost -LDAPFilter "(ou=$name)" -SearchBase $dn -SearchScope OneLevel -ErrorAction SilentlyContinue)) {
            New-ADOrganizationalUnit -Server localhost -Name $name -Path $dn -ProtectedFromAccidentalDeletion $true
        }
    }

    $servers = (Get-ADOrganizationalUnit -Server localhost -LDAPFilter '(ou=Servers)' -SearchBase $dn -SearchScope OneLevel).DistinguishedName
    if (-not (Get-ADOrganizationalUnit -Server localhost -LDAPFilter '(ou=Exchange)' -SearchBase $servers -SearchScope OneLevel -ErrorAction SilentlyContinue)) {
        New-ADOrganizationalUnit -Server localhost -Name Exchange -Path $servers -ProtectedFromAccidentalDeletion $true
    }

    $forest = Get-ADForest -Server localhost
    if ($forest.UPNSuffixes -notcontains 'skygridlab.com') {
        Set-ADForest -Server localhost -Identity $forest.Name -UPNSuffixes @{ add = 'skygridlab.com' }
    }

    Set-DnsServerForwarder -IPAddress 1.1.1.1, 8.8.8.8 -PassThru | Out-Null
    if (-not (Get-DnsServerZone -Name '1.168.192.in-addr.arpa' -ErrorAction SilentlyContinue)) {
        Add-DnsServerPrimaryZone -NetworkId '192.168.1.0/24' -ReplicationScope Forest
    }

    $site = (Get-ADDomainController -Server localhost -Identity $env:COMPUTERNAME).Site
    if (-not (Get-ADReplicationSubnet -Server localhost -Filter "Name -eq '192.168.1.0/24'")) {
        New-ADReplicationSubnet -Server localhost -Name '192.168.1.0/24' -Site $site
    }

    ipconfig /registerdns | Out-Null
    Restart-Service Netlogon -Force
    nltest /dsregdns | Out-Null
    Set-Content 'C:\ProgramData\SkyGrid-Forest-Ready.txt' -Value ("Ready " + (Get-Date -Format o))
    Unregister-ScheduledTask -TaskName 'SkyGrid Forest Bootstrap' -Confirm:$false -ErrorAction SilentlyContinue
    Set-Content $log -Value ("SUCCESS " + (Get-Date -Format o))
}
catch {
    Set-Content $log -Value ($_ | Out-String)
    exit 1
}
