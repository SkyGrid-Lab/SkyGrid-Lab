# Service directory

[Home](../README.md) · [Architecture](architecture.md) · [Operations](operations.md)

These are the configured routes and the most recent recovery observations as of 27 December 2026 UTC. Check the portal for current availability. A sign-in page alone cannot confirm successful application use.

| Service | Entry point | What to check |
| --- | --- | --- |
| Portal | [SkyGrid](https://skygridlab.com) | Administrator access protects the live inventory and alerts |
| Mail | [Outlook on the web](https://mail.skygridlab.com/owa) | EX01 passed MAPI, queue and sign-in route checks on 26 December |
| Web files | [Nextcloud](https://drive.skygridlab.com) | Check APP01, storage and LDAP |
| Windows files | `\\SKYGRID-UTIL01\Share Drive` | Encrypted SMB on E: verified from another computer |
| Git | [Gitea](https://git.skygridlab.com) | Internal mirror alignment is unverified. GitHub is canonical |
| Game management | [Pelican](https://games.skygridlab.com) | Check Wings and both game servers separately |
| Minecraft | Modded TCP 25565 and BRC 1-27 TCP 25566 | Both answered protocol checks on 26 December |
| Twitch | [Miner 1](https://twitch.skygridlab.com) and [Miner 2](https://twitch2.skygridlab.com) | Local HTTP 8080 and 8081 recovered. Check account sign-in separately |
| Wazuh | [Security](https://security.skygridlab.com) | SEC01 services recovered. Check agent freshness |
| Authentication | [Authelia](https://auth.skygridlab.com) | Test an authorized protected route |
| Private PKI | CA01 on TCP 9443 | Check issuer health, renewal history and revocation access |
| Backups | UTIL01 Veeam console | Check all ten tasks and restore points on F: |
| Virtualization | [ESXI01](https://192.168.1.137/ui/) | Management LAN access required |

UniFi bandwidth samples were stale after a certificate mismatch. Starlink telemetry and the three shelf sensors also need separate checks. [Network collection notes](maintenance/2026-12-26-live-network-website.md) describe the portal data sources.


<details>
<summary>Earlier records and procedures, retained for reference</summary>

### Actionable iPhone push alerts — 28 November 2026, 17:49 UTC

Configured ntfy delivery at the user's request; the user confirmed **subscribed and test received** on their iPhone. No subscription topic, push/read token, private key or credential blob is committed.

- Independent EDGE01 `skygrid-push.timer` checks every minute and can report loss of the ESXi-hosted monitoring service. Pushes contain only a generic issue count and a link to the authenticated portal; private details stay in the existing dashboard and root-private EDGE state.
- Critical conditions require at least two observations separated by 60 seconds; warnings must persist ten minutes. Issue fingerprints suppress duplicates, reminders occur after six hours, recovery requires two clear observations, and automatic sends are bounded at 60/day. These are application delivery settings, not an iOS Focus/Silent Mode override.
- UTIL01 `SkyGrid Backup Alert Observer` runs as SYSTEM at startup/every five minutes: Veeam service failures, unsuccessful latest nightly backup and no successful nightly backup in 36 hours. The existing Windows monitoring supplies required-service, missing-report, disk, memory, certificate, mail-queue, application and snapshot alerts.
- ChatGPT01 `SkyGrid Host Alert Observer` runs as SYSTEM at startup/every five minutes from protected `C:\Program Files\SkyGridPushObserver`. It checks expected VM power state (offline ROOTCA excluded), Linux required/failed services, expected containers and health checks, root free space, memory/load pressure, CA/security services, Minecraft ports, recent Pelican failed/stuck backups, and recent ESXi storage-path log failures. The unresolved ESXi hardware incident remains an explicit open alert until physical assessment and verified closure.
- EDGE also checks public portal/mail/files/Git/Pelican/Twitch/security HTTPS routes with normal TLS checks, plus its Caddy/Postfix/Rspamd/Redis/WireGuard units. Expected authentication-required responses are accepted; a responding login page does not prove all authenticated application functions.
- Monitoring uses a separate read-only bridge credential at `/monitoring/admin?push=1`. Anonymous/invalid credentials were denied401; the bridge accepted GET, rejected POST405, and could not access normal administrator/update routes. Existing administrator login, UniFi graphs and service monitoring remain working. No new public listener, firewall, DNS or mail-flow change.
- Existing observer credentials were re-protected on the same ChatGPT01 machine under SYSTEM/Administrators-only storage; they were not exported to EDGE or copied as portable DPAPI records. EDGE stores only its scoped read token and topic in a root-owned0600 configuration. Source code is protected from ordinary-user writes. The task uses a process-only local-script execution policy; machine execution policy was unchanged.

Validation: both Windows observers last result0; EDGE timer enabled/active and last service result success; backend publish accepted; user confirmed iPhone receipt; debounce/recovery checks passed; all five service groups healthy after installation. Current private alerts include the known ESXi storage incident, failed `skygrid-twitch-update.service`, and unavailable Starlink telemetry. No automatic remediation or alert dismissal was performed.

Limits: this covers the listed checks, not every log line, Minecraft TPS regression, authenticated application workflow, security exploit or unknown device. EDGE loss, push-provider/Internet failure or iPhone notification settings can prevent delivery; there is no separate third-party dead-man monitor. Missing/stale extended observations generate coverage alerts rather than claiming healthy state. V28CM02 is a periodically connected recovery destination, not an always-on service target. Full vulnerability remediation and the storage/ESXi/Exchange blockers remain open.

Rollback: disable `skygrid-push.timer` on EDGE and the two named Windows alert-observer tasks; the pre-change monitoring server is at UTIL01 `C:\ProgramData\SkyGrid\Maintenance\Push-20261128\MonitorServer.before.ps1`. Preserve the newer UniFi/certificate features when restoring any prior file. Do not reset production services or backup jobs as part of notification rollback. Sanitized implementation is under [scripts/push-alerts](../scripts/push-alerts).

## Current service directory

### Network picture — 16 November 2026 UTC

At the user's request, replaced the hosted atlas with standalone PNG/SVG drawings from a fresh **19:59:51UTC** snapshot. Diagram includes ESXi/all11VMs, EDGE/transit, reported physical/virtual link rates, network services/ports, public routes/checks and storage. Full listener/process/service tables remain companion private CSVs. Unknown switch/router/throughput values remain labelled; ROOTCA stays offline. Rendering source: [build-poster.py](../scripts/network-map/build-poster.py).

Disabled ChatGPT01's **SkyGrid Network Map Refresh** task, surgically removed the added backend branch, and moved EDGE's atlas directory to protected recovery at /var/backups/skygrid/network-map-retired-20261116. Private JSON moved from Monitoring to UTIL01's NetworkMap-20261116 recovery directory. Existing authenticated monitoring works, the atlas is no longer served, and all five monitoring groups returned healthy at20:04:57UTC. No public DNS/Caddy routing/firewall/game/VM changes. The brief monitoring-task restart invalidates old monitoring sessions. Poster artifacts stay private in the administration workspace; no inventory or images committed.


### Application updates — completed 14 November 2026 UTC

Both Twitch miners now **2.5.0**, Pelican Panel **1.0.0-rc.3**, Wings **1.0.0-rc.2**. Both Minecraft processes stayed uninterrupted; authenticated Wings API and public Minecraft routes pass. Existing settings/plugins/environment, ATM10 12GiB heap, server/node budgets, schedules and six-backup retention preserved. Actual required SMTP TLS verified; post-update BRC backup31 succeeded. **Both miners still need Twitch sign-in**, already required before updating; container health does not establish mining. Root-private rollback retained. [Execution and recovery details](maintenance/2026-11-14-miners-pelican-update.md).


### RAM sizing — completed 14 November 2026 UTC

Completed the authorized graceful offline resizes: **APP01 8GiB,DC01/DC02 12GiB each,GAME01 24GiB**. Running assigned RAM172→132GiB; observed host consumption122.26→95.43GiB (~26.83GiB physical reclaimed),32.25GiB measured headroom. ATM10 panel memory16384 plus persistent JAVA_TOOL_OPTIONS=-Xmx12G, live12GiB heap verified; node budget22528. BRC unchanged. Both DCs synchronized/GC-ready,replication zero errors; APP services and both public game ports pass; idle ATM10 20TPS. Reboots activated APP/GAME kernel7.0.0-43. Recovered recurring Exchange Store/RPC condition with Health Manager-only restart: MAPI Success,queues empty,8DELIVER events; EX01 allocation/VM/Store/Transport unchanged. Recovery copies and scoped rollback retained. [Execution, evidence and limits](maintenance/2026-11-14-ram-resize.md).

### BRC public connection and EDGE access — completed 10 November 2026 UTC

Public **brc.skygridlab.com** A/SRV and the complete TCP25566 path (OCI NSG → EDGE nftables → APP01 WireGuard transit → GAME01) are verified. Internet status returns **Minecraft Java26.3/protocol777**; explicit fallback **brc.skygridlab.com:25566**. ATM10/public25565 still returns1.21.1, both game containers retain their previous start times, and games/git/mail HTTPS return200. EDGE administrator **skygrid-admin** was created and tested with SSH plus sudo; password remains locked. Protected key, verified known_hosts, Connect-EDGE.ps1, README.txt and access-status.json are on UTIL01 under **C:\\ProgramData\\SkyGrid\\Credentials\\EDGE01**. Key accepts only source **75.139.103.60/32**. Existing accounts/keys preserved. Temporary Oracle recovery keys were removed from opc/ubuntu after session closure; Bastion retained as restricted recovery infrastructure. [Configuration and recovery details](maintenance/2026-11-10-brc-1-27.md).

BRC server6 retains its separate vanilla world,4GiB panel RAM,2-core CPU quota, daily03:20America/New_York backup schedule and six-backup retention. Initial backup20 succeeded. SSD64/31/31 was unchanged at04:55UTC; independent storage recovery remains pending.

### Domain patch sweep — 9 November 2026 UTC

Pelican **1.0.0-rc.2** installed with plugins, required-TLS mail, daily03:00NewYork schedule,6-backup retention and locked recovery points preserved. Installed46 routine Linux package updates across APP01/GAME01/CA01/SEC01; TWITCH01 userspace current. Both containerd activations preserved all running container PIDs. Defender1.463.210.0 on all five Windows machines; EX01 UCMA KB3175339 and Cloudflared2026.10.7 installed; ChatGPT01 Python3.15.2 verified. AD replication/MAPI/Minecraft/public routes/Wazuh pass. SEC01 initramfs sync error recovered with a validated boot archive and one targeted dpkg configure retry; audit clean. **Not fully patched:** new kernels/Tools reboot, Wazuh4.14.10, custom Nextcloud34.0.5/Gitea28.3.0, Redis7.4.12 and Twitch2.5.0 remain pending recovery/compatibility work. SSD now64 failed commands/31reads/31writes, stable14:55–15:20UTC; V28CM02 still unreachable. No host/VM reboot. EDGE OS coverage unavailable; ROOTCA01 remains off. Monitoring's correct route is /status;8091 currently presents files.skygridlab.com certificate, requiring matching validated TLS name rather than the old utility FQDN. [Full coverage, rollback, validation and ordered remaining work](maintenance/2026-11-09-domain-patch-sweep.md).

### Pelican automation / mail recovery — 9 November 2026 UTC

Daily ATM10 backups and owner email notifications configured/tested. A repeated Exchange Store/RPC outage blocked initial delivery despite Mounted=true; Health Manager-only stop/start restored MAPI and actual backup-notification delivery. Store/Transport stayed running. The previously staged RPC mitigation still needs its planned reboot; recurrence prevention is unverified. [Evidence and remaining activation](maintenance/2026-11-09-pelican-backups-email.md).

### Network/host assessment — 5 November 2026 UTC

Completed bounded network-wide checks and temporary standard-user authorization tests; APP01 containers and Minecraft remain online. Management reachability, ESXi lifecycle, legacy TLS and identity/logging gaps require follow-up. SSD ...1EH now27 failed commands/24 reads/onewrite, stable repeat; the physical fault is unresolved. The test account is disabled onbothDCs and its protected credential record remains after a blocked cleanup action. [Assessment, limits and next order](maintenance/2026-11-05-network-host-assessment.md).

### Recovery validation — 4 November 2026

APP01 services restored on kernel 7.0.0-42 after boot-time journal/filesystem repair; GAME01 passes service/Minecraft status checks. **Physical storage remains faulty** (SSD ...1EH26/23/1); working routes do not establish a durable hardware repair. Independent encrypted preboot application/SQL/runtime recovery copy on V28CM02 passed all six encrypted/decrypted hashes and archive-path validation at02:12:54UTC; private key retained there. This is targeted recovery, not a full VM restore test. [Recovery evidence and remaining order](maintenance/2026-11-04-app01-game01-recovery.md).

Latest service maintenance: **9 November 2026**; see [domain sweep and pending updates](maintenance/2026-11-09-domain-patch-sweep.md). Previous batch: **3 November 2026**; see [installed patches and validation](maintenance/2026-11-03-service-patches-deployed.md). Baseline service-directory audit: **20 October 2026**. “Healthy” below means the service answered its expected HTTP or monitoring check during that verification; it is not a permanent guarantee.

### User-facing services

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

### Infrastructure management

| Component | Current state |
| --- | --- |
| ESXI01 | Direct interface at `https://192.168.1.137/ui/` answered successfully from the management LAN |
| VCSA01 / public vCenter route | Not reachable during the 20 October audit; use ESXI01 directly until vCenter is intentionally restored |
| Veeam / independent VM backups | ESXi certificate connection refreshed and inventory/host rescan verified 3 November. Latest backup retries failed before that repair; a new successful independent backup/restore remains unverified. User authorized continued patching despite the storage incident; see current deployment evidence |
| Starlink telemetry | Public read-only telemetry remains part of the portal; controls require administrator authorization |

### Private domain CA — verified 3 November 2026

CA01 (.176) issues 30-day server TLS certificates through its restricted ACME endpoint. ROOTCA01 remains off/disconnected. Domain GPO distributes root/intermediate trust and ESXi's exact standalone certificate. UTIL01/DC01/DC02/EX01 have tested automatic management-certificate renewal; both DCs also serve validated LDAP/GC TLS. EX01 uses a native-CSR service, the other three use SYSTEM tasks. Linux/application trust and off-ESXi encrypted CA recovery are verified. New-machine enrollment, full isolated restoration and portable recovery-key backup remain separate follow-up work. See [CA runbook](private-ca.md) and [deployment evidence](maintenance/2026-11-03-domain-certificates.md).

### Retired or historical

- **Colibri AI** and `ai.skygridlab.com` are retired. Colibri scripts remain only as historical build records.
- **SKYGRID-EX02** is retired from active mail flow and monitoring expectations. Its Exchange server object remains pending a supported recovery/uninstall workflow.
- The three-host vSphere topology, old VCSA migration procedure, and October 2026 migration package are historical records, not current runbooks.
- `skygridlab-portal/dist/` is a source snapshot. Production publication is managed separately.

### Known gaps

- A separate off-host/off-cluster VM backup with a demonstrated restore is not currently verified.
- VCSA availability and any dependent integrations need deliberate recovery or retirement.
- External alert delivery is not currently documented as verified.

For safe operating steps, use the [operations guide](operations.md). For older implementation details, use the [historical script map](script-map.md).


</details>
