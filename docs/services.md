# Current service directory

## BRC public connection and EDGE access — 10 November 2026 UTC (in progress)

Public brc.skygridlab.com A/SRV now saved in Cloudflare and verified via1.1.1.1; OCI stateful TCP25566 NSG ingress saved. APP01's scoped TCP25566 transit rule/service is active; existing containers and25565 route retained. **EDGE nftables rules are still pending and public25566 times out.** Run Command is unprivileged; no old login recovered. New ED25519 key exists only in protected UTIL01 Credentials\\EDGE01; not installed and planned skygrid-admin account not created. Bastion plugin enabled, last seen Stopped; creation form prepared but not submitted. Browser control became disabled in Work settings; user asked to restore access. [Exact progress, recovery path and next order](maintenance/2026-11-10-brc-1-27.md).

## BRC 1-27 vanilla server — 10 November 2026 UTC

Created Pelican server6 **BRC 1-27**, official Java26.3/Java25, fresh world,4GiB panel RAM,2-core CPU quota,20,000MiB disk limit. Owner explicitly accepted EULA and requested start. Console ready and LAN26.3/protocol777 status verified at **192.168.1.157:25566**. Daily03:20America/New_York online-only save/20s/backup schedule2,6-backup limit and owner result notifications enabled; first backup20 succeeded04:55:26UTC,127,437,091bytes. ATM10 remains on25565 with unchanged process/world/schedule. **LAN DNS brc.skygridlab.com A/SRV now verified on both DCs**; Pelican alias updated. **Public25566 and public DNS remain pending**: no usable EDGE/OCI admin key or Cloudflare API token; browser use disabled. User asked to restore access. SSD64/31/31 unchanged04:55UTC; backups remain on shared ESXi storage. [Configuration, verification, access limit and recovery](maintenance/2026-11-10-brc-1-27.md).

## Domain patch sweep — 9 November 2026 UTC

Pelican **1.0.0-rc.2** installed with plugins, required-TLS mail, daily03:00NewYork schedule,6-backup retention and locked recovery points preserved. Installed46 routine Linux package updates across APP01/GAME01/CA01/SEC01; TWITCH01 userspace current. Both containerd activations preserved all running container PIDs. Defender1.463.210.0 on all five Windows machines; EX01 UCMA KB3175339 and Cloudflared2026.10.7 installed; ChatGPT01 Python3.15.2 verified. AD replication/MAPI/Minecraft/public routes/Wazuh pass. SEC01 initramfs sync error recovered with a validated boot archive and one targeted dpkg configure retry; audit clean. **Not fully patched:** new kernels/Tools reboot, Wazuh4.14.10, custom Nextcloud34.0.5/Gitea28.3.0, Redis7.4.12 and Twitch2.5.0 remain pending recovery/compatibility work. SSD now64 failed commands/31reads/31writes, stable14:55–15:20UTC; V28CM02 still unreachable. No host/VM reboot. EDGE OS coverage unavailable; ROOTCA01 remains off. Monitoring's correct route is /status;8091 currently presents files.skygridlab.com certificate, requiring matching validated TLS name rather than the old utility FQDN. [Full coverage, rollback, validation and ordered remaining work](maintenance/2026-11-09-domain-patch-sweep.md).

## Pelican automation / mail recovery — 9 November 2026 UTC

Daily ATM10 backups and owner email notifications configured/tested. A repeated Exchange Store/RPC outage blocked initial delivery despite Mounted=true; Health Manager-only stop/start restored MAPI and actual backup-notification delivery. Store/Transport stayed running. The previously staged RPC mitigation still needs its planned reboot; recurrence prevention is unverified. [Evidence and remaining activation](maintenance/2026-11-09-pelican-backups-email.md).

## Network/host assessment — 5 November 2026 UTC

Completed bounded network-wide checks and temporary standard-user authorization tests; APP01 containers and Minecraft remain online. Management reachability, ESXi lifecycle, legacy TLS and identity/logging gaps require follow-up. SSD ...1EH now27 failed commands/24 reads/onewrite, stable repeat; the physical fault is unresolved. The test account is disabled onbothDCs and its protected credential record remains after a blocked cleanup action. [Assessment, limits and next order](maintenance/2026-11-05-network-host-assessment.md).

## Recovery validation — 4 November 2026

APP01 services restored on kernel 7.0.0-42 after boot-time journal/filesystem repair; GAME01 passes service/Minecraft status checks. **Physical storage remains faulty** (SSD ...1EH26/23/1); working routes do not establish a durable hardware repair. Independent encrypted preboot application/SQL/runtime recovery copy on V28CM02 passed all six encrypted/decrypted hashes and archive-path validation at02:12:54UTC; private key retained there. This is targeted recovery, not a full VM restore test. [Recovery evidence and remaining order](maintenance/2026-11-04-app01-game01-recovery.md).

Latest service maintenance: **9 November 2026**; see [domain sweep and pending updates](maintenance/2026-11-09-domain-patch-sweep.md). Previous batch: **3 November 2026**; see [installed patches and validation](maintenance/2026-11-03-service-patches-deployed.md). Baseline service-directory audit: **20 October 2026**. “Healthy” below means the service answered its expected HTTP or monitoring check during that verification; it is not a permanent guarantee.

## User-facing services

| Service | Entry point | Verified state |
| --- | --- | --- |
| Portal | https://skygridlab.com | Healthy; public information and protected administration |
| Mail | https://mail.skygridlab.com/owa | Mailbox access/delivery recovered 3 November: four queued messages DELIVER-confirmed, MAPI/mail-flow tests pass. RPC mitigation staged; controlled reboot pending storage/recovery readiness. EX01 remains the only active server |
| Files | https://drive.skygridlab.com | Restored: Nextcloud maintenance=false, no DB upgrade needed, database/LDAP checks pass; HTTPS302. Underlying SSD fault remains |
| Git | https://git.skygridlab.com | Restored: HTTPS200, Gitea container running. GitHub remains canonical; underlying SSD fault remains |
| Pelican | https://games.skygridlab.com | Verified9Nov: Minecraft responds; daily03:00NewYork backups when online,6total/locked preserved, oldest unlocked rotation tested; backup-result email DELIVER-confirmed. [Automation evidence](maintenance/2026-11-09-pelican-backups-email.md) |
| Twitch miner 1 | https://twitch.skygridlab.com | Healthy; protected administration |
| Twitch miner 2 | https://twitch2.skygridlab.com | Healthy; protected administration |
| Wazuh security dashboard | https://security.skygridlab.com | Restored: public302, APP01 transit active; SEC01 manager/indexer/dashboard and seven remote agents Active |
| Authentication | https://auth.skygridlab.com | Authelia configured health check passes; dependent protected routes return expected redirects. Interactive login not retested |
| Monitoring and sensors | Portal Operations | Fresh01:59:42UTC status reports all expected services/reporters healthy. Aggregate storage label does not clear physical SSD errors |

Minecraft connection details remain on the portal. Java and Bedrock use separate worlds.

## Infrastructure management

| Component | Current state |
| --- | --- |
| ESXI01 | Direct interface at `https://192.168.1.137/ui/` answered successfully from the management LAN |
| VCSA01 / public vCenter route | Not reachable during the 20 October audit; use ESXI01 directly until vCenter is intentionally restored |
| Veeam / independent VM backups | ESXi certificate connection refreshed and inventory/host rescan verified 3 November. Latest backup retries failed before that repair; a new successful independent backup/restore remains unverified. User authorized continued patching despite the storage incident; see current deployment evidence |
| Starlink telemetry | Public read-only telemetry remains part of the portal; controls require administrator authorization |

## Private domain CA — verified 3 November 2026

CA01 (.176) issues 30-day server TLS certificates through its restricted ACME endpoint. ROOTCA01 remains off/disconnected. Domain GPO distributes root/intermediate trust and ESXi's exact standalone certificate. UTIL01/DC01/DC02/EX01 have tested automatic management-certificate renewal; both DCs also serve validated LDAP/GC TLS. EX01 uses a native-CSR service, the other three use SYSTEM tasks. Linux/application trust and off-ESXi encrypted CA recovery are verified. New-machine enrollment, full isolated restoration and portable recovery-key backup remain separate follow-up work. See [CA runbook](private-ca.md) and [deployment evidence](maintenance/2026-11-03-domain-certificates.md).

## Retired or historical

- **Colibri AI** and `ai.skygridlab.com` are retired. Colibri scripts remain only as historical build records.
- **SKYGRID-EX02** is retired from active mail flow and monitoring expectations. Its Exchange server object remains pending a supported recovery/uninstall workflow.
- The three-host vSphere topology, old VCSA migration procedure, and October 2026 migration package are historical records, not current runbooks.
- `skygridlab-portal/dist/` is a source snapshot. Production publication is managed separately.

## Known gaps

- A separate off-host/off-cluster VM backup with a demonstrated restore is not currently verified.
- VCSA availability and any dependent integrations need deliberate recovery or retirement.
- External alert delivery is not currently documented as verified.

For safe operating steps, use the [operations guide](operations.md). For older implementation details, use the [historical script map](script-map.md).
