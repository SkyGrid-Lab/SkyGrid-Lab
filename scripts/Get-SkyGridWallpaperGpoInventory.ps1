$ErrorActionPreference = 'Stop'

Import-Module ActiveDirectory
Import-Module GroupPolicy

$domain = Get-ADDomain

[pscustomobject]@{
    DomainDN = $domain.DistinguishedName
    DomainDNSRoot = $domain.DNSRoot
    UsersContainer = $domain.UsersContainer
    ComputersContainer = $domain.ComputersContainer
} | ConvertTo-Json -Compress

'--- OUs ---'
Get-ADOrganizationalUnit -Filter * -Properties CanonicalName |
    Sort-Object CanonicalName |
    Select-Object Name, DistinguishedName, CanonicalName |
    Format-Table -AutoSize | Out-String -Width 240

'--- Computers ---'
Get-ADComputer -Filter * -Properties OperatingSystem, DistinguishedName |
    Sort-Object Name |
    Select-Object Name, OperatingSystem, DistinguishedName |
    Format-Table -AutoSize | Out-String -Width 240

'--- Privileged users ---'
$privilegedGroups = 'Domain Admins','Enterprise Admins','Schema Admins','Administrators'
foreach ($groupName in $privilegedGroups) {
    $group = Get-ADGroup -Identity $groupName -ErrorAction SilentlyContinue
    if ($group) {
        "[$groupName]"
        Get-ADGroupMember -Identity $group -Recursive |
            Where-Object objectClass -eq 'user' |
            Sort-Object SamAccountName |
            Select-Object Name, SamAccountName, DistinguishedName |
            Format-Table -AutoSize | Out-String -Width 240
    }
}

'--- GPOs ---'
Get-GPO -All | Sort-Object DisplayName |
    Select-Object DisplayName, Id, GpoStatus, ModificationTime |
    Format-Table -AutoSize | Out-String -Width 240

'--- Inheritance ---'
$targets = @($domain.DistinguishedName) + (Get-ADOrganizationalUnit -Filter * | Select-Object -ExpandProperty DistinguishedName)
foreach ($target in $targets) {
    "[$target]"
    (Get-GPInheritance -Target $target).GpoLinks |
        Select-Object DisplayName, Enabled, Enforced, Order |
        Format-Table -AutoSize | Out-String -Width 240
}
