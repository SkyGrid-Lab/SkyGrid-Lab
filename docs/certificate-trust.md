# Management certificate trust
Domain enrollment verified **3 November 2026**. UTIL01/DC01/DC02/EX01 now use private-CA management certificates with tested automatic renewal; DC LDAP/GC TLS also passed. See the [active certificate table and rollback](maintenance/2026-11-03-domain-certificates.md). Root/intermediate distribution uses the dedicated domain GPO; no NTAuth change. Use FQDNs for these management endpoints.

The ESXi details below record its retained standalone certificate; it is now distributed through the same verified domain trust policy in addition to the original direct admin trust.

## ESXI01
- Management host: `ESXI01.ad.skygridlab.com`, IP `192.168.1.137`.
- Replaced the old `User-PC.localdomain` certificate after explicit authorization for the standalone self-signed approach.
- Current subject and issuer: `C=US, O=SkyGrid Lab, OU=ESXI01 Management, CN=ESXI01.ad.skygridlab.com`.
- SANs: DNS `ESXI01.ad.skygridlab.com`, DNS `esxi01`, IP `192.168.1.137`.
- RSA 3072, SHA256 signature; serverAuth, CA:false. This is direct trust of the exact self-signed host certificate, not a general issuing CA.
- SHA256: `EE:BA:19:BD:93:46:50:3E:63:6F:A5:AC:FC:58:17:5B:40:2C:B6:6E:14:2F:0E:AE:AC:95:02:F2:90:CE:73:C6`.
- Windows thumbprint: `147CAE5C524CCC429C93D9F344086FFBAEF45FC2`.
- Valid from 1 November 2026 16:28:25 UTC until **3 February 2029 16:28:25 UTC**. Review renewal by January 2029.
- Public certificate: [PEM](../config/certificates/esxi01-standalone-20261101.pem). No private key is in Git.

## Trust installation and verification
Initially installed only the public host certificate into LocalMachine Root on UTIL01 and ChatGPT01. The subsequent domain GPO and V28CM02 trust deployment extended this exact-host trust. Copies are under `C:\ProgramData\SkyGrid\Certificates\ESXI01-20261101\esxi01-standalone.cer`; pre-change root thumbprint inventories are alongside them.
A vendor-style staged CA/leaf chain was evaluated but not activated because Windows reported unknown revocation status. Its temporary CA trust was removed; the final exact self-signed host certificate passed normal X509Chain.Build on both Windows hosts. The legacy vCenter CA was retained.

Fresh HTTPS requests to both IP and FQDN returned HTTP 200 from both administration machines. ChatGPT01 PowerCLI connected successfully with `InvalidCertificateAction=Fail` and enumerated the host and all nine powered-on VMs. No generic Ignore setting, hostname bypass, or permanent PowerCLI certificate exception was required.
Domain members now inherit this exact-host trust through the dedicated GPO. Non-domain devices still need explicit verified trust. Independently verify the SHA256 value before installing the public certificate elsewhere.

## Host change and rollback
- Backups remain **on ESXi only**, under `/vmfs/volumes/DATASTORE/.skygrid-cert-backups/20261101/before/`: original rui.crt, rui.key and castore.pem. Directory mode 0700; private key restricted to root.
- Candidate generated on ESXi; private key stayed on ESXi. Final files: `/etc/vmware/ssl/rui.crt` (0644), `rui.key` (0400).
- Original host castore.pem was retained. Only hostd and rhttpproxy were reloaded; `auto-backup.sh` completed successfully to persist host configuration. No VM or ESXi reboot occurred.
- Temporarily enabled SSH under explicit action-time approval, then stopped it again. Verified both service state (TSM-SSH Running false, Policy off) and TCP22 closed. Refreshed service metadata to avoid stale API state.
- The vCenter agent was observed stopped before maintenance, started during management reload, and was returned to stopped afterward; its startup policy was preserved.

Rollback requires authorized temporary SSH or console access. Copy `before/rui.key` and `before/rui.crt` back to `/etc/vmware/ssl/`, preserving root ownership and key 0400/cert 0644, restart hostd and rhttpproxy, then persist with `/sbin/auto-backup.sh`. Restore castore.pem only if a subsequent change altered it. The original certificate has the previous trust/name defect; plan its access before rollback. Remove only thumbprint `147CAE5C524CCC429C93D9F344086FFBAEF45FC2` from the two enrolled Windows root stores if retiring the new certificate; never clear a whole trust store.

## Dependency checks and limits
Veeam had zero active backup sessions immediately before activation. Afterward VeeamBackupSvc remained Running and the registered ESXi server reported IsUnavailable false. No new backup or restore job was run as part of this certificate change.
Public portal/Wazuh/Git returned 200; drive/games/mail returned 302; both protected Twitch endpoints returned 401. Those HTTP authentication responses do not indicate TLS failure. Browser reload reached the ESXi login page after management-session renewal.
The SSD `PHYM816201EH1P9DGN` still showed 22 failed commands / 20 failed reads / zero failed writes during the authenticated precheck. Stable counters do not certify hardware health.
This removes the certificate-trust blocker for management and patch-readiness checks. Backup/recovery verification and actual vulnerability remediation remain separate work; no vulnerability closure is claimed here.

## Veeam ESXi connection follow-up — 3 November 2026

Veeam Broker retained a mismatching ESXi certificate reference after the standalone host-certificate replacement; operating-system trust alone did not refresh the application's saved connection. On UTIL01, normal TLS 1.2 validation matched exact known thumbprint 147CAE5C524CCC429C93D9F344086FFBAEF45FC2. Refreshed the existing host/port 443 through Set-VBRESXi, preserving credentials. Fresh inventory query and host rescan passed (host +11 VMs). Legacy certificate getter methods did not expose the stored certificate; successful fresh authenticated inventory is the operational verification. No global certificate bypass or host-certificate replacement occurred. This resolves inventory connectivity, not backup/storage recoverability; see [evidence and remaining gates](maintenance/2026-11-03-service-patching.md).
