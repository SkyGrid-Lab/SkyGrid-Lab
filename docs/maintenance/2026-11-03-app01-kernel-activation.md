# APP01 kernel activation — 3 November 2026 maintenance window

## In progress

Resume the already-authorized installed kernel7.0.0-42.42 activation on APP01 (currently7.0.0-38). User explicitly waived the SSD blanket hold; prior APP01 off-host-backup exception remains documented. No new kernel package is available after a successful current official Ubuntu repository refresh. Preserve38 fallback; no image removal or forced VM power operation.

Preflight: clean dpkg audit, no failed units,177GB free root, all eight containers running and configured health checks healthy. GRUB_DEFAULT=0, no saved override, first boot image42; both42 kernel/initrd and38 fallback present. Certificate-validated ESXi guest operations independently authenticate and sudo succeeds. Nextcloud34.0.4 installed, maintenance=false, needsDbUpgrade=false. New cron trust passes verified DC01 LDAP TLS.

## Cron shutdown blocker corrected — 4 November 00:05 UTC

Old cron PID1 was busybox crond, inherited SIGWINCH, no init process and no trap. Changed only cron's explicit Compose settings to **init:true /stop_signal:SIGTERM**. Original Compose/runtime inspection retained in protected /var/backups/skygrid/app-kernel-resume-20261103.

Verified no PHP jobs, then terminated only the old idle scheduler once to replace it. Recreated cron with **same existing image** and no build/pull/dependency recreation; all other container IDs unchanged. New cron passed an unlimited graceful stop test on SIGTERM (exit143, no OOM) and restarted normally. Prepared read-only CA/LDAP mounts from the authorized certificate rollout were reviewed and activated on cron; strict LDAP verification retained. No environment/credential/data-volume change. A guard first rejected the pending LDAP config mount; review confirmed its certificate-rollout purpose. An initial process-list format needed its PID column corrected before any termination.

[Docker init and stop-signal behavior](https://docs.docker.com/reference/compose-file/services/).

## Remaining before restart

Capture current stopped application configuration/data and PostgreSQL logical backup under the protected APP01 recovery directory. Stop application writers before database/cache using unlimited graceful container stops, validate archive and exit states, verify no active Veeam/patch transaction, then request only APP01's graceful guest restart. On any pre-reboot failure restore original running container state and disable Nextcloud maintenance. Verify kernel42, original images/data/services, Gitea/Nextcloud/database/LDAP, Wazuh transit, public routes and refreshed findings after restart. Local copies share the ESXi failure domain; no independent restore claim.
