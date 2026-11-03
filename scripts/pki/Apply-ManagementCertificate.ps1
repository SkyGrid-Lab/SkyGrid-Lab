param([Parameter(Mandatory=$true)][ValidatePattern('^[A-Fa-f0-9]{40}$')][string]$Thumbprint)
$ErrorActionPreference='Stop'
$p='C:\ProgramData\SkyGrid\PKI\ManagedTLS'
$cert=Get-Item ('Cert:\LocalMachine\My\'+$Thumbprint)
$fqdn=($env:COMPUTERNAME+'.ad.skygridlab.com').ToLowerInvariant()
if(-not $cert.HasPrivateKey -or $cert.Issuer -notlike '*SkyGrid Lab Issuing CA 01*' -or $fqdn -notin @($cert.DnsNameList.Unicode)){throw 'Management certificate identity invalid'}
$chain=New-Object Security.Cryptography.X509Certificates.X509Chain
$chain.ChainPolicy.RevocationMode='Online'
if(-not $chain.Build($cert)){throw ('Certificate chain invalid: '+($chain.ChainStatus.Status -join ','))}
$rdp=Get-CimInstance -Namespace root/cimv2/terminalservices -ClassName Win32_TSGeneralSetting -Filter "TerminalName='RDP-tcp'"
if(-not(Test-Path ($p+'\bindings-before.json'))){
 [pscustomobject]@{Host=$env:COMPUTERNAME;RDPThumbprint=$rdp.SSLCertificateSHA1Hash;HTTPSListeners=@(Get-ChildItem WSMan:\localhost\Listener|Where-Object {$_.Keys -contains 'Transport=HTTPS'}|ForEach-Object {Get-ChildItem $_.PSPath|Select-Object Name,Value})}|ConvertTo-Json -Depth 6|Set-Content ($p+'\bindings-before.json')
}
$https=@(Get-ChildItem WSMan:\localhost\Listener|Where-Object {$_.Keys -contains 'Transport=HTTPS'})
if($https.Count -eq 0){
 New-Item WSMan:\localhost\Listener -Transport HTTPS -Address '*' -Hostname $fqdn -CertificateThumbPrint $Thumbprint -Force|Out-Null
}elseif($https.Count -eq 1){
 Set-Item ($https[0].PSPath+'\CertificateThumbprint') -Value $Thumbprint -Force
}else{throw 'Multiple HTTPS listeners require manual review'}
Set-CimInstance -InputObject $rdp -Property @{SSLCertificateSHA1Hash=$Thumbprint}|Out-Null
$cert|Export-Certificate -FilePath ($p+'\current.cer')|Out-Null

if($env:COMPUTERNAME -in @('SKYGRID-DC01','SKYGRID-DC02')){
 if(Test-Path 'HKLM:\SOFTWARE\Microsoft\Cryptography\Services\NTDS\SystemCertificates\My'){
  reg export HKLM\SOFTWARE\Microsoft\Cryptography\Services\NTDS\SystemCertificates\My ($p+'\ntds-before-'+(Get-Date -Format yyyyMMddHHmmss)+'.reg') /y|Out-Null
 }
 Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.Security.Cryptography.X509Certificates;
public static class SkyGridNTDSStore {
 [DllImport("crypt32.dll",CharSet=CharSet.Unicode,SetLastError=true)] static extern IntPtr CertOpenStore(IntPtr provider,uint enc,IntPtr crypt,uint flags,string name);
 [DllImport("crypt32.dll",SetLastError=true)] static extern bool CertAddCertificateContextToStore(IntPtr store,IntPtr context,uint disposition,IntPtr output);
 [DllImport("crypt32.dll")] static extern IntPtr CertEnumCertificatesInStore(IntPtr store,IntPtr prev);
 [DllImport("crypt32.dll")] static extern IntPtr CertDuplicateCertificateContext(IntPtr context);
 [DllImport("crypt32.dll")] static extern bool CertDeleteCertificateFromStore(IntPtr context);
 [DllImport("crypt32.dll")] static extern bool CertCloseStore(IntPtr store,uint flags);
 public static void Apply(X509Certificate2 cert,string previousLeaf) {
  var store=CertOpenStore(new IntPtr(10),0,IntPtr.Zero,0x50000,"NTDS\\My");
  if(store==IntPtr.Zero) throw new System.ComponentModel.Win32Exception(Marshal.GetLastWin32Error());
  try {
   if(!CertAddCertificateContextToStore(store,cert.Handle,3,IntPtr.Zero)) throw new System.ComponentModel.Win32Exception(Marshal.GetLastWin32Error());
   var old=new System.Collections.Generic.List<IntPtr>();IntPtr ptr=IntPtr.Zero;
   while((ptr=CertEnumCertificatesInStore(store,ptr))!=IntPtr.Zero) {
    using(var c=new X509Certificate2(ptr)) if(c.Thumbprint!=cert.Thumbprint && c.Subject==cert.Subject && (c.Issuer==cert.Issuer || c.Thumbprint==previousLeaf)) old.Add(CertDuplicateCertificateContext(ptr));
   }
   foreach(var c in old) if(!CertDeleteCertificateFromStore(c))throw new Exception("Cannot retire previous managed NTDS context");
  } finally {CertCloseStore(store,0);}
 }
}
'@
 $oldLeaf=if($env:COMPUTERNAME -eq 'SKYGRID-DC02'){'EB31AF8E7332CE943D1928098C8655494FDB9E8B'}else{'A41039857813152CFE2BA52E3FB32647B28DAD85'}
 [SkyGridNTDSStore]::Apply($cert,$oldLeaf)
 $dse=[ADSI]'LDAP://localhost/RootDSE';$dse.Put('renewServerCertificate',1);$dse.SetInfo()
}

[pscustomobject]@{Host=$env:COMPUTERNAME;Thumbprint=$Thumbprint;NotAfterUTC=$cert.NotAfter.ToUniversalTime().ToString('o');WinRMHTTPSConfigured=$true;RDPBindingConfigured=$true}|ConvertTo-Json|Set-Content ($p+'\current.json')
