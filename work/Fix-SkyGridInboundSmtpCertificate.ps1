$ErrorActionPreference='Stop'
Add-PSSnapin Microsoft.Exchange.Management.PowerShell.SnapIn
foreach($server in 'SKYGRID-EX01','SKYGRID-EX02'){
 $cert=Get-ExchangeCertificate -Server $server | Where-Object {$_.Subject -eq 'CN=mail.skygridlab.com' -and $_.NotAfter -gt (Get-Date) -and $_.Services -match 'SMTP'} | Sort-Object NotAfter -Descending | Select-Object -First 1
 if(-not $cert){throw "Public SMTP certificate missing on $server"}
 $name="<I>$($cert.Issuer)<S>$($cert.Subject)"
 $connector=Get-ReceiveConnector -Identity "$server\Default Frontend $server"
 $connector | Select-Object Identity,Fqdn,TlsCertificateName | Export-Clixml "C:\Windows\Temp\$server-SMTP-before.xml"
 Set-ReceiveConnector -Identity $connector.Identity -TlsCertificateName $name
 Get-ReceiveConnector -Identity $connector.Identity | Select-Object Identity,TlsCertificateName | Format-List
}
