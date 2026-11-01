# GAME01 / APP01 kernel rollout — 1 November 2026

## Authority and readiness

The user explicitly instructed proceeding without a current off-host backup after the shared-datastore risk was explained. This exception applies to GAME01 then APP01 kernel maintenance; it does not establish backup recoverability or waive hardware-error stop conditions.

Before changes, both hosts ran 7.0.0-38, package databases were clean, disk space was sufficient, no failed services were present, and independent VMware guest administrator access was verified. SEC01's patch runner was inactive; package locks and apt timers were coordinated. Veeam had no active job. SSD serial PHYM816201EH1P9DGN remained at 22 failed commands / 20 failed reads / zero failed writes. TWITCH01's 7.0.0-42 pilot was already verified.

## Installed changes and recovery

Both hosts installed Ubuntu kernel 7.0.0-42.42. Each reviewed transaction contained 18 kernel/tooling packages (10 upgrades, eight new), including bpftool; no packages were removed. The initial package guard rejected bpftool before changes, then its kernel-tool dependency was reviewed and explicitly allowed. Package databases and 38/42 boot images/initrds passed checks.

Local rollback evidence is under /var/backups/skygrid/kernel-rollout-20261101 on each host: configuration archive, prior GRUB configuration, package manifest, baseline container states/images and transaction logs. Known-working 7.0.0-38 remains installed. These local artifacts are not independent VM or application-data backups. No new off-host copy was made under the user's exception.

| Host | Installed | Running | Result |
| --- | --- | --- | --- |
| GAME01 | 7.0.0-42.42 | 7.0.0-42-generic | One graceful VMware guest reboot completed; services and game protocol verified |
| APP01 | 7.0.0-42.42 | 7.0.0-38-generic | Reboot blocked by increased SSD counters; applications restored on the existing kernel |

No ESXi reboot, forced VM power-off or simultaneous guest reboot occurred. No obsolete kernels were removed from either host.

## GAME01 validation and shutdown limitation

Wazuh agent, guest tools, Docker, Wings, nginx, queue and PHP services are active; no failed systemd units were reported. The previously running Minecraft container was recreated by Wings under the same stable name and image; the other two previously stopped game containers remain stopped.

Minecraft 1.21.1 / NeoForge 21.1.265 loaded the existing world, emitted a fresh Done startup message and answered its actual status protocol (767) on port 25565. level.dat exists; sampled startup logs showed no world-loading errors. These checks do not validate every chunk or prove that all unsaved player progress survived.

Shutdown was not cleanly confirmed: Docker's unlimited stop waited without completion; console stop restarted Java through its wrapper. Normal SIGTERM was sent to the wrapper chain and JVM, and the container exited 143 without OOM. No explicit SIGKILL was issued to the game, but pre-stop save completion was not established. Review the wrapper's stop/signal propagation separately before future maintenance.

## APP01 restoration

All eight baseline containers are running with the original images. PostgreSQL, Authelia and guacd health checks are healthy. PostgreSQL accepts connections and logged a clean shutdown. Nextcloud 34.0.4 reports installed, maintenance=false, needsDbUpgrade=false, and successfully read its enabled-app registry (52 apps). Gitea's internal /api/healthz returned 200/pass. Wazuh agent, guest tools, Docker, Wazuh transit, metrics and remote-auth services passed; no failed units were reported.

The idle Nextcloud cron container ignored its inherited Apache SIGWINCH and normal SIGTERM. After verifying no PHP jobs and only its busybox scheduler remained, the scheduler was stopped and that container alone was killed (exit 137). No active PHP job or VM was forcibly terminated. Other stateful containers stopped normally, database/cache last. Cron was restored with the original image. Correct its stop signal/PID1 handling in a separate reviewed change.

The first restoration check timed out waiting for health readiness; a subsequent check passed all health checks. Public Git returned 200; drive, Wazuh and mail returned expected 302 redirects. These route checks are not authenticated end-to-end remote-desktop or mail-delivery tests.

## Storage stop condition

Between GAME01's completed reboot and APP01's pre-reboot check, SSD serial PHYM816201EH1P9DGN increased to **23 failed commands / 20 failed read operations / one failed write operation**. FailedBlocksRead/Written remain zero. The APP01 reboot guard stopped before issuing Restart-VMGuest. Repeated subsequent reads retained 23/20/1.

APP01's root filesystem remains writable and sampled guest kernel logs show no storage/filesystem errors. This does not clear the host storage event or prove absence of data loss. The first failed-write operation is a new event; the 22/20 baseline must not be silently reset. Package work and kernel cleanup are stopped pending storage diagnosis, workload protection and replacement planning. The backup repository and guests share DATASTORE; no independent recoverability is established.

### Storage log classification

The active ESXi vmkernel log confirms **2026-11-01 19:19:33.350 UTC (14:19:33 EST)**: command **0x2a** failed against serial **PHYM816201EH1P9DGN**, path **vmhba0:C0:T1:L0**, with H:0x0 D:0x2 P:0x0 and sense **0x4/0x44/0x0**. Broadcom classifies this sense as **Hardware Error / Internal Target Failure** ([vendor explanation](https://knowledge.broadcom.com/external/article/401022/cannot-create-a-vmfs-datastore-on-local.html)). This is confirmed host storage evidence; it does not isolate the SSD, controller, connection or firmware as the root cause, nor establish permanent data corruption.

The same datastore's SSD ending 00CQ has an older **27 October 02:04:55 UTC** read-command failure (0x28), also sense 0x4/0x44. Current counters across the four extents:

| SSD serial | Failed commands | Failed reads | Failed writes |
| --- | ---: | ---: | ---: |
| PHYM816201EH1P9DGN | 23 | 20 | 1 |
| PHYM8162006C1P9DGN | 2 | 0 | 0 |
| PHYM816200CQ1P9DGN | 4 | 2 | 0 |
| PHYM816200E61P9DGN | 2 | 0 | 0 |

All four currently report zero failed blocks read/written. The older second-device error is not evidence of a new increase during this batch. A 31 October log entry also reported a DATASTORE file IO out-of-space event; current free space was previously verified around 5.65 TB, so the historical event's scope/cause needs separate investigation.

Diagnostics used authenticated, certificate-validated vSphere APIs; ESXi SSH was not enabled. DiagnosticManager reads require a null host argument when connected directly to ESXi and return at most 1,000 lines per page; initial boot-log pages were not treated as current storage evidence. Latest log endpoint was line 68,131.

**Required next action:** provide independent recovery capacity and arrange diagnosis/replacement of the shared storage path before discretionary package/reboot work. Do not remove or reformat an extent of the spanned DATASTORE in place; plan a verified workload migration/recovery procedure first.

## Refreshed Wazuh evidence

Protected snapshot on SEC01: /var/lib/skygrid-security/reports/vulnerability-kernel-rollout-20261101.json, captured **2026-11-01 19:42:24 UTC**.

Critical package findings: **1,381** (GAME01 546, APP01 546, TWITCH01 246, EX01 39, UTIL01 four). Compared with the original 1,313 baseline, 301 entries are absent and 369 new entries are present. The new-kernel package detections account for the added entries; older kernels remain installed. The earlier post-Node/TWITCH checkpoint was 1,135. No blanket kernel-CVE closure or APP01 running-kernel remediation is claimed.

## Next work

1. Diagnose the confirmed hardware/internal-target write failure, protect workloads and plan replacement/migration; exact hardware root cause and any permanent data loss are not established.
2. Resume APP01's pending reboot only after the new hardware condition is resolved or separately assessed; preserve 38 fallback.
3. Correct Minecraft wrapper shutdown and cron signal handling in separate changes.
4. Reassess exact obsolete kernels only after storage and boot health permit, then refresh Wazuh.
5. Exchange/Veeam, remaining runtimes and coverage gaps stay in their separately validated batches. No credential, DNS or mail-routing changes occurred here.
