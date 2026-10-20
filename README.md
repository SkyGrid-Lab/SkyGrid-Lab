# SkyGrid Lab

Source and operating guides for the SkyGrid domain and services. Updated **20 October 2026**, including the Dell Precision 5820 migration, portal **v38**, service consolidation, and the current domain/host security baseline. This is an archive of the actual build, not a program that should be run from beginning to end.

## Start here

| I want to… | Read |
| --- | --- |
| Find a service and its current status | [Service directory](docs/services.md) |
| Maintain or troubleshoot a service | [Operations guide](docs/operations.md) |
| Understand the network and access paths | [Architecture](docs/architecture.md) |
| Find a particular script | [Complete file index](docs/file-index.md) |
| Prepare credentials and dependencies | [Prerequisites](docs/prerequisites.md) |
| Review recent completed work and limitations | [Change log](docs/changes.md) |
| Review the current security baseline | [Security hardening](docs/security-hardening.md) |
| Understand older build scripts | [Historical script map](docs/script-map.md) |

## Repository layout

- `scripts/`: provisioning, service deployment and maintenance sources. Some are one-time installers; inspect them before use.
- `work/`: diagnostic helpers, templates and historical repairs. These are **not an ordered deployment sequence**.
- `skygridlab-portal/dist/`: historical portal source snapshot. Production publication is managed by the existing Sites source repository; see the change log for the current deployed version.
- `docs/`: navigation, service status, operations and SHA256 source manifest.
- `config/`: historical configuration references, not live runtime configuration.
- `outputs/desktop-package/`: desktop/GPO entrypoints; artwork and Rainmeter binaries are not bundled.
- `client-private-access/`: optional native WireGuard helpers. Public browser management does not require a device VPN.

Credentials, private keys, runtime configuration, installers, captured logs and screenshots are excluded. Environment-specific names and addresses are retained. Secret placeholders must be supplied securely at runtime. Cloning this repository executes nothing.
