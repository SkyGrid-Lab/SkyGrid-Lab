# Current service directory

## Active APP01 recovery — 4 November 2026, 00:24 UTC

APP01 booted42 but suffered two sda target-read failures, ext4 journal abort/read-only protection. SSD ...1EH now25 failed commands/22 reads/1 write (was23/20/1). APP01 shut down normally through OS; ESXi confirms PoweredOff, event4Nov00:22:34UTC. No forced power-off, mounted fsck, writable remount or data/image deletion. Public Git/drive/games/security502; APP01 auth/remote unavailable. Mail MAPI/queues pass; SEC01 central services active but public transit unavailable. Preboot application archive/SQL and runtime metadata hash-verified on SEC01 and ChatGPT01, same ESXi hardware domain; V28CM02 offline, user asked for independent destination. Offline storage/filesystem recovery is required for APP01; kernel batch not accepted complete. UTIL01 PostgreSQL batch remains verified:26 more findings cleared, evening cumulative54, last snapshot23,952 total/884 Critical/7,011 High. [Incident and recovery evidence](maintenance/2026-11-03-app01-kernel-activation.md).


Latest service maintenance: **3 November 2026**; see [installed patches and validation](maintenance/2026-11-03-service-patches-deployed.md). Baseline service-directory audit: **20 October 2026**. “Healthy” below means the service answered its expected HTTP or monitoring check during that verification; it is not a permanent guarantee.

## User-facing services

| Service | Entry point | Verified state |
| --- | --- | --- |
| Portal | https://skygridlab.com | Healthy; public information and protected administration |
| Mail | https://mail.skygridlab.com/owa | Mailbox access/delivery recovered 3 November: four queued messages DELIVER-confirmed, MAPI/mail-flow tests pass. RPC mitigation staged; controlled reboot pending storage/recovery readiness. EX01 remains the only active server |
| Files | https://drive.skygridlab.com | Unavailable/502 after APP01 filesystem failure; host powered off for recovery |
| Git | https://git.skygridlab.com | Unavailable/502; APP01 offline. GitHub remains canonical and available |
| Pelican | https://games.skygridlab.com | Public route502 during APP01 dependency outage; GAME01 itself was not restarted in this batch |
| Twitch miner 1 | https://twitch.skygridlab.com | Healthy; protected administration |
| Twitch miner 2 | https://twitch2.skygridlab.com | Healthy; protected administration |
| Wazuh security dashboard | https://security.skygridlab.com | Public route502: APP01 transit offline. SEC01 manager/indexer/dashboard remain active |
| Authentication | https://auth.skygridlab.com | APP01-hosted authentication unavailable; dependent protected routes affected |
| Monitoring and sensors | Portal Operations | Earlier all-healthy result superseded by APP01 outage; do not infer workload health from stale collectors |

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
