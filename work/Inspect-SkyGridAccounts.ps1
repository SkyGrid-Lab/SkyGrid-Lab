$domain=Get-ADDomain -Server SKYGRID-DC01.ad.skygridlab.com
@{dns=$domain.DNSRoot;sid=$domain.DomainSID.Value;users=$domain.UsersContainer;ous=@(Get-ADOrganizationalUnit -Filter * -Server SKYGRID-DC01.ad.skygridlab.com | Select-Object Name,DistinguishedName)}|ConvertTo-Json -Depth 4
