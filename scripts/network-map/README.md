# Current state: static picture; hosted atlas retired

The user chose a picture on16November2026. The scheduled refresh is disabled, its backend branch removed, and the hosted atlas files retained only in protected recovery. Instructions below describe the superseded deployment and must not be executed to re-enable it without a new user request.

For the current deliverable, run build-poster.py against a private inventory.json snapshot and render-poster.cjs with the existing test-only Playwright/Edge environment. Outputs are standalone PNG/SVG/PDF plus full-fidelity listener/service CSVs under ignored picture/. No web server or background collector is required to view the drawing. The checked picture uses snapshot2026-11-16T19:59:51UTC. Main labels show network-facing TCP ports below49152 and key UDP services; companion CSVs preserve every collected binding, process and exact running service name. Retire-Service.ps1 and Verify-Retirement.ps1 record removal/verification. Deployment scripts below are historical.

# SkyGrid network atlas

Live entry point: https://starlink.skygridlab.com/network-map/

Sign in with the existing SkyGrid Domain Admin account. Inventory is returned only through the existing authenticated monitoring API at `/monitoring/admin?network=1`; static HTML/CSS/JS contains no snapshot. Tokens remain in browser memory and are discarded on sign-out/expiry. SVG exports contain private topology details.

The diagram shows ESXi hardware, its physical NIC rate, virtual switching and guests, EDGE/WireGuard transit, configured Caddy/NAT routes and observed public endpoint status. Select any guest, EDGE or ESXi for exact names and ports, running services, containers, interfaces, disks and ESXi enabled firewall configuration. Search filters the detailed inventory. Configured firewall rules are not represented as proven listeners.

## Collection

`Collect-NetworkMap.ps1` loads existing user-bound vault records in memory and passes them on stdin to `collect.py`. Dependencies are the existing trusted Python3.15 environment with pyvmomi/paramiko available in `../tools-lib` or its normal Python search path. No credentials are included here. Linux inventories use sudo read-only inspection, Windows inventories use existing guest operations, and SEC01 uses its pinned SSH key. EDGE is inspected through UTIL01's existing restricted SSH account and known_hosts. Only allowlisted network metadata leaves hosts; environment values, Caddy header values, private keys and process command lines are excluded.

The collector covers SkyGrid-managed hosts only, not personal devices. It uploads the resulting private JSON to UTIL01's Monitoring directory via authenticated ESXi guest file transfer. Public DNS uses Google's JSON resolver; HTTPS connections retain original hostname SNI and certificate verification while connecting to the returned public IPv4 address. TCP probes cover only six known EDGE ports. This workstation is not an independent Internet test location.

`SkyGrid Network Map Refresh` is installed on ChatGPT01 under the existing local `hunte` account, using Interactive logon, at sign-in and every15minutes. It requires that account to remain logged in because its DPAPI vault records are user-bound. Closing the browser is fine. It has an8minute execution limit and ignores overlapping triggers. The UI reloads the saved snapshot every minute and marks snapshots older than30minutes stale. Refresh snapshot fetches the latest saved inventory; it does not trigger a new scan. Manual collection: run `Collect-NetworkMap.ps1` in the enrolled administration account. `refresh.log` is overwritten each run and contains status only.

Physical switch/router model, port-to-cable mapping, WAN capacity, tunnel throughput and devices without an enrolled path remain unknown. Virtual adapter rates are not physical bandwidth. The offline ROOTCA remains off. Storage inventory is not a health certification. Caddy's retired AI route remains configured but has no public IPv4 DNS answer; no route was reactivated.

## Deployment and rollback

`Deploy.ps1` uploads the reviewed shell and backend installer through existing ESXi/UTIL01 access. `Install-Backend.ps1` adds only the GET network query after the existing session validation and parser-checks the result. Its initial deployment restarts the monitoring API task, invalidating existing monitoring sessions briefly. It preserves all existing monitoring/control routes. Subsequent deployments do not restart it if the branch exists. `install-edge.py` atomically installs three static files under `/srv/skygrid/telemetry/network-map/`; existing Caddy static serving handles them without a route/reload, DNS change or new listener.

Backend/task originals: `C:\ProgramData\SkyGrid\Maintenance\NetworkMap-20261116` on UTIL01. Static file rollback copies: `/var/backups/skygrid/network-map-20261116` on EDGE. To roll back, disable `SkyGrid Network Map Refresh`, restore the original monitor script and restart only `SkyGrid Monitoring API`; remove only the three newly installed static files, or restore their originals if present. Preserve private inventory/recovery files according to normal retention. No game/application shutdown is required.

## Validation

- `Verify-Access.ps1`: anonymous/invalid/expired session401, authenticated complete inventory200, non-GET405 and public shell without snapshot200. It uses the existing vault in memory, logs out and never prints the token.
- `check-ui.cjs`: local headless Edge test with synthetic login and the local private snapshot. Tests SVG bounds, host selection, BRC/LDAP search, EDGE services, zoom, mobile overflow and private-data clearing at sign-out. Install the test-only pinned dependency with `npm install --prefix dev --no-save --ignore-scripts playwright@1.56.1`; screenshots stay private and ignored.
- Actual authenticated service checks and game/public routes were verified after deployment. Scheduled refresh returned0 and uploaded a fresh snapshot.

Do not commit `inventory.json`, screenshots, SVG exports, logs, dependency directories or secrets. `.gitignore` excludes these local artifacts. Store the sanitized application source in the canonical repository under `scripts/network-map/`.

Visual inspiration: [Goblinmine/homelab-diagram](https://github.com/Goblinmine/homelab-diagram). SkyGrid's application and collector are independently implemented; no upstream code or icons are bundled.
