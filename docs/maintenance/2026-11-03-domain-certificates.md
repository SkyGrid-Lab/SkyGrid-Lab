# Domain TLS certificate deployment — 1–3 November 2026

Completed deployment and live verification on 3 November 2026. The user authorized finishing the private-domain certificate rollout. No server/VM reboot, forced power-off, security package update, credential rotation, public DNS or mail-routing change occurred.

## Issuance and trust

- CA01 remains at 192.168.1.176. Internal AD DNS records pki.ad.skygridlab.com and skygrid-ca01.ad.skygridlab.com were added with pre-change record backups; both domain controllers resolve the issuer and replication reports zero failures.
- Dedicated domain-linked computer GPO **SkyGrid - Private TLS CA Trust 2026**, GUID **9e29b886-f28b-4694-86ef-2a2c33ea96ed**, distributes the verified root and intermediate to their correct stores. It also distributes the exact existing ESXI01 standalone public certificate, not an additional issuing CA. No NTAuth change.
- Root DER SHA256: **935AAF48E1C11955751ED8F4F54B29897F27A48835896B746B5EA8B9C07BEE04**. Root thumbprint 3866E81CC5715802F0C20B6E7DD4022A99E83A67; intermediate FB70CC9E99D715C60E0BCD50CDDDF2DE94DCB971.
- Public trust was also installed on ChatGPT01/V28CM02 and Linux APP01/GAME01/TWITCH01/SEC01. Linux hosts validated DC02 LDAPS using the new trust.
- ACME server-authentication certificates last 720 hours (30 days). Renewal checks run every four hours; normal renewal is after 20 days or below seven remaining days. The CA still requires ownership validation and source allowlisting. Community EAB is not implemented. SSH CA issuance is disabled.
- Windows client: official **simple-acme 2.4.1.2444**, ZIP SHA256 B53FD863DFE4E02EC8618E9676B331D805FA1D688B83251F797F9339D221DADA; executable signature verified as SignPath Foundation. Endpoint validation stayed enabled.

## Active management certificates

These are Windows store thumbprints, not certificate signature algorithms. Connect using each server's full ad.skygridlab.com name.

| Host | Active thumbprint | Expires UTC | Verified endpoints / renewal |
| --- | --- | --- | --- |
| UTIL01 | 559180CAAE1D50B4688C41803D68202E199DE29A | 1 Dec 2026 20:31:08 | RDP 3389, Kerberos WinRM HTTPS 5986; SYSTEM task renewal |
| DC02 | CA5509D9D9C37D2F64A457CBF88D0F3F7108CBEC | 1 Dec 2026 20:33:06 | RDP, WinRM HTTPS, LDAPS 636 and GC TLS 3269; SYSTEM task renewal |
| DC01 | 6352A638BA121702D7B2B027F7F3D8710B0EBAC7 | 1 Dec 2026 20:34:35 | RDP, WinRM HTTPS, LDAPS and GC TLS; SYSTEM task renewal |
| EX01 | 5011AEBEE0830A9DBAC9AE03E5DB2F109EA2EB6C | 3 Dec 2026 05:29:52 | RDP and WinRM HTTPS; native-CSR SYSTEM service renewal |

Each host completed a real forced renewal that changed its certificate, followed by normal live TLS/name/revocation validation. On 3 November the three normal renewal tasks also reported result 0 from their scheduled checks.

UTIL01/DC01/DC02 use **SkyGrid Private TLS Renewal** under SYSTEM. EX01 uses the automatic **SkyGridPrivateTLS** service. Private keys stay on their host; EX01's native key is explicitly non-exportable. No EX01 private key PEM was exported. Existing HTTP Kerberos administration and original certificates/keys remain available for recovery.

## EX01 compatibility path

PFX private-key import failed with a Windows cryptographic resource error despite ample available memory. New task activation also returned 0x80070490, including through independent guest administration; existing monitoring/security tasks continued to report successful runs. These underlying platform issues were not declared repaired.

A dedicated service and the client's documented external-CSR workflow resolved certificate deployment without changing Exchange services or weakening TLS:
1. Windows certreq generated the non-exportable machine key and CSR natively.
2. ACME validates ownership and stores the public issued PEM chain.
3. The native installation hook accepts/associates the certificate with that machine key, grants NETWORK SERVICE read access, validates the chain and updates only RDP/WinRM bindings.
4. A second real renewal ran through the SYSTEM service and changed the active certificate successfully.

Service binary SHA256: 9B7908C04B1F36B71778062E2AD5F1A9923AC78025CC2BC37F0954899DF86FD7. Sources: [service](../../scripts/pki/SkyGridPrivateTLS.cs), [native hook](../../scripts/pki/Apply-NativeManagementCertificate.ps1), [binding hook](../../scripts/pki/Apply-ManagementCertificate.ps1). Review live state before using these host-specific references.

The temporary exact EX01 self-signed RDP trust exception was removed from the GPO, ChatGPT01 and V28CM02 after CA-backed TLS passed. The old RDP certificate/key itself remains for rollback. Failed temporary acceptance tasks were removed.

Exchange's public IIS certificate remains AD05169BEC79CDD40233E41E5597ED9CCA7BD2CF; backend 444 remains 9C78B66F0D5A113B52E19459109CFD1999770863. Required Exchange/IIS services remained running. No Exchange Auth, SMTP/IIS assignment, Veeam or Wazuh application certificate migration was performed.

## Application LDAP dependencies

Authelia previously trusted DC01's old self-signed certificate directly. Added the new root alongside its old anchor and restarted only the authentication container normally. LDAP TLS verification/server name checking remains enabled. Its readiness passed after the DC01 certificate change.

Gitea, Nextcloud and cron also had baked-in LDAP trust. Added the new root to their current trust stores and retained their old anchors. Gitea restarted normally; Nextcloud reloaded Apache gracefully. Verified authenticated Gitea API access for an LDAP-linked account (source 1) and Nextcloud's ldap:test-config s01. Nextcloud retained turnOffCertCheck=0.

Persistence was completed on 3 November:
- Public trust files under /opt/skygrid/pki-trust.
- Compose now declares read-only LDAP bundle/root hash mounts for gitea, nextcloud and cron, plus strict OpenLDAP configuration mounts for Nextcloud/cron.
- The root hash file is 0d8a0842.0. Public system trust stores are not frozen/replaced by a static host bundle.
- Current containers were updated directly and checked. No image rebuild or container recreation occurred. New mounts take effect on the next Compose recreation; that path passed Compose configuration validation but has not been exercised by recreating production containers.

Protected APP01 backups: /var/backups/skygrid/cert-rollout-20261101 and /var/backups/skygrid/cert-rollout-20261103, including prior trust/configuration and exact Compose content. The Compose file contains secrets and must not be copied into Git.

## Recovery and rollback

- Windows state/source/logs: C:\ProgramData\SkyGrid\PKI\ManagedTLS. Original RDP/WinRM selections are in bindings-before.json; DC NTDS store snapshots are ntds-before-*.reg. Original private keys/certificates were retained.
- DNS and GPO backups: C:\ProgramData\SkyGrid\PKI\Rollout-20261101 on DC01.
- To roll back, first pause the appropriate renewal executor only while idle. Restore reviewed prior endpoint selections/NTDS certificate contexts through independent access, refresh LDAP certificates without reboot and validate application authentication. Restore exact APP01 trust/config/Compose backups when needed. Remove only this deployment's trust after dependent endpoints are back on their prior certificates; never clear a certificate store or delete unrelated keys.
- Preserve the offline root and all encrypted recovery material. Disabling the CA while 30-day production certificates remain enrolled is not a complete rollback.

Updated consistent issuer envelope on physical V28CM02's desktop SkyGrid-CA-Recovery folder:
**issuer-recovery-20261103T053528Z.p7m**, 185,391 bytes,
SHA256 **862971AEB9333205B45B87A8D684A32FF74F6610FEB8D90B9921052866D41D36**.
Hash, CMS decryption and required configuration/database/key contents were verified there without writing a plaintext archive. It was encrypted with AES-256 to V28CM02's recovery certificate **11DA895CBA15E4C30B0C2367FB73F477760772CE**.

The original root archive/hash remains recorded in the [CA runbook](../private-ca.md). A CMS-encrypted copy of the root passphrase was added; root-key decryption and public-key matching passed off-ESXi without writing a plaintext key. This is not a full isolated CA service restoration test. The laptop recovery certificate's private key is profile-bound and must be preserved; separately portable recovery remains follow-up work.

## Final checks and limits

All nine public service HTTPS names passed normal TLS validation. UTIL01's monitoring API certificate passed locally using files.skygridlab.com; its direct LAN connection from ChatGPT01 timed out, so that timeout was not represented as a certificate failure. ESXi's valid standalone certificate remains unchanged and domain-trusted; its CA enrollment/automatic replacement is separate future work.

ROOTCA01 remained off with its NIC disconnected. SSD counters stayed **23 failed commands /20 failed reads /one failed write**, with zero failed blocks reported. The storage incident is not cleared; package/reboot maintenance remains paused. CA file recovery does not establish full VM/application recoverability.

## Separate mailbox postcheck incident

Subsequent read-only checks found four delivery messages in Retry: the production database reports Mounted=true but MAPI connectivity fails, despite required services/worker running. Internal transport still uses public certificate AD05169BEC79CDD40233E41E5597ED9CCA7BD2CF and Default Frontend retains its existing public TLS identity. No database/Exchange recovery change occurred. This limits mail-health claims; see [incident evidence](../incidents/2026-11-03-mailbox-connectivity.md).
