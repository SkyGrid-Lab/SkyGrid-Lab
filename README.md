# SkyGrid Lab

Build scripts and operational tooling used to provision the `ad.skygridlab.com` lab and its services. This is a source archive of the actual build, not a single unattended deployment program. Some scripts are one-time repairs or superseded iterations. Review the target, prerequisites and current state before running anything.

## Contents

- `scripts/`: provisioning, Exchange, DNS, desktop/GPO, monitoring, remote management, Veeam and portal tooling.
- `work/`: original diagnostics, deployment helpers, templates and historical repair scripts. Older collectors and portal patchers are retained for traceability, not recommended for redeployment.
- `skygridlab-portal/dist/`: current portal v15 source; the published site's source is also managed in its existing Sites repository.
- `config/Caddyfile.current`: current HTTPS gateway routes, including protected browser management.
- `outputs/desktop-package/`: desktop package PowerShell entrypoints.
- `client-private-access/`: optional native WireGuard client setup and ZeroTier cutover helpers. Browser management does not require a client VPN.
- `docs/source-manifest.json`: inventory with original source paths and exported file SHA256 hashes.

Start with [the service and script map](docs/script-map.md) and [credentials and prerequisites](docs/prerequisites.md). Historical scripts are not an ordered runbook. Do not run all files in sequence.

## Current environment

Two domain controllers, two Exchange servers, UTIL01, APP01 and VBR01 form the lab services. Oracle EDGE provides public HTTPS and SMTP ingress. The portal includes administrative monitoring, mail health, Govee sensors, read-only public Starlink telemetry, files, Git and protected browser management.

Veeam 12.3.2.4854 is configured with three nightly jobs and 14 restore points. All six initial full backups succeeded. DC01 file recovery was validated by checksum; isolated VM boot and AD/Exchange application recovery were not tested. The initial repository is on the same vSAN cluster; an off-cluster copy remains deferred.

## Source handling

Credentials, API tokens, private keys, generated unattended answer files, installer media, binaries, screenshots and operational captures are excluded. Scripts acquire credentials at runtime from protected files, input or environment variables. Template words such as `SECRETPASSWORD` and `REPORTINGTOKEN` are placeholders.

The scripts retain environment-specific names, addresses and paths to preserve the actual build. Dependencies such as govc, VMware Tools, licensed Windows/Exchange media, Veeam media and npm packages are not bundled. No script is automatically executed by cloning this repository.
