# APP01 kernel activation — 3 November 2026 maintenance window

## Active recovery incident — 4 November 00:15 UTC

APP01 booted kernel **7.0.0-42**, but postboot application restoration failed on Nextcloud's Docker rootfs /var with EIO. Guest kernel reports two **critical target READ errors on sda**, followed by ext4 directory-read failure, journal abort and filesystem read-only protection. Docker/containerd writes now return EROFS. Do not force a writable remount, run fsck on the mounted root, delete container data or blindly repeat boots.

ESXi's affected SSD ...1EH now reports **25 failed commands /22 failed reads /one failed write**, versus23/20/1 before this continuation. This independently confirms two additional host read failures; exact hardware component cause and permanent data-loss scope remain unestablished. This is an active APP01 failure, not a reinstatement of the historical blanket SSD patch hold.

Public Git now502; Nextcloud and cron stopped. Other containers partially restarted but are **not accepted healthy** on the read-only filesystem. Wazuh public route still302 and mail OWA302. PostgreSQL security batch on UTIL01 remains verified.

Before reboot, all eight APP01 containers stopped cleanly (six exit0, cron/Guacamole web143). Verified archive **770,159,432 bytes**, SHA256 **1c4bb070ba896465125a24e66a7543f28b83d01851f5f53503b5230a61df4c77**, containing /etc and /opt/skygrid, /opt/skygrid-access, /opt/skygrid-remote. PostgreSQL logical dump **7,921,779 bytes**, SHA256 **8ec747b6f058aaef756460a441bff1827545dc0a2d1f729f1ad2174c940ae6f8**.

Both files and private runtime/boot metadata copied and hash-verified off APP01 onto SEC01 at /var/lib/skygrid-security/reports/APP01-recovery-20261104 (root-only); ChatGPT01 protected copy in progress. These VMs share ESXi storage, so this is protection against APP01 filesystem repair, not independent hardware recovery. Physical V28CM02 remains offline; requested it online for an independent recovery copy. No mounted filesystem repair, forced remount, forced VM power operation, data/image removal or rebuild performed.

## Initial activation preparation (historical)

Resume the already-authorized installed kernel7.0.0-42.42 activation on APP01 (currently7.0.0-38). User explicitly waived the SSD blanket hold; prior APP01 off-host-backup exception remains documented. No new kernel package is available after a successful current official Ubuntu repository refresh. Preserve38 fallback; no image removal or forced VM power operation.

Preflight: clean dpkg audit, no failed units,177GB free root, all eight containers running and configured health checks healthy. GRUB_DEFAULT=0, no saved override, first boot image42; both42 kernel/initrd and38 fallback present. Certificate-validated ESXi guest operations independently authenticate and sudo succeeds. Nextcloud34.0.4 installed, maintenance=false, needsDbUpgrade=false. New cron trust passes verified DC01 LDAP TLS.

## Cron shutdown blocker corrected — 4 November 00:05 UTC

Old cron PID1 was busybox crond, inherited SIGWINCH, no init process and no trap. Changed only cron's explicit Compose settings to **init:true /stop_signal:SIGTERM**. Original Compose/runtime inspection retained in protected /var/backups/skygrid/app-kernel-resume-20261103.

Verified no PHP jobs, then terminated only the old idle scheduler once to replace it. Recreated cron with **same existing image** and no build/pull/dependency recreation; all other container IDs unchanged. New cron passed an unlimited graceful stop test on SIGTERM (exit143, no OOM) and restarted normally. Prepared read-only CA/LDAP mounts from the authorized certificate rollout were reviewed and activated on cron; strict LDAP verification retained. No environment/credential/data-volume change. A guard first rejected the pending LDAP config mount; review confirmed its certificate-rollout purpose. An initial process-list format needed its PID column corrected before any termination.

[Docker init and stop-signal behavior](https://docs.docker.com/reference/compose-file/services/).

## Remaining before restart

Capture current stopped application configuration/data and PostgreSQL logical backup under the protected APP01 recovery directory. Stop application writers before database/cache using unlimited graceful container stops, validate archive and exit states, verify no active Veeam/patch transaction, then request only APP01's graceful guest restart. On any pre-reboot failure restore original running container state and disable Nextcloud maintenance. Verify kernel42, original images/data/services, Gitea/Nextcloud/database/LDAP, Wazuh transit, public routes and refreshed findings after restart. Local copies share the ESXi failure domain; no independent restore claim.
