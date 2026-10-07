# Operations guide

## Before changing anything

Read the service directory and the exact script. Confirm target, credentials, prerequisites and whether it is an installer, diagnostic or repair. Historical scripts can represent superseded behavior. Do not run the entire repository. Make a current backup before identity or certificate changes; never delete snapshots belonging to active backup tasks.

## Authentication and vCenter

Use the protected public VCSA name remotely. Sign in with the Domain Admin account and its user-enrolled authenticator, then vSphere credentials. Remember me is disabled because it caused session failures. Authelia read/write buffers are 16384 to support long SAML requests. Preserve its database encryption and session secrets; do not rerun its installer or rotate them as a troubleshooting step. Do not register another person's TOTP seed.

VCSA PNID migration and certificates are complete. Do not repeat the hostname workflow. After future TLS changes refresh validated collector pins and Veeam trust, rescan inventory and confirm all three hosts connected. Keep rollback protection until the change is accepted.

## Backups

Inspect `work/Inspect-VbrBackupSessions.ps1` before retrying anything. Never duplicate active jobs. Nightly schedule: DC 01:00, Exchange 01:30, Services 02:00, 14 restore points. Windows AD/Exchange application-aware processing is required. Reporting runs every five minutes using authenticated TLS ingestion. Check job failure, restore-point age and report freshness. Plan an off-cluster copy and isolated/application recovery testing separately.

## Colibri

APP units: `skygrid-colibri.service` and completed `skygrid-colibri-download.service`. Runtime root is `/opt/skygrid-colibri`; private model/history is `/var/lib/skygrid-colibri`. Private API binds `10.90.0.3:18088`, only EDGE is permitted. API credentials stay in root-only `/etc/skygrid-colibri.env` and are injected server-side by the protected proxy. Never paste them into the browser or enable insecure binding. Caddy configuration containing that header must remain root:caddy mode 640.

Model: Kreuzzelg/qwen36-35b-a3b-colibri-i4-gs64, pinned revision `c619aa594ad1e70af82168fb6b4878427896e21c`; source commit `ce370e87d7b623d7759b52ec2007d75fc5b0e87e`. Downloaded file sizes and published LFS SHA256 values were verified. RAM planner 8 GB, hard service limit 10 GB, CPU quota 200%, context 2048, CPU only. Response latency is several minutes; avoid duplicate requests while one is running. Installation helpers preserve actual build history, not a generic unattended installer.

## Games and mail

Pelican uses a separate account. The login helper reads its protected DPAPI credential on the provisioning Windows user; never commit its output. Use the persistent configured queue worker rather than launching duplicate foreground workers. Existing Java and Bedrock worlds are separate; take a backup before modpack replacement, which may remove existing mod files.

Exchange mailboxes and the gateway's static recipient allowlist require separate updates when accounts or aliases change. Creating an AD account alone does not provision a mailbox. Preserve SMTP2GO sender authorization; never repeat account signup as a relay repair.

## Monitoring and desktop

Govee keys remain server-side; history is real from collection start. Starlink public endpoints must remain read-only and control operations require live Domain Admin authorization and confirmation. Branding assets are deployed through the existing GPO/package path. VBR branding is confirmed; V28CM02 user-result is still unconfirmed.

VMware internal HTTPS trust: SkyGrid - VMware Root Certificate Trust GPO distributes verified current VMCA public root CBC827AE4910F3593BFEBA86A31E06CA877024C8. Appliance hostname/chain checked before deployment. Clients require computer policy refresh and browser restart. This policy contains no private key; client application is separately verified.


## Backup schedules and alerts — October 7
Nightly jobs now actually run on schedule: DC01/DC02 01:00, Exchange01:30, UTIL/APP/GAME02:00, TWITCH01/VCSA01 02:30 Eastern;14 restore points. Initial schedules had RunManually=true; Repair-SkyGridBackupSchedules.ps1 corrects this and verifies NextRun. The catch-up jobs started October7; do not duplicate running jobs.
Backup age within36h is normal for daily backups;36–48h overdue warning, over48h critical. Missing first restore points are labeled separately. Job failures and stale reporting remain alerts; same-vSAN/offcluster-copy limitation is separate. Collector reports nine VM identities with authenticated/source-restricted ingestion.
VBR recovery uses Veeam native encrypted configuration backup at03:00daily,14copies, SkyGrid vSAN Repository; first encrypted backup succeeded October7. Recovery key is DPAPI stored on provisioning computer in skygridlab-veeam-config-encryption.clixml; never commit or print it. This is configuration recovery, not a backup of VBR Windows OS or repository files. Follow Veeam guidance to reinstall VBR and restore configuration; no VM self-backup snapshot configured.
Oracle EDGE is ARM64, outside vCenter. Standard Veeam Linux agent requires x86_64; no unsupported agent installed. Its separate backup method is not configured by this change. ESXi physical host configuration backups are not Veeam VM backups. Older legacy VMs are outside the current SkyGrid scope pending user answer.
Player Heatmap2.0.0 panel500 compatibility repair adds getSettingsFormData matching current interface, with original source retained on GAME. Future plugin updates may overwrite it. Public panel login HTTP200 verified; game containers not restarted.

2026-10-07 Starlink telemetry presentation repair deployed to EDGE /srv/skygrid/telemetry: Alignment and obstruction dish models now use live absolute azimuth/elevation instead of fixed north yaw/fixed tilt. Target outline uses desired heading/elevation; unknown/searching orientation hides model. Obstruction scene automatic spin disabled to keep compass direction stable, map projection unchanged. Bell now displays current true dish warnings/current obstruction/refresh failure, last reading time and separate outage history; visible on mobile. Read-only API fetches no-store with12s timeout prevent indefinite poll freeze. TypeScript build and51 data/poller/screen tests passed. Public index/new three JS assets200 verified; consecutive dish uptimes2177/2183 confirm fresh API. Build index-DTxkB6b3. Backup of previous assets /home/ubuntu/skygrid-telemetry-before-orientation-oct7.tar.gz. No dish control/config changes. User visual confirmation pending.

