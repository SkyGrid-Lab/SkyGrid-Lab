# SkyGrid Lab

[Operations portal](https://skygridlab.com) · [Network view](https://skygridlab.com/#network) · [Service directory](docs/services.md) · [Administrator handoff](docs/handoff/current-state.md)

SkyGrid runs its domain, mail, file services, games and monitoring on a Dell Precision 5820 with VMware ESXi. A separate Oracle Cloud gateway handles selected public services. This repository holds the operating guides and recovery history. Use the authenticated portal for live readings.

## After the RAID 5 migration

**27 December 2026 UTC** • 11 virtual machines restored • 10 running • Offline root CA preserved

| Area | Last verified outcome | Details |
| --- | --- | --- |
| File service | The original Share Drive path is available. All 119 files matched the source by SHA-256 and permissions. | [Storage and backup report](docs/maintenance/2026-12-26-util-share-disk-and-nightly-backups.md) |
| Nightly backups | Veeam is scheduled for 2 AM Eastern on UTIL01. The first full run after repair is under verification. | [Backup checks](docs/operations.md#nightly-backups) |
| Mail and certificates | Exchange mailbox connectivity and the issuing CA passed recovery checks. DHCP reservations still need confirmation. | [Exchange and CA recovery](docs/maintenance/2026-12-26-exchange-and-ca-recovery.md) |
| Storage health | The RAID volume reported no failed reads or writes. Individual SSD health remains unverified. | [Drive assessment](docs/maintenance/2026-12-26-post-raid-drive-health.md) |
| Monitoring | The portal shows the VM inventory. UniFi and Starlink telemetry have separate gaps. | [Network collection](docs/maintenance/2026-12-26-live-network-website.md) |

The new share and backup disks use the same RAID array. A host or array failure could affect both. Keep the existing independent recovery copies until a replacement has been verified.

## Administration

| Task | Guide |
| --- | --- |
| Trace traffic or locate a VM | [Architecture and network diagram](docs/architecture.md) |
| Check alerts or recover a service | [Operations](docs/operations.md) · [Security baseline](docs/security-hardening.md) |
| Resume work on a different computer | [Takeover checklist](docs/handoff/takeover-checklist.md) · [Controller handoff](docs/handoff/controller-handoff-20261226.md) |
| Prepare access | [Prerequisites](docs/prerequisites.md) · [Operating instructions](AGENTS.md) · [Startup prompts](PROMPTS.md) |
| Investigate a prior change | [Change log](docs/changes.md) · [Source index](docs/file-index.md) · [Historical scripts](docs/script-map.md) |

## Repository layout

- `scripts/`: provisioning, service deployment and maintenance sources. Some are one-time installers; inspect them before use.
- `work/`: diagnostic helpers, templates and historical repairs. These are **not an ordered deployment sequence**.
- `skygridlab-portal/dist/`: historical portal source snapshot. Production publication is managed by the existing Sites source repository; see the change log for the current deployed version.
- `docs/`: navigation, service status, operations and SHA256 source manifest.
- `config/`: historical configuration references, not live runtime configuration.
- `outputs/desktop-package/`: desktop/GPO entrypoints; artwork and Rainmeter binaries are not bundled.
- `client-private-access/`: optional native WireGuard helpers. Public browser management does not require a device VPN.

Credentials, private keys, runtime configuration, installers, captured logs and screenshots are excluded. Environment-specific names and addresses are retained. Secret placeholders must be supplied securely at runtime. Cloning this repository executes nothing. Codex-compatible working instructions are in the root [AGENTS.md](AGENTS.md), with reusable startup prompts in [PROMPTS.md](PROMPTS.md).

## Current-state rule

Only `README.md`, `AGENTS.md`, `docs/handoff/`, `docs/services.md`, `docs/architecture.md`, `docs/operations.md`, `docs/security-hardening.md`, and the newest section of `docs/changes.md` should be treated as current operational guidance. Everything else records implementation or recovery history and may reference retired systems.
