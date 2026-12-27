# Operations guide

[Home](../README.md) · [Current handoff](handoff/current-state.md) · [Services](services.md)

## Nightly backups

1. On UTIL01, inspect **SkyGrid Nightly VM Backup** in Veeam. The daily schedule is 2 AM Eastern, with 14 restore cycles and one repository task at a time. Keep the rollback clone disabled.
2. Confirm the destination is `F:\VeeamBackups` on BACKUP. Check physical datastore capacity and Windows free space. The job covers the ten running VMs. ROOTCA01 stays offline.
3. Confirm UTIL01 includes SCSI units 0, 1 and 2 and excludes unit 3. Its repository disk uses independent persistent mode. A queue while another disk is being processed is expected.
4. Inspect the latest session and each VM result. Check for ten new restore points, then validate backup integrity and perform an isolated restore test before relying on recovery. Retain independent copies on separate hardware.
5. For duplicate records, compare job IDs, repository IDs and actual files against the [repair record](maintenance/2026-12-26-util-share-disk-and-nightly-backups.md). Never infer that an older entry is disposable from its name alone.

## Storage and file access

The live Windows share is `E:\Shares\Share Drive`. Preserve the original D: copy. Before rollback, reconcile writes made since the move and check open files. Test the UNC using an authorized account and confirm the original access groups.

Check RAID logical I/O failures and controller member health separately. The last logical sample showed five failed commands and zero failed reads or writes. Do not compare that count directly to the old individual SSD statistics.

## Recovery checks

Verify the DHCP leases for EX01 and CA01 and query both DNS servers. Check Exchange database mount, MAPI, queues and bridge STARTTLS. Verify CA issuer health, renewal and revocation. [Recovery details](maintenance/2026-12-26-exchange-and-ca-recovery.md) include rollback locations.

## Before changing anything

1. Confirm the live target and the current service state.
2. Read the exact script before running it; prefer inspection and validation scripts first.
3. Capture a recoverable backup of the configuration being changed.
4. Never place credentials, tokens, private keys, runtime `.env` files, or decrypted recovery packages in Git.
5. After a change, validate the service itself, its public route, monitoring, and dependent services.

## Quick health checks

- Portal, mail, files, Git, Pelican, and both Twitch routes should answer HTTPS checks.
- The monitoring API should report `directory`, `mail`, `storage`, `git`, and `games` healthy.
- AD replication must show zero failures between DC01 and DC02.
- Exchange required services must be running, the transport queue should normally be empty, and production mailbox connectivity must pass. A mounted database flag, running Store service or OWA login page alone is not proof of mailbox delivery. See the [3 November Store/MAPI incident](incidents/2026-11-03-mailbox-connectivity.md).
- ESXI01 is currently managed directly at `https://192.168.1.137/ui/`; do not assume VCSA is available.

## Identity, DNS and Windows servers

- DC01 and DC02 provide AD and DNS. Keep both online for normal domain operation and verify replication after policy or network changes.
- EX01 is the only active Exchange server. Creating an AD account does not create a mailbox; update Exchange and the edge recipient allowlist separately.
- Preserve SMTP2GO sender authorization and the active EDGE-to-EX01 route. Do not reintroduce EX02 into mail flow.
- UTIL01 holds monitoring, service bridges and DPAPI-protected administrative records. DPAPI files are bound to their Windows account/machine and are not portable recovery secrets.
- The applied Windows baseline and recovery locations are documented in [security-hardening.md](security-hardening.md).

## Linux service hosts

- APP01, GAME01 and TWITCH01 accept key-only SSH and deny root login.
- Keep UFW, Fail2ban and unattended upgrades active.
- Validate SSH syntax with `sshd -t` before reloading SSH.
- Do not add administrators to the Docker group merely to avoid `sudo`; Docker-group membership is effectively root access.
- APP01 contains persistent file/Git application state. GAME01 contains Pelican, Wings and game data. TWITCH01 contains miner session/state. Back up application data before rebuilds or major upgrades.

## Games and Twitch

- Pelican uses its own account. Preserve its database, Wings identity and game volumes.
- Back up Minecraft worlds before modpack or plugin replacement.
- The portal’s Pelican and Twitch update buttons invoke constrained server-side maintenance; review their logs when an update reports failure.
- Twitch miner endpoints are `8080` and `8081` on TWITCH01. Both returned HTTP 200 after the 20 October hardening pass.

## Automated security patching

- Windows security updates run weekly on Saturday in this order: DC02 at 02:00, DC01 at 03:00, EX01 at 04:00, and UTIL01 at 06:00.
- SEC01 runs the Linux security playbook weekly on Sunday at approximately 03:15 with a randomized delay. Targets are processed one at a time.
- Neither workflow automatically reboots servers. Review reboot-required state and service validation before scheduling a restart.
- Linux prechecks require connectivity, at least 2 GiB of free root-disk space, and a clean package database. Postchecks require no failed services plus active Wazuh and VMware guest tools.
- Check current patch enrollment on ChatGPT01 separately from its controller role.

## Monitoring, telemetry and sensors

- Public Starlink telemetry must remain read-only. Control actions require current administrator authorization.
- Govee and other API credentials remain server-side.
- Treat stale reports as “unknown,” not “healthy” or “failed,” until the collector path is verified.
- Keep public status wording high-level; private host details belong in protected operations views and this repository.

## Retired components

- Colibri AI is retired. Do not rerun its installer or republish `ai.skygridlab.com` without a new design and explicit approval.
- EX02 is retired. Do not force-delete its Exchange object from Active Directory.
- The old three-host vSphere layout, VCSA migration workflow, Veeam scheduling notes, and October migration package are historical references.

For implementation history, see [changes.md](changes.md), [script-map.md](script-map.md), and the explicitly archived [migration package](migration/README.md).


<details>
<summary>Earlier migration, monitoring and maintenance notes</summary>

## Exchange and CA restored — 26 December 2026 21:54 UTC

EX01 now uses verified router DHCP192.168.1.214; CA01 uses192.168.1.219. Original NICs are connected/startConnected=true. The owner approved EX01's UAC helper; existing DOMAINADMIN now works normally with full guest privileges. No password reset/new credential export. Do not apply the older .177/.178 proposals over this working recovery; permanent gateway reservations still need verification.

Private DNS, UTIL's existing SMTP bridge and EX01's narrow monitoring-source rule were repaired. Both DCs agree on the updated names. Exchange Transport is running, mailbox database mounted, MAPI passed, queue empty; public OWA reaches sign-in, Autodiscover correctly requests authentication, and bridge STARTTLS validates the current mail certificate through12March2027. EX01 reports fresh metrics. No message was sent or user mailbox read.

CA issuer TLS/health passed. Corrected its stale self-hosts override, preserving rollback; normal wait-online/certbot runs succeeded and pilot certificate renewed through25January2027. No failed CA units remain. EX01's active managed leaf through18January now passes online chain/revocation validation. Expired superseded leaves retained.

Three active dashboard alerts remain: Starlink telemetry, unresolved physical SSD assessment, and no recent nightly Veeam success. Veeam remains disabled with last success20December and only60.8GB free at its local destination; current scope/references and independent destination still need review. All three shelf sensors report offline despite a fresh collector. Gateway pin differs and strict TLS fails, so reservations/UniFi telemetry remain blocked on trusted administration. Sites version50 fixes misleading backup wording. The sole scheduled controller was re-enabled with current-state/read-only gates; disruptive work remains held. [Full evidence and rollback](maintenance/2026-12-26-exchange-and-ca-recovery.md).

## CA01 DHCP and issuer validation (2026-12-26 15:17 UTC)

Before assigning CA01 .177 statically, confirm the router has no outstanding conflicting lease and excludes .177 from dynamic allocation or reserves it for the restored MAC. The historical reservation covers .176 on a different MAC. Preserve an exact root-only netplan rollback and validate generation before applying.

## Recovery gates — 26 December 2026 14:54 UTC

Before using the CA01 address procedure, reconcile live DHCP configuration and the restored NIC MAC with the documented reservation, then verify rollback. The UTIL01 SMTP portproxy still targets EX01 at .152. Verify authorized guest access and obtain separate authorization for any mail-flow change before proceeding with EX01. See [current recovery state](handoff/current-state.md).

## SkyGrid recovery controller — 26 December 2026

ChatGPT01 is the sole recovery controller. Its guarded local Codex task `SkyGrid-Controller-ChatGPT01` repeats every 30 minutes while the designated user is logged on. Check task state and last result and the local `controller-transition.json` before relying on it. V28CM02's former continuation schedule is paused. Keep its recovery media intact and avoid running a second controller. See the [controller handoff](handoff/controller-handoff-20261226.md) for the recovery sequence, validation and rollback boundaries.

## Actionable iPhone push alerts — 28 November 2026, 17:49 UTC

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

# Operations guide

## Network picture — 16 November 2026 UTC

At the user's request, replaced the hosted atlas with standalone PNG/SVG drawings from a fresh **19:59:51UTC** snapshot. Diagram includes ESXi/all11VMs, EDGE/transit, reported physical/virtual link rates, network services/ports, public routes/checks and storage. Full listener/process/service tables remain companion private CSVs. Unknown switch/router/throughput values remain labelled; ROOTCA stays offline. Rendering source: [build-poster.py](../scripts/network-map/build-poster.py).

Disabled ChatGPT01's **SkyGrid Network Map Refresh** task, surgically removed the added backend branch, and moved EDGE's atlas directory to protected recovery at /var/backups/skygrid/network-map-retired-20261116. Private JSON moved from Monitoring to UTIL01's NetworkMap-20261116 recovery directory. Existing authenticated monitoring works, the atlas is no longer served, and all five monitoring groups returned healthy at20:04:57UTC. No public DNS/Caddy routing/firewall/game/VM changes. The brief monitoring-task restart invalidates old monitoring sessions. Poster artifacts stay private in the administration workspace; no inventory or images committed.


## Current patch follow-up — 9 November 2026

See [the full sweep](maintenance/2026-11-09-domain-patch-sweep.md) before resuming: routine userspace/definitions and Pelican are updated, but kernels, Tools reboot/EX01 RPC activation and coordinated application upgrades are still pending. SEC01's package audit is clean after a targeted initramfs retry; do not reboot it to diagnose the storage fault. Protect workloads on independent healthy storage first; V28CM02 was unreachable during this session. Do not override Wazuh agent holds or replace APP01's custom images with unmodified upstream images.

Monitoring8091 exposes **/status**. Its current certificate identifies **files.skygridlab.com**, so skygrid-util01.ad.skygridlab.com is not a valid TLS name for that binding. Verified local diagnostic command on UTIL01:

```powershell
curl.exe --silent --show-error --fail --max-time 15 --resolve 'files.skygridlab.com:8091:192.168.1.154' 'https://files.skygridlab.com:8091/status'
```

This retains ordinary certificate validation and does not change DNS. Confirm observedUtc freshness and service reporters. Do not add certificate-validation bypasses. Correct long-term certificate/hostname alignment separately. A healthy aggregate storage service does not clear physical ESXi disk errors.


</details>
