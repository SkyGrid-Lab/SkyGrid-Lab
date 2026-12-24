# SaveDaWorld recovery and hardware RAID 5 migration — 24 December 2026

## Baseline complete; current CA recovery boot passed — December 24, 2026, 13:36 UTC

**The datastore is not ready for deletion or RAID initialization.** The 246-file baseline finished at 12:05:45 UTC: all 670,294,958,602 bytes have complete independent decryption/hash receipts on SaveDaWorld. This represents all eleven roles at their recorded December 19–20 points. Evidence: final coverage.json and queue.json on V28. It does not preserve all later changes.

Production CA01 was gracefully shut down and verified off at 13:11:46 UTC, without forced power. Its current native cold OVF export contains four files / 2,797,219,934 bytes and passed F: encryption, actual decryption and whole-file hashes. The final summary was corrected after an output-property error; no export or encryption was repeated. Evidence: CA01-shutdown-20261224.json, current-ca-cold-plan.json and CA01-current-cold-verified.json. Reconstructed those four files from F:, verified their hashes, imported the native package and booted the isolated clone to Ubuntu 24.04.5 login with all eight NICs disabled. CA01-current-isolated-boot-test.json and its serial log record this result. Authenticated login and certificate issuance were not tested. ACPI shutdown of the disposable clone was requested; verify its final power state.

At 13:35 UTC, production CA01 and the already-off ROOTCA01 were off; the other nine production guests were on with ToolsOK. Exchange still reported APIPA. No other production shutdown, datastore deletion, array creation, host reboot or firmware flash has occurred.

Preserved the existing, approved Veeam configuration-backup password from UTIL01's machine-protected record by rewrapping it to V28's recovery certificate. F: Veeam-recovery-secret-20261224.cms was actually decrypted on V28, and that enrolled password successfully opened the independent encrypted CA backup's December 19 native catalog through a private console. No password was placed in command arguments, logs or Git. The legacy full-extraction attempt did not finish because of console-input handling; it is not a passed full restore and does not establish corruption. The current CA cold point above is the tested current recovery set.

UTIL01's twenty December 19 image files / 54,407,513,518 bytes completed reconstruction from F: and source-hash verification at 10:16 UTC; both VHDX headers passed. Evidence: UTIL01-WSB-reconstruction-test.json. The isolated Server 2025 recovery environment now boots, has wbadmin available and sees the full 54,309,945,344-byte image through read-only optical media. Its two disks are task-created blank 128 GiB system and 64 GiB staging VDIs; all NICs are disabled. The existing staging batch is copying the twenty files into the NTFS staging disk with COPY /V and expected-length checks. **No bare-metal system recovery has started or passed.** Keep the test source files and F: drive attached while that copy runs; monitor C: free space. Console screenshots and stage-plan.json are under UTIL01-WSB-Test. The initial two-CPU EFI fault was a disposable-test configuration issue; the test now uses one CPU. COM1 is unavailable inside this WinPE, so inspect the console rather than treating the older EFI serial text as current Windows output.

The source Veeam job remains idle with its schedule paused. Additional inspection confirmed single-object job support and the current retention/synthetic settings. **No retention changes, new Veeam backup job or source-heavy live snapshot job were performed.** Do not add new backup infrastructure or source writes merely to increase testing coverage.

### Remaining recovery limits before destructive cutover

- Preserve a current cutoff for AD/DC01/DC02, Exchange, APP01, SEC01, TWITCH01, ChatGPT01 and UTIL01 C:/system state. GAME01's verified application points still need a final cutoff/current-state decision. Keep source guests running until their documented capture/shutdown turn; the owner has already authorized sequential graceful shutdown.
- The original detached Twitch disk's descriptor is protected, but its contents still need a separate recovery copy. A live-VM export includes only its attached replacement disk.
- About 876 GB of older native repository history remains outside the selected chains. Account for it and destination capacity explicitly; do not silently discard it or call the whole D: volume protected. Current UTIL primary differences/ACLs are protected, while the 170 reused files still need their stated baseline/final-cutoff reconciliation.
- TWITCH01 baseline, current ROOTCA01 and current CA01 have isolated OS boot evidence. DC02 has a full native extraction and converted disk but no verified Windows sign-in. UTIL bare-metal recovery and broader application/VM restore coverage remain unverified.

Finish the existing isolated checks and document a bounded, capacity-checked current-data capture plan before further production changes. Present these remaining limits together before any destructive cutover decision. Do not move SATA cables or initialize the array yet.


## Current VM configuration capture and system-image testing — December 24, 2026, 09:57 UTC

Preserved the current native configuration of all eleven VMs at 09:51 UTC: 56 native VMX/NVRAM/VMXF/VMSD files where present and attached disk descriptors, plus API hardware/configuration records. The detached original Twitch disk descriptor was included. SaveDaWorld's VM-current-configs-20261224.cms passed actual CMS decryption, ZIP checksum verification and all native-member hashes at 09:54 UTC. Evidence: VM-current-configs-20261224-verified.json. This contains configuration and descriptors, **not virtual disk data**, and is not a final write cutoff. The detached original Twitch disk's contents still need a separate recovery copy.

All twenty December 19 UTIL01 Windows system-image files / 54,407,513,518 bytes now have matching independent-copy receipts. Evidence: UTIL01-WSB-20-coverage.json. Reconstructing that complete set from F: into private V28 C: for a real isolated recovery test; this second read is still running, not a passed bare-metal recovery. Worker RDC 4680 owns UTIL01-WSB-Test/reconstruct.lock. A separate setup worker, RDC 14408, waits for that reconstruction's complete proof before creating a disconnected WinPE test with two own blank disks and read-only source media. The prepared VISO uses short source names and a mapping because Windows backup metadata includes long filenames. Large-file visibility and wbadmin availability remain unverified; no guest restore has started.

Supplement copier PID 14216 and supervisor 14228 remain active. At 09:53 UTC, 29 supplemental files / 58.09 GB had verified receipts, with a 15.84 GB primary file copying. The 246-file baseline is incomplete. All 48 selected core-chain files remain verified. No production VM shutdown has started; all ten online guests reported ToolsOK at 09:41 UTC and ROOTCA remained intentionally off. Exchange still reported APIPA.

DC02's disposable test remains saved and has not passed Windows sign-in. The second non-progressing stream-clone process was cancelled by exact command identity. Removed only its regenerable native-extraction flat file, after verifying the exact private RestoreTests path, size, retained compact VDI/saved test and independent F: chain receipts. Original backups and production disks were preserved; F: DC02-temporary-raw-cleanup.json records the action. C: recovered about 49 GB of allocated space from that 120 GiB logical sparse file. Do not repeat the blocked stream clone.

Started CA01's independent December 19 baseline reconstruction/native full-extraction/isolated boot workflow, RDC 13156, under RestoreTests/CA01-20261224. Check its logs and evidence before retrying. The current 09:22 PKI-data archive remains separately verified; this baseline test has not overlaid that newer data.

Read-only Veeam inspection confirmed the existing eight-VM job is idle and its schedule disabled. Retention is 14 cycles with a Saturday synthetic-full setting; UTIL01 D: has about 290.8 GB free. No job settings changed and no backup job started. A new run must not rotate unprotected historical parents. Read-only cold exports remain a candidate for current VM state; UTIL01's repository-heavy D: needs separate scope/capacity accounting.

The migration gate remains closed. Continue newer domain/system data preservation, remaining baseline copies and restore tests, the original detached Twitch payload, history/capacity accounting and a final cutoff before deletion or cable movement.


## Core chains verified and current issuing-CA data protected — December 24, 2026, 09:26 UTC

All 48 selected core Veeam files / 479,882,515,911 bytes now have matching complete receipts on SaveDaWorld. The aggregate check compared every receipt's name, size and source/gold hash; each receipt records the copier's completed decryption/hash verification. This aggregate check was not another full content reread. Evidence: core-48-coverage-20261224.json. This covers eight native VM chains through December 20, not all 246 baseline files or current domain state.

Supplement copying is active under child PID 14216 and supervisor 14228. At 09:25 UTC, 32,212,254,720 of 54,309,945,344 bytes of UTIL01's main system-image VHDX had transferred with verified encrypted chunks; four preceding supplement files were complete. Original core PID 11428 has finished. Preserve the worker lock and do not restart obsolete workers. The remaining supplemental primary data and system-image metadata are still pending.

Issuing CA01 now has a current consistent PKI-data archive from 09:22 UTC. Gracefully stopped only skygrid-step-ca while archiving the complete /etc/skygrid-pki tree, including BadgerDB and keys, plus nginx and its service unit; restarted the service in a finally block. The first immediate health probe raced listener startup; follow-up health passed with hostname and CA validation. At 09:24 UTC, SaveDaWorld's encrypted CMS payload was actually decrypted, matched the source SHA-256 and size (1,358,852 bytes), and passed a 43-member archive listing. Evidence: CA01-current-pki-verified.json and CA01-current-pki-source.json. This protects current PKI data, not a complete current CA guest OS or a final issuance cutoff. No private material was added to Git.

CA's configured FQDN currently resolves to 192.168.1.176, while the VM reports 192.168.1.177; the FQDN route refused connections. Local health was verified with a per-process curl hostname-to-loopback override and strict certificate checks. No DNS or certificate configuration was changed. Diagnose the address discrepancy before declaring the public CA route healthy.

DC02's isolated Windows test remained at the boot spinner with a detectable WinNT kernel; it has not reached sign-in. ACPI did not finish its shutdown. Saved the disposable, network-disconnected test successfully, retaining its disk/snapshot. This is not a production shutdown or proof that the backup is corrupt. A blocked stream-clone process was cancelled by exact command identity; a fresh clone of the saved test's immutable parent is being prepared for additional recovery work. Do not repeat conversion or delete the native archives.

Migration remains blocked on the remaining baseline copies/tests, newer system/domain state, detached original Twitch disk, repository-history scope and final write cutoff. Production VM shutdown has not started. Do not move cables, delete the datastore or initialize an array yet.


## Overnight recovery checkpoint — December 24, 2026

**Migration is not ready.** Preserve changes after December 20 as the owner requested. No production VM shutdown, datastore deletion, array initialization or firmware flash has been performed by this work. Complete the remaining independent copies, restore validation and final current-data capture before physical cutover.

### Transfer and source recovery

- UTIL01 crashed and restarted at 04:03:27 UTC. Windows recorded bugcheck 0x0000001a with first parameter 0x3f, plus unexpected-shutdown events. This was not an initiated maintenance reboot. Do not infer a particular faulty RAM module from this code alone.
- The source interruption stopped the original core copier. Resumed only its 24 unfinished files, preserving the completed encrypted chunks and hashes. V28 core worker is now PID 11428, using core-resume-0410.json and the original exclusive worker.lock. Supplement supervisor PID 14228 waits for that lock. Do not restart the obsolete workers 1780 or 10740.
- At 08:25 UTC, at least 48 of the original 246 files / 446.49 GB had complete verified receipts. The final GAME01 chain files were still copying. This is not completion of the 670.3 GB recovery plan. The current subset worker's verifiedFiles counter excludes the earlier completed files.
- Supplemental copying initially failed on a protected Windows image metadata file. The temporary source account could list the file but lacked file-content read access. Added read-only access for that same expiring account to 17 protected system-image files, retaining original ACLs on UTIL01 under Maintenance/SaveDaWorld-20261224/source-file-acl-before.json. No source file contents changed. A new read/open preflight passed all 198 supplemental files.
- The older coverage.json marked incomplete at 04:05 is historical. Use live progress, worker locks, completed-file receipts and the final supervisor coverage. Native Veeam's scheduled job remains paused to avoid overlap; restore it after recovery/repository validation. The scoped SMB account still expires December 25 at 14:58:29 UTC.

### Newer Minecraft data is independently protected

All three files below passed actual encrypted-payload decryption and whole-file source checksum comparison on SaveDaWorld:
- ATM10 native backup 79, completed 04:03:39 UTC: 7,294,538,222 bytes.
- BRC current archive, 04:22 UTC: 229,708,465 bytes. Confirmed save-off and save-all flush, paused only that container for approximately six seconds while archiving, then unpaused and confirmed automatic saving enabled. Both game containers retained their previous start times.
- Current panel/system configuration archive: 1,714,411 bytes, including a consistent Panel SQLite backup that passed integrity_check at creation.

The protected V28 work is Current-GAME01. Per-file workers use work-<filename> subfolders, with completed receipts at 08:04, 08:09 and 08:16 UTC. The original sequential download stopped when the later short-lived transfer tickets expired; the modded file was already complete on private V28 C:. Fresh per-file transfers completed and encrypted all three files on F:. Do not restart original download PID 17884.

Current-game archive/world metadata tests completed successfully at 08:37:31 UTC. Both full archives were read; the primary world level.dat gzip/NBT headers passed. The panel archive's SQLite header passed and its source integrity_check was already valid. Evidence is current-game-archive-tests.json on F:. PID 12944 has finished. These application points are not a final write cutoff, a full current GAME01 system image, or proof that a restored game server starts.

Pelican's queue worker was restarted once to release a SQLite write lock; an immediate-transaction check and quick_check passed. The attempted routine oldest-backup prune had removed BRC archive 67 before its database transaction failed. Confirmed the archive absent, retained rollback metadata through the verified pre-change Panel SQLite image, and completed removal of only its orphaned index row. BRC now has five indexed backups with the configured six-backup limit unchanged. No newer world archive was removed. The failed scheduled BRC backup path was replaced with the controlled archive above. SMTP/public Wings routing still needs repair.

### Current UTIL01 primary-file changes

Inventoried Backup, Installers, Shares, VeeamCatalog and VeeamConfigBackup: 171 files and 126 directories. At 08:23 UTC, 170 files matched the earlier staged size and modification time; one 542-byte file differed. Captured the differing content and current full primary-file/directory ACL metadata in UTIL01-current-primary-20261224.cms. V28 actually decrypted the F: capsule, verified its source ZIP checksum and the changed member checksum at 08:25:56 UTC.

UTIL01-current-primary-verified.json records the limitation: the 170 unchanged files are candidates for reuse based on metadata and still require the original independent payload receipts and a final cutoff recheck. This does not refresh the UTIL01 operating-system image or preserve its full Veeam repository history.

The live native repository contains 135 top-level VBK/VIB/VBM files totaling 1,355,566,849,124 bytes. The current 48-file chain plan covers approximately 480 GB of this; roughly 876 GB of additional historical backup data is outside that plan. Prioritize current VM state, then measure remaining capacity and preserve additional history where possible. Do not claim all historical repository data has been saved or silently discard it during initialization.

### Restore evidence and active tests

- TWITCH01: reconstructed the complete December 20 chain from encrypted F: payloads with all original hashes matching, then successfully extracted the full 24 GiB disk. A fresh isolated VirtualBox guest reached Ubuntu 26.04.1 LTS login on ttyS0 with all eight NICs disabled. ACPI shutdown and powered-off state were verified at 08:11 UTC. Evidence is TWITCH01-isolated-boot-test.json and the serial log on F:. A fresh root write test and miner-account/application login were not performed in this clone.
- ROOTCA01: native current cold OVF export completed while the production VM remained off. Its four files / 831,784,646 bytes passed F: encryption/decryption/hash verification. Reconstructed those files from F: and successfully imported the native OVF into an isolated V28 test VM. The guest reached multi-user/graphical targets. Source ROOTCA01 remains intentionally off. Graceful test power-off was verified and recorded in ROOTCA01-current-isolated-boot-test.json; the serial evidence is also on F:.
- DC02: reconstructed the complete December 20 chain from F:, matching all source hashes. Native full 120 GiB extraction completed successfully. Extracted files are under RestoreTests/DC02-20261224/SKYGRID-DC02(3), not (1). The isolated boot preparation/conversion is RDC session 15092. Full extraction finished, its separate working VDI was compacted successfully, and the isolated boot is now running. The initial test EFI/display configuration was corrected to VBoxSVGA/128 MB and one CPU; current boot state is not yet verified as a sign-in screen. RDC session 11876 completed that preparation. Its production controller is VMware PVSCSI; the VirtualBox test uses AHCI, so a cross-hypervisor boot-driver failure is not by itself evidence of corrupt backup data. Preserve the VMware restore configuration.
- Offline PowerCLI packaging and direct V28 strict-TLS ESXi administration now work. Use a process-only script execution policy when invoking the packaged helpers; the machine policy was not changed.
- UTIL01 bare-metal recovery and remaining VM recovery tests are still open. Its native Windows image has not yet been fully copied/reconstructed/tested.

For UTIL01 testing, the official Microsoft Server 2025 recovery ISO is already on F:. Oracle VirtualBox documents VISO as read-only virtual optical media mapped to host files, including large-file ISO level 3/UDF options. This may allow presenting reconstructed WindowsImageBackup files to an isolated EFI recovery VM without a new network share or physical USB passthrough. This route is a proposed test, not a verified restore. Verify large-file visibility and the recovery result. Do not detach SaveDaWorld from the host while copy workers are using it. [Oracle VISO documentation](https://docs.oracle.com/en/virtualization/virtualbox/7.2/user/AdvancedTopics.html)


A temporary V28 system-awake request now spans recovery/testing, with a 48-hour deadline from 08:54 UTC. No display-awake requirement or persistent power-plan change. Its protected control is keep-awake.json/keep-awake.lock; create keep-awake.stop after recovery and physical-preparation work no longer needs V28. PIDs can be reused: the awake helper is PID 15428, which formerly belonged to a completed BRC transfer. Verify commands and creation times before process control.

Preserve the detached original TWITCH01 disk as a separate recovery artifact before any datastore destruction, in addition to the live replacement disk and older native chain. Do not assume the live VM's export includes its detached original disk.
### Remaining cutover work

Preserve and validate current AD, Exchange, application/security/CA/Twitch/ChatGPT and UTIL01 system state; the December 19–20 baseline alone does not satisfy the owner's newer-data requirement. After baseline copies and tests pass, the authorized sequential graceful shutdown can provide a controlled cold-copy route before datastore deletion. Keep the backup source available until required source work is complete and use V28 management for ChatGPT01's shutdown. Do not force production guests or repair live VMFS.

Exchange's static 192.168.1.152 was confirmed Duplicate by Windows; its conflict event identified another MAC, E8-DA-20-C9-EE-57. GAME01's expected address also had an unexpected neighbor MAC. Identify/reserve the managed addresses before production recovery; do not make unapproved changes to other devices or public routes. Public login redirects are not backend-health evidence.

The existing four-drive datastore still has unresolved I/O faults. Preserve the separate Samsung boot SSD, original TWITCH01 disk and live disk in the former staging directory. Verify the four Intel members through the new MegaRAID path before trusting RAID 5. The migration gate remains closed.


## Initial preflight

IN PROGRESS. Do not initialize or delete the existing datastore. The owner requires preservation of changes made after December 20, not just restoration of the older recovery points. Complete and test independent recovery before the authorized sequential graceful shutdown and physical cable move.

The user installed the MegaRAID card and adapter cable and will move the SATA data connections on the morning of December 24, Eastern time. Blue-Boi is unavailable; use the available systems. SaveDaWorld on V28CM02 is the active independent destination.

## Targets and capacity

- ESXI01: 192.168.1.137, ESXi 7.0.3 build 24784741. It rebooted independently at 02:39:41 UTC; this session did not initiate a host reboot.
- V28CM02 Desktop Commander device: 0a175c2b-bec6-4006-9f3a-98544cba8386. Leave awake and connected. Presently using Wi-Fi.
- Destination: F:\\SkyGrid-Recovery-20261224 on SaveDaWorld, SanDisk Extreme 55DD, serial 2529K2A007DD, approximately 2 TB, exFAT. Existing content was preserved and the drive was not formatted.
- Controller recognized as vmhba2, Broadcom MegaRAID SAS Fury / LSI 9341-8i, PCI 1000:005f, driver lsi_mr3 7.718.02.00, firmware 24.3.0-0077. No drives attached to this controller yet.
- Existing DATASTORE: four separate Intel SSDSC2KG019T7R 1.92 TB extents on vmhba0/vmw_ahci. Serial suffixes EH1P9DGN, 6C1P9DGN, CQ1P9DGN, E61P9DGN.
- Preserve the separate Samsung 870 EVO 250 GB ESXi boot SSD, serial S6PDNZ0RA17836Z, on its existing motherboard connection.
- Eleven VMs, thirteen virtual disks, 3500 GiB aggregate provisioned capacity. Four-drive RAID 5 provides approximately 5.76 TB / 5364 GiB before overhead. Preserve thin provisioning.

## Storage incident remains open

In the current December 24 boot, EH reports 2 failed commands / 0 reads / 0 writes; CQ reports 6 / 3 / 1. Kernel logs contain current read/write failures, VMFS sync timeouts and VSCSI resets. SMART health and normalized wear fields do not negate actual I/O errors. The fault could involve drives, cables or the storage path. Test every member through the new controller before trusting the array; replace any member that remains faulty. A counter reset is not a repair.

TWITCH01's live production disk is in [DATASTORE] TWITCH01-Recovery-20261220, even though the former staging VM is absent. Preserve that directory and the original detached disk under TWITCH01. Do not repeat the December 20 restore onto this datastore.

## Recovery copying now

The existing recovery plan contains 246 files / 670,294,958,602 plaintext bytes, representing all eleven VM roles:
- Eight native Veeam chains, 48 files / 479,882,515,911 bytes, with latest points December 20: TWITCH01, DC01, DC02, EX01, APP01, SEC01, ChatGPT01 and GAME01.
- Supplemental December 19 sets, 198 files / 190,412,442,691 bytes: CA01 and ROOTCA01 native full backups, UTIL01 Windows system image, primary D: folders/ACL records and Veeam configuration.
- Full historical Veeam repository copies and temporary duplicate recovery staging are not recopied as unique application data.

Persistent payload uses standard age encryption in independently verifiable 1 GiB chunks because exFAT has no NTFS permissions. Existing source gold hashes verify known native chains and the system image. Other supplemental files use source/chunk/decrypted-destination integrity checks and before/after source metadata. Do not equate these with a full application restore.

At 03:53 UTC, 18 files / 66,622,100,651 bytes were fully verified; Exchange's full was copying. TWITCH01, DC01 and DC02 chains have copied and matched. Copy is not complete.

V28 control: C:\\ProgramData\\SkyGrid\\Recovery\\SaveDaWorld-20261224.
- Active original core worker PID 1780, RDC outer session 13228, exclusive worker.lock.
- Supplement supervisor PID 10740, RDC outer session 3256. It waits for the same lock, then runs supplement-plan.json. Do not launch duplicate workers.
- progress.json is current transfer evidence. queue.json and final coverage.json identify supplemental/aggregate state. coverage requires all 246 complete receipts and retains migrationReady=false.
- A stale setup error was renamed error-before-active-20261223T220548.json. Inspect timestamps and active progress before treating an old error as current.
- copy-recovery.ps1 was corrected on disk for resume and supplemental work; the already running core worker parsed the earlier version. Resume only after verifying the current process/lock state. Preserve completed encrypted chunks and recovery originals.
- Source is UTIL01's scoped, encrypted, read-only SkyGridRecovery22 SMB share. Its existing account expiration was extended to December 25 at 14:58:29 UTC for this authorized transfer. Password unchanged. End access when no longer needed.
- The native SkyGrid Nightly VM Backup schedule was disabled at 03:35:17 UTC while idle to avoid overlap and chain rotation. Prior state was enabled. Evidence is on UTIL01 under C:\\ProgramData\\SkyGrid\\Maintenance\\SaveDaWorld-20261224. Re-enable after repository/restore health checks; do not leave it disabled silently.

## Recovery tools and tests

- Today's native ESXi configuration bundle was encrypted, copied, decrypted on V28 and matched by SHA-256. F: contains ESXI01-config-20261224.cms and verification records. Host build 24784741.
- V28's existing personal recovery certificate has its private key and passed decrypt tests. The encrypted identity and recovery material depend on that certificate/profile; ordinary machine-bound DPAPI records are not portable recovery exports.
- Direct strict-TLS ESXi administration from V28 was enrolled in certificate-encrypted local/F: storage and tested. Connect-ESXiRecovery.ps1 permits management while server VMs are offline. No plaintext secret, credential export or private key belongs in Git.
- Offline PowerCLI dependencies are being packaged; installed PowerCLI 13.3 management already passed. VMware.Vim has version 8.3 and must not be filtered to 13.3.
- Vendor-checksummed age 1.4.0 and signed Veeam native standalone extractor tools are on F:. Extractor GUI is 12.3.2.4934; CLI is 12.3.2.3617. Do not mislabel both as the same build.
- Official Microsoft Windows Server 2025 recovery media downloaded successfully: 8,152,356,864 bytes, ISO signature CD001, local SHA-256 7b052573ba7894c9924e3e87ba732ccd354d18cb75a883efa9b900ea125bfd51. Source provenance is Microsoft Evaluation Center; no independent vendor-published hash was obtained.
- Dell OEM 9341 firmware candidate 24.12.0-0020 A02 was downloaded and matched Dell's published SHA-256. Staged only; not flashed. Confirm OEM card and driver compatibility before considering firmware changes. Do not cross-flash or combine unrelated updates with the migration.
- TWITCH01's complete December 20 chain was reconstructed from the F: encrypted payload and matched original whole-file hashes. The native extractor enumerated the December 20 VM point. A full extraction test was started to a separate C: working folder at approximately 04:00 UTC (RDC PID 13264). Its completion and a fresh isolated boot remain to be checked.
- Earlier Blue-Boi isolated boots for TWITCH01 and DC02 remain historical evidence. They do not prove all eleven new destination sets restore, all applications work, or UTIL01 bare-metal recovery succeeds.

## Required current-data preservation

The owner explicitly chose: preserve newer data before deleting the datastore. Do not mark migration ready using only December 19–20 files.

Identify a safe current recovery route for all changed VM data, particularly both Minecraft worlds/panel databases, mail database/logs, AD, CA keys/state, application databases/files, security state and administrative configuration. Prefer targeted application-consistent copies while guests remain accessible. If current guest access is impaired, finish/test the older independent recovery sets first, then use the authorized graceful guest shutdown to capture and validate current cold VM/application data before any deletion. Avoid a heavy new live backup with snapshot writes on the failing datastore.

Inventory occupied data and destination headroom before choosing cold exports. UTIL01 has a 2048 GiB D: disk containing already copied repository history and staging; do not blindly duplicate the entire provisioned disk or omit unique current primary data. Capture current C:/system and unique D: application/configuration/primary data, permissions and a current Veeam configuration as appropriate. Report any unreadable files or unavailable newer state explicitly. User has not accepted loss of changes after December 20.

## Shutdown and physical migration

After independent recovery is complete and tested, shut down production guests gracefully one at a time, confirming each is off before the next. Keep UTIL01 available until source copies and tests no longer need it; keep directory/DNS until dependent guests stop. ROOTCA01 is intentionally off. Use verified V28 direct ESXi management for ChatGPT01's final shutdown, since this Codex session runs inside that VM. Do not force-power an unresponsive guest; diagnose and seek a concrete decision if graceful shutdown cannot finish.

Do not move SATA connectors with the host powered. After all VMs are confirmed off and required cold copies are validated, shut down ESXi gracefully for the physical move. Label and move only the four Intel data SSD data connections to the MegaRAID breakout. Preserve boot disk connections and existing host boot settings.

Before array initialization, verify the exact four serials, controller recognition/health, complete independent backups, current-data preservation and restore-test results. Creating RAID 5 destroys the old four-extent VMFS layout. No array initialization, datastore deletion or disk erasure has occurred.

Create one hardware RAID 5 virtual disk on the four verified healthy data SSDs, with safe controller defaults; do not force unprotected write-back. Verify the logical disk in ESXi through lsi_mr3, create VMFS6, and restore thin disks. Bring DC01/DNS back first, then DC02 and replication, issuing CA, UTIL01, Exchange and applications in dependency order. UTIL01 requires its Windows system image plus primary data, rather than the eight-VM Veeam workflow. Keep isolated test clones disconnected from production.

After recovery, verify AD/DNS/SYSVOL, Exchange mounted database/MAPI/queues, CA, web/Pelican, both Minecraft worlds and endpoints, miners, Wazuh, RAID member health and a fresh independent backup. Restore the native backup schedule after paths and health are verified. Continue the still-open patch and vulnerability work on stable storage. This migration does not certify a vulnerability-free network.
