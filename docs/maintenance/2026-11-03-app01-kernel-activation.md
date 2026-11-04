# APP01 kernel activation — 3 November 2026 maintenance window

## Continuation — 4 November 2026

APP01 is back in service on42 after boot-time fsck corrected errors; application/database/LDAP/transit/public-route checks pass. Independent encrypted preboot recovery on V28CM02 passed all hashes/decryption/archive-path checks at02:12:54UTC. **SSD fault remains**, with another read failure and counters26/23/1. Preserve original disk and plan healthy-storage recovery; this is service restoration, not a durable storage fix. [Current recovery result and remaining work](2026-11-04-app01-game01-recovery.md). Earlier outage/shutdown evidence below is historical.

## Current result — APP01 powered off for recovery, 4 November 00:24 UTC

**APP01 is not in service.** Kernel42 booted, but actual disk failures aborted its root filesystem journal. Public Git, drive, games and security endpoints return502; APP01 authentication/remote services are unavailable. Mail remains302 and Exchange MAPI/queues pass. SEC01 manager/indexer/dashboard are active; its public route depends on APP01 transit.

The verified application archive, SQL and private baseline metadata are now also protected/hash-verified on **ChatGPT01 C:\ProgramData\SkyGrid\Maintenance\APP01Recovery-20261104**, in addition to SEC01's protected recovery directory below. These remain the same hardware failure domain. Kernel-error evidence is retained on SEC01. V28CM02 remains offline; independent destination requested from user.

Normal VMware guest shutdown first failed because its Tools power-off script failed (GenericVmConfigFault); no retry that would ignore that failure or forced power operation was issued. A direct, authenticated **systemctl poweroff --no-block** returned0. ESXi subsequently confirms **PoweredOff**, connected, no pending VM question, at00:23:45 UTC; power-off event at **00:22:34 UTC**. No reset, forced power-off, mounted fsck, writable remount, image/data deletion or VM rebuild.

This batch is **not accepted as a completed kernel remediation**, despite kernel42 having booted. Do not start APP01 repeatedly on the failing filesystem. Preserve its original VMDK and the verified preboot archive. Next: copy recovery artifacts onto independent healthy storage, preserve/clone the original disk, then perform offline read-only filesystem assessment and choose a repair/restore path on healthy storage. Do not remove an extent of the live spanned datastore in place. No additional package batch was started after the active filesystem failure.

## Failure evidence — 4 November 00:15 UTC

APP01 booted kernel **7.0.0-42**, but postboot application restoration failed on Nextcloud's Docker rootfs /var with EIO. Guest kernel reports two **critical target READ errors on sda**, followed by ext4 directory-read failure, journal abort and filesystem read-only protection. Docker/containerd writes now return EROFS. Do not force a writable remount, run fsck on the mounted root, delete container data or blindly repeat boots.

ESXi's affected SSD ...1EH now reports **25 failed commands /22 failed reads /one failed write**, versus23/20/1 before this continuation. This independently confirms two additional host read failures; exact hardware component cause and permanent data-loss scope remain unestablished. This is an active APP01 failure, not a reinstatement of the historical blanket SSD patch hold.

Public Git now502; Nextcloud and cron stopped. Other containers partially restarted but are **not accepted healthy** on the read-only filesystem. Wazuh public route still302 and mail OWA302. PostgreSQL security batch on UTIL01 remains verified.

Before reboot, all eight APP01 containers stopped cleanly (six exit0, cron/Guacamole web143). Verified archive **770,159,432 bytes**, SHA256 **1c4bb070ba896465125a24e66a7543f28b83d01851f5f53503b5230a61df4c77**, containing /etc and /opt/skygrid, /opt/skygrid-access, /opt/skygrid-remote. PostgreSQL logical dump **7,921,779 bytes**, SHA256 **8ec747b6f058aaef756460a441bff1827545dc0a2d1f729f1ad2174c940ae6f8**.

Both files and private runtime/boot metadata copied and hash-verified off APP01 onto SEC01 at /var/lib/skygrid-security/reports/APP01-recovery-20261104 (root-only); ChatGPT01 protected copy subsequently completed and hash-verified, as recorded above. These VMs share ESXi storage, so this is protection against APP01 filesystem repair, not independent hardware recovery. Physical V28CM02 remains offline; requested it online for an independent recovery copy. No mounted filesystem repair, forced remount, forced VM power operation, data/image removal or rebuild performed.

## Initial activation preparation (historical)

Resume the already-authorized installed kernel7.0.0-42.42 activation on APP01 (currently7.0.0-38). User explicitly waived the SSD blanket hold; prior APP01 off-host-backup exception remains documented. No new kernel package is available after a successful current official Ubuntu repository refresh. Preserve38 fallback; no image removal or forced VM power operation.

Preflight: clean dpkg audit, no failed units,177GB free root, all eight containers running and configured health checks healthy. GRUB_DEFAULT=0, no saved override, first boot image42; both42 kernel/initrd and38 fallback present. Certificate-validated ESXi guest operations independently authenticate and sudo succeeds. Nextcloud34.0.4 installed, maintenance=false, needsDbUpgrade=false. New cron trust passes verified DC01 LDAP TLS.

## Cron shutdown blocker corrected — 4 November 00:05 UTC

Old cron PID1 was busybox crond, inherited SIGWINCH, no init process and no trap. Changed only cron's explicit Compose settings to **init:true /stop_signal:SIGTERM**. Original Compose/runtime inspection retained in protected /var/backups/skygrid/app-kernel-resume-20261103.

Verified no PHP jobs, then terminated only the old idle scheduler once to replace it. Recreated cron with **same existing image** and no build/pull/dependency recreation; all other container IDs unchanged. New cron passed an unlimited graceful stop test on SIGTERM (exit143, no OOM) and restarted normally. Prepared read-only CA/LDAP mounts from the authorized certificate rollout were reviewed and activated on cron; strict LDAP verification retained. No environment/credential/data-volume change. A guard first rejected the pending LDAP config mount; review confirmed its certificate-rollout purpose. An initial process-list format needed its PID column corrected before any termination.

[Docker init and stop-signal behavior](https://docs.docker.com/reference/compose-file/services/).

## Original pre-restart checklist (historical; execution and failure above)

Capture current stopped application configuration/data and PostgreSQL logical backup under the protected APP01 recovery directory. Stop application writers before database/cache using unlimited graceful container stops, validate archive and exit states, verify no active Veeam/patch transaction, then request only APP01's graceful guest restart. On any pre-reboot failure restore original running container state and disable Nextcloud maintenance. Verify kernel42, original images/data/services, Gitea/Nextcloud/database/LDAP, Wazuh transit, public routes and refreshed findings after restart. Local copies share the ESXi failure domain; no independent restore claim.
