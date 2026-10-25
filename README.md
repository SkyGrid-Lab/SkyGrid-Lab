# SkyGrid Lab

Source, current operating guidance, and historical build records for the SkyGrid domain. Updated **20 October 2026** after a live service and repository audit. Start with the short current-state documents below; treat implementation scripts and migration material as historical unless a current runbook explicitly references them.

## Start here

| I want to… | Read |
| --- | --- |
| Find a service and its current status | [Service directory](docs/services.md) |
| Transfer administration to a new Codex workstation | [Current handoff](docs/handoff/current-state.md) and [takeover checklist](docs/handoff/takeover-checklist.md) |
| Maintain or troubleshoot a service | [Operations guide](docs/operations.md) |
| Understand the network and access paths | [Architecture](docs/architecture.md) |
| Find a particular historical script | [Complete file index](docs/file-index.md) |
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

Credentials, private keys, runtime configuration, installers, captured logs and screenshots are excluded. Environment-specific names and addresses are retained. Secret placeholders must be supplied securely at runtime. Cloning this repository executes nothing. Codex-compatible working instructions are in the root [AGENTS.md](AGENTS.md), with reusable startup prompts in [PROMPTS.md](PROMPTS.md).

## Current-state rule

Only `README.md`, `AGENTS.md`, `docs/handoff/`, `docs/services.md`, `docs/architecture.md`, `docs/operations.md`, `docs/security-hardening.md`, and the newest section of `docs/changes.md` should be treated as current operational guidance. Everything else records implementation or recovery history and may reference retired systems.
