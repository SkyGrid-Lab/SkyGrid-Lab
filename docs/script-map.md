# Historical service and script map

This map describes the earlier v15 archive. For current state and access, use [services](services.md) and [operations](operations.md).

## Provisioning and directory

`scripts/New-SkyGridProvisioningMedia.ps1`, `New-SkyGridUtil01Media.ps1`, `New-SkyGridApp01.ps1`, `New-SkyGridVbr01.ps1` and `New-SkyGridEdgeCloudInit.ps1` create VM/media bootstrap artifacts. Generated artifacts can contain credentials and must remain outside Git. DNS registration and repair helpers are in `scripts/`. `SkyGrid-DirectoryAccounts.ps1` implements protected AD account creation; mailboxes and the gateway recipient allowlist require separate provisioning.

## Exchange and mail

Prerequisites and setup: `Install-SkyGridExchangePrereqs.ps1`, `Complete-SkyGridExchangePrep.ps1`.

TLS: `Prepare-SkyGridExchangeTlsPackage.ps1`, `Install-SkyGridExchangeTls.ps1`, `Renew-SkyGridExchangeTls.ps1`.

Relay and gateway: `work/Configure-SkyGridSmtpRelay.ps1`, `work/install-inbound-gateway.sh`, `work/configure-gateway-relay.py`, `work/Prepare-SkyGridInboundBridge.ps1`.

DNS: `Set-SkyGridSmtp2GoDns.ps1`, `Switch-SkyGridInboundMx.ps1`, `Complete-SkyGridMailSpf.ps1`. Static gateway recipients must be refreshed when mailboxes or aliases change.

## Desktop branding

`Install-SkyGridWallpaperGpo.ps1`, `Repair-SkyGridDesktopGpo.ps1`, `Sync-SkyGridDesktop.ps1`, `Render-SkyGridBackground.ps1`, `Refresh-SkyGridDesktop.ps1` and `outputs/desktop-package/` provide the GPO/package pipeline. Approved artwork and third-party Rainmeter skin binaries are not bundled. `work/Apply-VbrBranding.ps1` and `Fit-VbrLockScreen.ps1` are the VBR-specific deployment history. USMC-named scripts in `work/` belong to earlier environment repairs.

## Monitoring and telemetry

Windows: `SkyGrid-MonitorServer.ps1`, `SkyGrid-MonitorAgent.ps1`, `SkyGrid-VbrMonitorAgent.ps1`.

Linux: `skygrid_linux_metrics.py`, `work/app-collector-expanded.py`, `work/edge-collector-expanded.py`.

Environment: `skygrid-govee.py`; sensor history is private. Operations ingestion accepts bounded 512KB payloads; other JSON routes retain their smaller limit.

Starlink: `SkyGrid-StarlinkAccess.ps1`, `work/Install-SkyGridStarlink.ps1`, `work/Finish-StarlinkBridge.ps1`. Public telemetry is read-only; controls require a current Domain Admin session and product confirmation. The upstream telemetry application's dependencies and compiled binary are not bundled.

## Browser and native remote management

`skygrid-remote-auth.py`, the `skygrid-remote-*` service/container/firewall files and `config/Caddyfile.current` implement Guacamole access through the portal. Veeam and vCenter use the existing VBR Windows desktop. `work/Prepare-VcenterBrowserDesktop.ps1` creates its vCenter shortcut; supply the verified VMCA DER certificate separately.

Browser access needs no device VPN. `configure-edge-private-access.py`, `configure-app-private-access.py` and `client-private-access/` provide the optional native WireGuard route. Review interface names and addresses before reuse.

Remote HTTP and WebSocket handshakes check the portal session and live AD membership. An established WebSocket is not continuously reauthorized server-side. Logout unloads the portal frame. The desktop is shared, not isolated per viewer. The retained Guacamole desktop path is separate from current Authelia MFA-protected direct VCSA access.

## Veeam

`New-SkyGridVbr01.ps1` provisions the server; `Install-SkyGridVbrTools.ps1` installs Tools. Media/staging helpers are retained in `scripts/`; installation was ultimately completed interactively. Do not launch a duplicate installer.

Configuration: `work/Configure-VbrRepository.ps1`, `Register-VbrVcenter.template.ps1`, `Configure-VbrJobs.ps1`, `Configure-VbrGuestProcessing.template.ps1`.

Validation: `work/Inspect-VbrBackupSessions.ps1`, `Test-VbrDcFileRecovery.ps1`.

Reporting: `scripts/SkyGrid-VeeamCollector.ps1`, `work/Install-VbrReporting.template.ps1`, `Configure-BackupIngestion.template.ps1`. The scheduled collector uses TLS and source-restricted token authentication.

## Portal and tests

`skygridlab-portal/dist/` is a historical portal snapshot, not the production publication source. Older `Add-*`, `Expand-*`, `Integrate-*` and `Update-*` tools record implementation history. Do not apply an older patcher to the current portal.

Colibri installation and publication scripts are retained only to explain the retired build. They are not current service-management entrypoints.

JavaScript tests require Node.js and jsdom. Python collectors need the packages used by their respective services. Tests which access live infrastructure require separate credentials and must be intentionally selected.

## Internal service DNS completion

`Repair-SkyGridPortalDns.ps1` supplies the website apex records in the internal split DNS zone. `Repair-SkyGridPortalServiceDns.ps1` adds Files/Git gateway names. `Set-SkyGridVcsa01Dns.ps1` adds the private appliance name. `Complete-SkyGridServiceDns.ps1` fills confirmed server names and Twitch miner aliases while refusing conflicts. Apex CDN addresses are an observed snapshot and must be revalidated if public hosting changes.

Twitch Drops Miner is available internally at `http://twitch.skygridlab.com:8080/` and `http://twitch-miner.skygridlab.com:8080/`, both targeting `192.168.1.35`. DNS does not supply TLS, authentication or public access to this service.
