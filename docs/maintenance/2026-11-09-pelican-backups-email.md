# Pelican email and Minecraft backup automation — 9 November 2026

Configured only the ATM10 Java server (server3), preserving the Bedrock/Tarkov definitions and existing locked recovery points.

## Effective configuration

- Schedule1: **Daily Minecraft Backup**, daily **03:00 America/New_York**, DST-aware; next run10Nov08:00UTC (03:00EST).
- Runs only when the game server is online, preserving the prior online-only behavior. First sends `save-all flush`, then starts the native Pelican backup20seconds later. No automatic game stop/restart.
- Existing backup limit remains **six total**, currently two locked and four rotating. At the limit, Pelican removes the **oldest unlocked** non-failed backup before creating the next. Locked backups are never automatically pruned. If every slot is locked, creation fails rather than deleting a protected recovery point.
- Both manual and scheduled backup-completion notifications enabled for the owner, hunter.adams@skygridlab.com. Pelican's native notification handles reported success and failure.
- Panel SMTP enabled instead of the previous log-only driver. Sender: SkyGrid Pelican <noreply@skygridlab.com>. Exchange SMTP25 uses STARTTLS with TLS required and normal certificate/hostname verification.
- GAME01's local hosts file pins mail.skygridlab.com to the active EX01 address192.168.1.152, avoiding the retired EX02 address in internal DNS while matching the existing public SMTP certificate. No public/domain DNS, mail connector, relay permission or certificate binding was changed.
- Added the environment-backed require_tls option to config/mail.php; MAIL_REQUIRE_TLS=true. Credentials are not required for delivery to the existing local Exchange mailbox; external-recipient relay was not enabled or validated. No TLS verification bypass.
- Gracefully recycled queue workers. The scheduler already runs every minute through /etc/cron.d/skygrid-pelican as www-data; absence of a personal www-data crontab is expected.

## Real execution and retention verification

Triggered the actual configured schedule through ProcessScheduleService, rather than creating a separate test-only backup path.

Minecraft logged save completion at14:47:30UTC. Backup19 started14:47:51UTC, archive creation finished14:48:32UTC and the panel confirmed success14:48:53UTC. Archive: b3026dce-8097-4089-871b-a90171344176.tar.gz, **7,148,975,919 bytes**, native SHA1 **2fa976eb1b205f166f400b11c3bb9a960da1238c**.

Verified the physical file and readable gzip header. The oldest unlocked backup12 (2Nov) and its file were pruned, total remains six, and locked backups13/17 are intact. No full restore test was performed. Live backup plus a world flush is not equivalent to a stopped, application-consistent recovery test; the backup remains on GAME01/shared ESXi storage and does not establish independent hardware recovery.

Queue jobs drained, Wings/queue/cron active, panel HTTPS302 and Minecraft status handshake passed. The game remained running.

## Email delivery blocker and recovery

Exchange accepted the panel test mail over verified TLS, but its mounted database could not serve MAPI and deferred delivery with MapiExceptionMdbOffline/ec1142. This recurred from the [documented3Nov incident](../incidents/2026-11-03-mailbox-connectivity.md); EpmapSavedContextCap was already65536.

After confirming no active Health Manager dependents, gracefully stopped/started **MSExchangeHM only**. Information Store and Transport stayed running. MAPI changed to Success. Retried the mailbox queue; the actual **Backup Completed** notification has a **DELIVER** record at14:49:34UTC. This is end-to-end mailbox delivery evidence, not just SMTP acceptance. The earlier test message was separately retried only after confirming its identity and has its own DELIVER record at14:51:10UTC. Final delivery/Submission queues were Ready with zero messages; repeat MAPI passed.

The [Microsoft workaround](https://support.microsoft.com/en-us/servicing/exchange/server/update/2026/5133432) also requires a server restart to activate the previously staged RPC setting. That reboot remains pending controlled recovery/outage readiness. The targeted recovery does not prove recurrence is prevented; no periodic service-restart workaround was installed.

## Recovery and maintenance

Protected before-state on GAME01: /var/backups/skygrid/pelican-automation-20261109 (root-only). Contains original panel.env, mail.php, hosts, schedule/tasks and per-server notification settings, plus verification metadata. Do not publish the environment backup.

Rollback restores those files/settings and the prior weekly schedule through native models, removing only the newly added save task if reverting. Restore appropriate ownership/modes and clear configuration/recycle workers. Retention pruning of the old backup is intentional under the user's request and cannot be undone from these configuration snapshots.

Panel updates may overwrite the require_tls addition; verify it after upgrades. The small [configuration patch](../../config/patches/pelican-require-smtp-tls-20261109.patch) records the change. Keep locked-backup occupancy under review, since locked slots count toward six. Offline scheduled runs are skipped, and native initiation/scheduler failures are not guaranteed to emit a BackupCompleted email event; native daemon-reported backup failures do. Broader schedule-failure monitoring is separate work.

Pelican's [backup configuration](https://pelican.dev/docs/panel/optional-config/) and [scheduler troubleshooting](https://pelican.dev/docs/guides/troubleshooting/) describe the supported storage and scheduler setup. Installed source behavior was inspected for retention, scheduling and notification opt-in.
