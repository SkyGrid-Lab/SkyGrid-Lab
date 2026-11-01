# SkyGrid private certificate authority

Verified 1 November 2026. Status: **built and tested as a restricted pilot; domain enrollment is not activated**.

## Authority and machines

The user authorized a private domain CA and selected open-source software instead of additional Windows Server licensing.

| Component | Verified state |
| --- | --- |
| SKYGRID-ROOTCA01 | Ubuntu 24.04; 1 vCPU, 2 GiB RAM, 24 GiB thin disk; powered off; network disconnected and StartConnected false |
| SKYGRID-CA01 | Ubuntu 24.04; 1 vCPU, 2 GiB RAM, 24 GiB thin disk; powered on; Smallstep CA 0.30.2 and CLI 0.31.0 |
| Issuer address | 192.168.1.176; MAC 00:0c:29:31:fc:7e; user confirmed saving its router DHCP reservation |
| Pilot API | HTTPS port 9443; restricted by UFW to ChatGPT01 192.168.1.64 and UTIL01 192.168.1.154 |
| Public CA files | Internal HTTP port 80, /pki/; same pilot source restrictions; other paths return 404 apart from ACME HTTP challenges |
| Domain DNS/GPO | Not created or linked for this CA; no permanent Windows root-store enrollment |

Both VMs came from the official Ubuntu noble 20261017 amd64 OVA; its published SHA256 matched CE599F89777C6EAA1A3156698F004B7938DCC16680132D5F10DA1269770E74A2. Smallstep was installed from its signed official APT repository. Only one new CA VM was powered on at a time during bootstrap.

## Public chain

- [Root certificate](../config/certificates/skygrid-root-ca-2026.pem): SkyGrid Lab Root CA 2026; RSA 4096; pathLen 1; valid until 29 October 2036.
- Root DER SHA256: 935AAF48E1C11955751ED8F4F54B29897F27A48835896B746B5EA8B9C07BEE04.
- [Issuing certificate](../config/certificates/skygrid-issuing-ca-01.pem): SkyGrid Lab Issuing CA 01; RSA 3072; pathLen 0; valid until 31 October 2031.
- The production root key was generated and used with ROOTCA01's NIC disconnected. It stays encrypted on that offline VM. The online issuer generated its own encrypted key; only its CSR went to the root.
- Disposable initialization keys used to create Smallstep configuration were removed before starting the service. They were never distributed as trust anchors.

Do not install an intermediate certificate as a root or add this CA to AD NTAuth. This design is for server TLS, not smart-card/domain-user authentication.

## Verified behavior

- ACME HTTP ownership validation issued a 24-hour pilot certificate.
- Its template permits server authentication, not client authentication or CA signing, and includes CRL/AIA URLs.
- Forced renewal changed the certificate serial number.
- A negative test exposed that remote-managed Smallstep uses its database policy instead of the static ca.json policy. The database policy was corrected through the authenticated admin API. A second unrelated-name request was denied.
- The initial negative-test certificate was revoked, and its test private key removed. The older pilot certificate was also revoked. OpenSSL rejected the revoked pilot while accepting its renewed replacement against the published CRL.
- Windows chain validation passed with normal online revocation checks and temporary exact-root trust. The temporary root was removed afterward; the hosts file was restored byte-for-byte. No permanent Windows trust was installed.
- The open-source build's ACME EAB key-management API returned a Certificate Manager-only error. EAB was therefore not claimed as implemented. The pilot uses standard ACME ownership challenges plus the administrator-IP firewall allowlist.
- CA, nginx and VMware guest tools are active; no failed systemd units were reported.
- All nine pre-existing VMs remained powered on. SSD PHYM816201EH1P9DGN still reported 22 failed commands, 20 failed reads and zero failed writes. Public Wazuh/mail returned expected HTTP302 and Git returned HTTP200.

## Configuration and renewal

On CA01:

- /etc/skygrid-pki/config/ca.json: authority configuration.
- /etc/skygrid-pki/db: authoritative remote-managed provisioners and issuance policy. Back up the database consistently; copying ca.json alone does not preserve policy.
- /etc/skygrid-pki/secrets: protected encrypted issuer key and runtime unlock files; never commit.
- skygrid-step-ca.service: dedicated step-ca account and systemd hardening.
- skygrid-pki-crl.timer: publishes a signature-verified issuing CRL every 30 minutes.
- certbot.timer: pilot renewal every four hours, with the private root supplied through a service environment override. Its actual service run returned success / exit 0.
- /etc/letsencrypt: protected pilot account, renewal configuration and keys.
- Local-only /etc/hosts entries support the pilot; they are not domain DNS registration.

The authority database allowlist is *.ad.skygridlab.com, *.skygridlab.com, skygridlab.com, 192.168.1.0/24 and loopback 127.0.0.1. Client enrollment still needs explicit source access and successful ACME challenge validation. Windows requires an ACME client/renewal task; this is not AD CS native auto-enrollment.

The intermediate CRL is valid for 24 hours and regenerated automatically. The offline root CRL expires **1 November 2027 17:26:41 UTC** and requires an offline-root maintenance/signing procedure before then.

## Recovery and rollout gates

Protected ChatGPT01 files:

- C:\ProgramData\SkyGrid\PKI\Recovery\root-ca-recovery-20261101.tar.gz contains the encrypted root key, public chain, root signing database/configuration and CRL.
- Recovery archive SHA256: 078C31CD514B9B7F57602FFDD247BD1815AFE8E5000D998674CE692FD275266F.
- Root-key passphrase is a separate protected PKI_ROOTKEY vault record. DPAPI records are machine/account bound, not portable backups.
- The credential helper also has CA01, ROOTCA01, PKI_ISSUERKEY, PKI_PROVISIONER and the interactively enrolled/validated DOMAINADMIN record. Never display their contents.
- Runtime scripts and seed files under C:\ProgramData\SkyGrid\PKI\Build are protected implementation artifacts, not repository runbooks to rerun blindly.

The documented external G: backup drive is unavailable. At the user's request, the encrypted recovery archive and encrypted root PEM were saved on physical Dell Latitude 5491 V28CM02 (current IP 192.168.2.236) in C:\Users\admin\OneDrive\Desktop\SkyGrid-CA-Recovery through authenticated Desktop Commander connections. Archive SHA256 matches the source above. Encrypted PEM SHA256: 03127C91F0ACA7E97DCEA2A95625E58216E14ACE94969F19949674C5051C3DA4. Folder access is restricted to its local owner, Administrators and SYSTEM. README and SHA256 files accompany the archive; the passphrase was not copied. This establishes an off-ESXi encrypted file copy, not a restoration test or a portable passphrase backup. AD still holds the old .108 address; no domain DNS or workstation-trust repair was attempted.

Before domain rollout:

1. The off-ESXi encrypted recovery copy is hash-verified on V28CM02. Still arrange a separately recoverable passphrase and test restoration/decryption on an offline system.
2. Verify the router reservation and prepare internal pki.ad.skygridlab.com and skygrid-ca01.ad.skygridlab.com records for .176, with exact record backups and DC replication checks.
3. Pilot permanent root trust on UTIL01 and ChatGPT01, then create/review/link a dedicated root-trust GPO. Validate resulting policy and trust on a domain member.
4. Provide a stable, normally validated TLS enrollment endpoint, scoped client enrollment, monitored CRL/renewal and issuer database/key backups.
5. Enroll services serially using reviewed ACME clients and reload hooks; verify renewal and dependent services before replacing each certificate. Public WebPKI certificates and existing ESXi/Wazuh/Exchange certificates remain unchanged.

Rollback of this pilot is to stop/disable skygrid-step-ca, certbot and CRL timers on CA01 and gracefully stop that new VM. Keep ROOTCA01 off/disconnected and preserve encrypted recovery files. There are no domain DNS/GPO or production certificate replacements to roll back.
