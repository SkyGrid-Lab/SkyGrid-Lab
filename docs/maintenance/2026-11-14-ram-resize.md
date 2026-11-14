# RAM resize execution — 14 November 2026

Executed at the owner's explicit request following the [read-only audit](2026-11-14-ram-audit.md). Work20:42–21:05UTC (15:42–16:05America/New_York). **All four reviewed allocations are applied and services verified.**

## Applied allocations and measured result

| VM | Before | After | Guest-visible RAM after boot |
| --- | ---: | ---: | ---: |
| APP01 |32GiB|**8GiB**|7936MiB|
| DC02 |16GiB|**12GiB**|12287MiB|
| DC01 |16GiB|**12GiB**|12287MiB|
| GAME01 |32GiB|**24GiB**|24004MiB|

Running assigned memory **172→132GiB**, a40GiB reduction. ESXi consumed memory in the post-startup sample fell from125199MiB (**122.26GiB**) to97723MiB (**95.43GiB**), approximately **26.83GiB physical RAM reclaimed**. Host physical RAM130751MiB/127.69GiB; measured headroom now33028MiB/**32.25GiB**. Guest caches and workload can grow; this is an observed sample, not a guaranteed permanent usage ceiling. Total configured memory remains slightly over physical memory before host overhead.

All vCPU counts,untargeted VM allocations and untargeted VM boot times were compared with the before inventory and remained unchanged. ESXi host was not rebooted; ROOTCA01 remains off. No force-power-off was used. Each target was gracefully shut down, changed only while powered off, then powered on. DC02 was fully checked before DC01 shutdown; both DCs were never down together.

## Recovery protection and APP01

Before changes, all targets had no snapshots/consolidation outstanding. APP01 retained root-only recovery material under **/var/backups/skygrid/ram-resize-20261114**: a10,084,122byte PostgreSQL pg_dumpall plus available compose/environment,Nextcloud and Gitea configuration copies and the original eight-container inventory. Sensitive backup contents were not printed or committed. Existing nightly Veeam backup-success events were observed; independent restoration was not tested.

Application containers stopped gracefully before the APP01 shutdown, with the database stopped after its consumers. Existing containers/images were started afterward, database/Redis first, without pulling or recreating application images. APP01 booted **7.0.0-43-generic**, activating its already-installed kernel update.

Verified PostgreSQL accepting connections; Nextcloud installed,maintenance=false,needsDbUpgrade=false; public **drive.skygridlab.com/status.php200**,Gitea200,Authelia200,security dashboard200. Remote web application configured context is **/remote/** and responds200 locally; guacd container is running and healthy with a successful21:04:53UTC health check. WireGuard,existing Java/Bedrock routing and separate BRC forwarding persist; dedicated BRC iptables rule exists. No failed systemd units.

Early probes to the old files.skygridlab.com alias timed out and guessed remote aliases were nonexistent; canonical drive.skygridlab.com and the inspected /remote/ application context were then used. These probes did not cause DNS/config changes. Unauthenticated skygridlab.com returned403; interactive portal/login access was not tested. Do not report every hostname as independently validated200.

## DC sequence and verification

DC02 resized16→12GiB and recovered first. Checked NTDS,DNS,Netlogon,DFSR and DNS answers/replication before resizing DC01.

DC01 initially held DNS in startup pending AD initialization. It subsequently completed zone loading and initial synchronization; no startup protections were bypassed. Confirmed DNS and AD services running, both RootDSE **isSynchronized=TRUE,isGlobalCatalogReady=TRUE**, BRC A record192.168.1.157 and zone SOA answers. repadmin /syncall /Ade completed all five naming contexts without errors; final /replsummary showed zero failures in both directions. No AD/DNS objects or records were edited.

## Persistent GAME01 / Minecraft budget

Before GAME01 shutdown, native schedules performed save-all flush plus successful fresh backups:
- ATM10 backup**29** completed20:50:27UTC,**7,277,714,907bytes**.
- BRC backup**30** completed20:49:25UTC,**233,225,790bytes**.

Both game processes then received normal stop requests and exited0 without OOM. Current worlds were preserved; no restore/reset or mod changes.

GAME01 root-only recovery directory **/var/backups/skygrid/ram-resize-20261114** retains an integrity_check=ok SQLite panel copy, original run.sh/user_jvm_args.txt and budgets.before.json/budgets.after.json. Do not restore the whole panel database over later user changes to revert a few settings.

ATM10 server3 now has:
- Persistent Pelican memory**16384**,swap0; CPU remains0/unlimited.
- **JAVA_TOOL_OPTIONS=-Xmx12G**, stored as a server variable associated with NeoForge egg5 (new variable45). Empty default for other servers; admin-managed/read-only to clients.
- Startup still **bash run.sh nogui**. The Modpack Manager's generated92.5% argument file was left unchanged. Explicit-Xmx wins, so ordinary restarts and regenerated argument files retain the12GiB cap. Recheck this variable when replacing/reimporting the egg or changing loader.
- Live JVM verified **MaxHeapSize=12884901888bytes (12GiB)**; G1 remains enabled. Actual Docker memory/swap ceiling**17,203,200,000bytes**, including Wings' applied sizing overhead. Panel memory values and actual cgroup bytes are intentionally recorded separately.
- Database/allocation/backup limits remain6/6/6; existing backup schedules,retention,notifications and worlds retained.

Panel node1 capacity corrected from64000 to**22528** with memory_overallocate0, leaving OS headroom instead of advertising64GB on the24GiB VM. ATM10 nominal16GiB plus BRC nominal4GiB fit that budget. BRC server6 remains4096memory,200%CPU, unchanged Java25 startup and6-backup limit; its cgroup ceiling remains4,505,311,642bytes.

GAME01 booted **7.0.0-43-generic**. Wings,nginx,PHP8.4,queue,Docker and Wazuh agent are active. Both games started through Pelican after boot. ATM10 ready20:57:28UTC; post-warmup query20:58:50UTC returned **20TPS/2.351ms overall**,0.792ms overworld. This was an idle sample with no connected players, not a farm/player-load benchmark. Both LAN and public129.213.59.247 status handshakes pass:25565→1.21.1/protocol767,25566→26.3/protocol777. No OOM,container restart or memory-pressure averages observed.

The GRUB successful-boot oneshot initially failed with an invalid environment-block error. On inspection /boot/grub/grubenv was already valid and contained no boot variables,GRUB_DEFAULT=0. Copied it to grubenv.before, validated with grub-editenv list, then reran grub2-common successfully. No environment recreation,GRUB install,grub.cfg/boot-order/disk changes were performed. Failed-unit list is now empty.

## Dependent mail recovery

Final MAPI validation caught the recurring Store/RPC signature: database mounted,services running,but System Attendant mailbox access failed with MapiExceptionMdbOffline/ec1142;8messages deferred. This matches the previously documented failure pattern; its onset relative to the resize was not established.

After checking no running dependent service, restarted **MSExchangeHM only**, with automatic start in a finally block. EX01 allocation remained32GiB, its VM/Store/Transport were not restarted. **MAPI Success**,both queuesReady/0messages,and8recent DELIVER events verified. No new test email was created. Service-before record retained on EX01 under **C:\ProgramData\SkyGrid\Maintenance\RamResize-20261114**. This is recovery of the recurring condition, not proof its underlying staged RPC mitigation/reboot requirement is permanently resolved.

## Storage, evidence and rollback

Affected SSD1EH remained64failed commands/31reads/31writes before and after this execution. All collected device counters were unchanged during the resize. Another SSD00CQ was already5failed commands/2reads/1write at preflight, higher than the earlier audit's4/2/0; existing storage-fault follow-up remains open. No disk/path/firmware changes or recursive cleanup.

Local evidence: resize-evidence-20261114/ per-VM before/after JSON; resize-*.log/service checks; ram-host-audit-before-resize.json and ram-host-audit-after-resize.json; resize-storage-before.txt/after.txt. Protected guest backups stay on their hosts. No passwords,tokens,private keys,environment-file contents or database dumps committed.

If workload validation later requires rollback, gracefully shut down only the relevant VM and restore its recorded original RAM. Keep a healthy peer DC online. For GAME01, restore capacity before raising a heap/container ceiling; use the recorded prior budget values and remove only the explicit server heap override if required. Do not restore entire panel/AD databases or overwrite either game world. Do not blindly restore the old64GB node advertisement onto a smaller VM. Verify actual cgroup/JVM settings,AD/DNS,public routes,GC/TPS and host pressure under active players,backups and updates before further downsizing.
