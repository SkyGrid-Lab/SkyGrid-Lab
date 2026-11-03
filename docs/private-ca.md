# SkyGrid private certificate authority

Verified **3 November 2026**. Status: **domain trust active; four Windows servers enrolled and automatic renewal tested**.

## Authority and trust

The user authorized the open-source CA and finishing domain certificate deployment.

| Component | Current state |
| --- | --- |
| ROOTCA01 | Offline Ubuntu root; powered off, NIC disconnected and StartConnected false |
| CA01 | Ubuntu issuer at 192.168.1.176; Smallstep CA 0.30.2 / CLI 0.31.0; user-confirmed DHCP reservation, MAC 00:0c:29:31:fc:7e |
| Enrollment | https://pki.ad.skygridlab.com:9443/acme/skygrid-acme/directory |
| DNS | pki.ad.skygridlab.com and skygrid-ca01.ad.skygridlab.com → .176; internal AD DNS, verified on both DCs |
| Public chain / revocation | http://pki.ad.skygridlab.com/pki/; nginx exposes only public PKI files/challenges |
| Windows trust | Domain-linked computer GPO SkyGrid - Private TLS CA Trust 2026, GUID 9e29b886-f28b-4694-86ef-2a2c33ea96ed |
| Other enrolled trust | ChatGPT01, V28CM02; Linux APP01/GAME01/TWITCH01/SEC01; application LDAP clients |

The root goes in Root and the intermediate in CA. **No NTAuth enrollment, smart-card authentication or client-authentication certificate rollout.** The GPO also carries ESXI01's exact valid standalone public host certificate; it does not turn that leaf into an issuing CA.

## Public chain and policy

- [Root certificate](../config/certificates/skygrid-root-ca-2026.pem): SkyGrid Lab Root CA 2026; RSA 4096, pathLen 1; expires 29 October 2036.
- Root DER SHA256: **935AAF48E1C11955751ED8F4F54B29897F27A48835896B746B5EA8B9C07BEE04**.
- Root Windows thumbprint: 3866E81CC5715802F0C20B6E7DD4022A99E83A67.
- [Issuer certificate](../config/certificates/skygrid-issuing-ca-01.pem): SkyGrid Lab Issuing CA 01; RSA 3072, pathLen 0; expires 31 October 2031. Thumbprint FB70CC9E99D715C60E0BCD50CDDDF2DE94DCB971.
- Root key was generated and used with ROOTCA01 disconnected. Its encrypted key remains offline; the issuer generated its own encrypted key and submitted only a CSR.
- Remote-managed **database** policy is authoritative. Allowlist: *.ad.skygridlab.com, *.skygridlab.com, skygridlab.com, 192.168.1.0/24 and 127.0.0.1; wildcard certificates prohibited.
- Server-authentication template includes CRL/AIA URLs and forbids CA signing/client authentication. ACME default/max lifetime is 720 hours; SSH CA issuance is disabled. Expired-certificate renewal is not enabled.
- Unrelated-name denial, revoked-certificate rejection, signature-verified CRL publication and normal Windows online-revocation validation were tested during the pilot.
- Community ACME EAB management is unavailable in this build. Standard ownership challenges and source firewall allowlisting are the implemented controls.

CA API access remains scoped to the two administration addresses, DC01/DC02/EX01 and explicitly allowlisted application hosts. Public certificate/CRL HTTP is allowed from the management LAN and V28CM02. Do not open issuance to arbitrary sources merely to make enrollment succeed.

## Windows operation

UTIL01, DC01 and DC02 use the SYSTEM task **SkyGrid Private TLS Renewal** every four hours. EX01 uses the automatic **SkyGridPrivateTLS** SYSTEM service with the client's external/native-CSR workflow. It avoids EX01's observed PFX-import/new-task errors; those underlying Windows errors were not repaired.

Certificates last 30 days, with normal renewal after 20 days or below seven remaining days. All four completed real renewal/certificate-change tests followed by live RDP and authenticated WinRM HTTPS checks. DC LDAP/GC TLS passed as well. Keys stay on their own machines; EX01 uses a non-exportable native machine key and does not export it to PEM.

Runtime: C:\ProgramData\SkyGrid\PKI\ManagedTLS on each server. Check current.json, task result/last run or EX01's service-last-result.txt and service-renew.log. Existing certificate-expiry monitoring remains in place; its generic 30-day threshold can be noisy for these short-lived leaves. Dedicated renewal/CA alert integration remains follow-up work.

This is ACME-based enrollment/renewal for the configured machines, **not AD CS native auto-enrollment for every newly joined computer**. New servers need reviewed client deployment, source access, DNS/challenge ownership and endpoint hooks. Use FQDNs; an IP connection must also have a matching IP SAN.

## Issuer operation

- /etc/skygrid-pki/config/ca.json: issuer configuration.
- /etc/skygrid-pki/db: remote-managed provisioners, issuance policy and state; copying ca.json alone is insufficient.
- /etc/skygrid-pki/secrets: encrypted issuer key and protected runtime unlock material; never Git.
- skygrid-step-ca.service: dedicated service account and systemd hardening.
- skygrid-pki-crl.timer: signature-verified issuing CRL publication every 30 minutes; CRL validity 24 hours.
- certbot.timer: retained issuer-host pilot certificate renewal, separate from production Windows renewal.
- /etc/letsencrypt: protected pilot account/configuration/keys.

The offline root CRL expires **1 November 2027 17:26:41 UTC**. Arrange isolated root signing/publication before that deadline; do not leave the offline root connected for convenience.

## Recovery

Protected ChatGPT01 recovery directory: C:\ProgramData\SkyGrid\PKI\Recovery. Credentials and unlock values remain in the protected vault, including PKI_ROOTKEY, PKI_ISSUERKEY and PKI_PROVISIONER; never print or serialize their passwords.

Physical V28CM02: C:\Users\admin\OneDrive\Desktop\SkyGrid-CA-Recovery, restricted to its owner, Administrators and SYSTEM.

| Artifact | Verified SHA256 |
| --- | --- |
| root-ca-recovery-20261101.tar.gz | 078C31CD514B9B7F57602FFDD247BD1815AFE8E5000D998674CE692FD275266F |
| SkyGrid-Root-CA-2026.encrypted.key.pem | 03127C91F0ACA7E97DCEA2A95625E58216E14ACE94969F19949674C5051C3DA4 |
| issuer-recovery-20261103T053528Z.p7m | 862971AEB9333205B45B87A8D684A32FF74F6610FEB8D90B9921052866D41D36 |

The current issuer snapshot is consistent (step-ca briefly stopped), AES-256 CMS encrypted, 185,391 bytes. V28CM02 verified its hash, decrypted it and checked required database/configuration/key entries without writing a plaintext archive. The root archive was extracted there and its encrypted key successfully decrypted to derive a matching public key, without writing a plaintext private key.

A CMS-encrypted root-passphrase copy is also present. Both that envelope and issuer recovery require V28CM02 recovery certificate/private key **11DA895CBA15E4C30B0C2367FB73F477760772CE**. Preserve the Windows profile/key; a separately portable recovery-secret/key backup remains a follow-up. DPAPI records alone are not portable.

These checks are not a full isolated CA service/VM restoration test. External G: remains unavailable. CA recovery files do not establish full workload recoverability on the affected spanned datastore.

## Deployment, verification and rollback

See [the dated deployment/rollback record](maintenance/2026-11-03-domain-certificates.md), [management certificate register](certificate-trust.md), and the reviewed scripts linked there. DNS/GPO and endpoint selections have protected pre-change backups. Restore dependent certificates before withdrawing CA trust; stopping the CA alone is not a safe rollback for enrolled 30-day production certificates.

Public WebPKI, Exchange application/Auth, Wazuh origin and Veeam certificates were retained. ESXi remains on its valid standalone certificate with broader verified domain trust; its automatic CA enrollment is future work. No server reboot or package update occurred in this rollout. The SSD incident remains open at 23/20/1.

## Bootstrap provenance

Both CA VMs came from the official Ubuntu noble 20261017 OVA, verified SHA256 CE599F89777C6EAA1A3156698F004B7938DCC16680132D5F10DA1269770E74A2. Smallstep packages came from its signed official APT repository. Disposable initialization keys were removed before service activation. The pilot's temporary Windows trust/hosts changes were removed before the subsequent permanent deployment.
