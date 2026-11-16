# Operations guide

## Network atlas — deployed 16 November 2026 UTC

[Open the protected network atlas](https://starlink.skygridlab.com/network-map/) using the existing Domain Admin sign-in. Zoomable/exportable topology covers ESXi, all11VMs (10online; ROOTCA stays off), EDGE/WireGuard, link rates, exact listening ports/processes, services, containers, disks, configured public routes and public-DNS/HTTPS/TCP observations. Verified ESXi physical uplink1000Mb/s; guest10Gb/s rates are virtual. Snapshot access uses existing authenticated /monitoring/admin?network=1; anonymous/invalid/logged-out401 and non-GET405 tested. No inventory is embedded in public shell. No game/app/VM restart, DNS, firewall or Caddy routing change. Initial monitoring API task restart only; original script/task retained.

Automatic15minute refresh on ChatGPT01 runs under existing local hunte Interactive logon and requires that account to remain signed in; UI marks data older than30minutes stale. Physical router/switch model/port layout and WAN/tunnel throughput remain unknown; personal devices excluded. Old AI route exists in Caddy but has no public IPv4 DNS answer; it was not reactivated. [Source, deployment, validation and rollback](../scripts/network-map/README.md).


This guide contains current, safe operating rules. Files under `scripts/`, `work/`, `config/`, `skygridlab-portal/dist/`, and `docs/migration/` include historical implementation material and are not an ordered deployment plan.

## Current patch follow-up — 9 November 2026

See [the full sweep](maintenance/2026-11-09-domain-patch-sweep.md) before resuming: routine userspace/definitions and Pelican are updated, but kernels, Tools reboot/EX01 RPC activation and coordinated application upgrades are still pending. SEC01's package audit is clean after a targeted initramfs retry; do not reboot it to diagnose the storage fault. Protect workloads on independent healthy storage first; V28CM02 was unreachable during this session. Do not override Wazuh agent holds or replace APP01's custom images with unmodified upstream images.

Monitoring8091 exposes **/status**. Its current certificate identifies **files.skygridlab.com**, so skygrid-util01.ad.skygridlab.com is not a valid TLS name for that binding. Verified local diagnostic command on UTIL01:

```powershell
curl.exe --silent --show-error --fail --max-time 15 --resolve 'files.skygridlab.com:8091:192.168.1.154' 'https://files.skygridlab.com:8091/status'
```

This retains ordinary certificate validation and does not change DNS. Confirm observedUtc freshness and service reporters. Do not add certificate-validation bypasses. Correct long-term certificate/hostname alignment separately. A healthy aggregate storage service does not clear physical ESXi disk errors.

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

## Virtualization and backups

- ESXI01 at `.137` is the verified management endpoint. VCSA01 was unavailable during the last audit; do not run old PNID/certificate migration scripts as a repair shortcut.
- The protected portal shutdown control uses the fail-closed sequence in [domain-shutdown.md](domain-shutdown.md). It stops guests gracefully and leaves ESXI01 powered on in maintenance mode.
- A snapshot is a rollback point, not an independent backup.
- The Veeam job completed a successful full backup on 22 October 2026. Treat the separate emergency copy as protected only after source/destination counts and bytes match, `.vbm`, `.vbk`, and `.vib` files are present, and destination permissions are verified.
- Continue to require a recent successful job, an independent copy, and a documented restore test before claiming recoverability. A completed copy alone is not a restore test.
- Watch SSD `PHYM816201EH1P9DGN` for increases above the 23 October baseline of 22 failed commands and 20 failed reads. Any increase or new matching vmkernel errors requires workload protection and replacement planning.
- Preserve the EX02 recovery databases and audit evidence until the supported Exchange cleanup is complete.

## Automated security patching

- Windows security updates run weekly on Saturday in this order: DC02 at 02:00, DC01 at 03:00, EX01 at 04:00, and UTIL01 at 06:00.
- SEC01 runs the Linux security playbook weekly on Sunday at approximately 03:15 with a randomized delay. Targets are processed one at a time.
- Neither workflow automatically reboots servers. Review reboot-required state and service validation before scheduling a restart.
- Linux prechecks require connectivity, at least 2 GiB of free root-disk space, and a clean package database. Postchecks require no failed services plus active Wazuh and VMware guest tools.
- ChatGPT01 is not enrolled until its guest tools and network identity are available.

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
