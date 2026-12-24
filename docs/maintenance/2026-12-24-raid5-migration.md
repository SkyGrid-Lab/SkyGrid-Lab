## V28 live ETA display — December 24, 2026, 15:43 UTC

At the owner's request, opened **SkyGrid Recovery - Live ETA** on V28CM02's interactive desktop (session 2, UI PID 6056; RDC session 5812). Desktop shortcut: **SkyGrid Recovery ETA**. The standalone display reads existing progress/verification JSON and isolated VirtualBox I/O counters; it does not start or stop backup jobs. Closing it leaves recovery work running.

Shows the active native VM's current-stage ETA, approximate Windows image readback ETA, and separate countdowns to the **December 24 10 PM–December 25 midnight Eastern planning window**. Unknown export sizes use an explicitly labelled size-cap upper estimate; package/checksum phases show no invented exact ETA. The overall window is an estimate, not a completed-readiness signal. Counts current independently verified recovery sets separately from the already-complete eleven-role baseline. The optional Keep on top checkbox is available.

Verified actual window rendering/visibility and two changing telemetry snapshots. At 15:42 UTC the current APP set was 43.4 GB, with encryption/decryption/hash work still active (5.3 GB processed); it was not yet independently complete. The Windows image readback had reached 40.5 of 54.3 GB; catalog staging and bare-metal recovery remained unverified. No extra production shutdown occurred.

UI source/config/live telemetry: private V28 control Show-SkyGridRecoveryETA.ps1, eta-display-config.json and eta-display-live.json. It refreshes progress every 10 seconds and native read counters every 30 seconds, follows newer Current-*-Cold-Native work folders, and opens no public listener or startup service. Future native catalog/staging/restore outcomes can be reflected via eta-recovery-state.json; only set those fields from observed evidence. The main backup and RAID readiness restrictions remain unchanged.

## Current TWITCH backup verified; APP cold capture started — December 24, 2026, 14:50 UTC

TWITCH01's current cold native set completed at **14:23:47 UTC**: four files / **11,564,831,759 bytes** passed encryption, actual independent decryption and whole-file hash checks on SaveDaWorld. Source cutoff was its verified graceful power-off at 13:47:00 UTC; production remains off and its configuration was unchanged. Native installation media were omitted. Evidence: TWITCH01-current-cold-verified.json and current-twitch-cold-plan.json. Added that plan to Restore-SaveDaWorld.ps1, preserving the preceding helper. Current-set OS boot remains untested; its older December 20 set has independent full extraction, isolated Ubuntu login and graceful test-off evidence. The original detached Twitch disk payload is still not included.

APP01 was gracefully shut down and **verified off at 14:46:36 UTC**, after confirming the earlier three guests off and TWITCH's current copy complete. Worker **RDC 15828**, native-app-current-backup.ps1, is exporting its single attached disk to protected V28 staging; received 1,287,461,146 bytes at 14:47:27 UTC. Work: Current-APP01-Cold-Native, including preflight.json/shutdown.json/status.json/error.json/complete.json. This is not a completed independent APP backup. Its byte cap is 69,764,167,991, derived from the live committed footprint plus 1 GiB; the disk's logical capacity is 200 GiB. Preflight reserved remaining existing Windows staging, 3 GiB processing margin, 10 GiB C: reserve and additional F: space. A cap, reserve or transport failure aborts only the read-only export and preserves source/partial data. No live snapshots or Veeam job changes were introduced.

Freed **57,945,893,664 bytes** of exact own regenerated/cancelled test material at 14:41 UTC: five already-reconstructable DC02 chain files, the new TWITCH test's extracted flat file, and cancelled export payloads. Independent F: receipts, retained compact VDIs/saved VM/boot evidence, exact paths/sizes, media registry and inactive-process guards passed. Retained all production originals, legacy C: recovery material, source repository, F: payloads and Blue-Boi sets. Evidence: temporary-staging-cleanup-20261224-1442.json. C: free space rose from 32.0 GB to 89.95 GB before APP capture; F: had 1.296 TB free.

The existing isolated UTIL01 COPY /V batch is still working on the main system-image member. Native virtual-disk counters at 14:45–14:47 show staging-disk rereads increasing from 13.15 to 13.90 GB and optical reads increasing correspondingly; the already-written 54.42 GB is being reread. Do not infer a stall from unchanged open-file size, a still main-member console line or lack of new writes. Do not restart/reformat the batch or type into its console. The twenty-file staging marker, readable catalog and actual bare-metal restore are **not yet passed**. No system recovery command has been issued.

| VM | Newest protected recovery data on SaveDaWorld | Verification / current work |
| --- | --- | --- |
| ROOTCA01 | Current cold VM | Independent roundtrip, isolated OS boot and graceful test-off passed; production off |
| CA01 | Current cold VM, 13:11 UTC cutoff | Independent roundtrip, isolated Ubuntu login and graceful test-off passed; production off |
| TWITCH01 | Current cold VM, 13:47 UTC cutoff | Independent decryption/hashes passed; current-set OS boot pending; production off |
| APP01 | December 20 baseline | Current 14:46 UTC cold export in progress; production off |
| GAME01 | December 20 VM plus 04:03 ATM, 04:22 BRC and panel/config archives | Current application archives verified; final cutoff/full current OS still open |
| UTIL01 | December 19 system image/primary baseline plus current primary delta/ACLs | Twenty image files reconstructed/hash-verified; isolated staging in progress; current C:/system still open |
| DC02 | December 20 baseline | Full native extraction and compact disk passed; Windows sign-in and current capture remain open |
| DC01 | December 20 baseline | Independent baseline integrity passed; current capture still open |
| EX01 | December 20 baseline | Independent baseline integrity passed; current capture still open; source reports APIPA |
| SEC01 | December 20 baseline | Independent baseline integrity passed; current capture still open |
| ChatGPT01 | December 20 baseline | Independent baseline integrity passed; current capture and independent control handoff still open |

All 246 baseline files / 670,294,958,602 bytes remain verified. At 14:47 UTC CA01, ROOTCA01, TWITCH01 and APP01 were off; the other seven production guests remained on. APP's applications/public transit are unavailable while it is off. Keep UTIL01, directory services and the current Codex workstation available until their dependent work finishes.

**The datastore is not ready for deletion, RAID initialization or cable movement.** Remaining work includes the captures above, final GAME/primary-file cutoffs, detached original Twitch payload, approximately 876 GB of older repository history/capacity scope and stated restore limits. Preserve every source/original while completing this work. No host reboot, firmware flash, array creation or datastore deletion occurred.

## Sequential shutdown and current TWITCH capture — December 24, 2026, 14:02 UTC

All 246 baseline files / 670,294,958,602 bytes remain independently verified on SaveDaWorld at their December 19–20 recovery points. Current CA01 passed isolated Ubuntu boot and verified ACPI test power-off at 13:36:22 UTC. Removed only its four regenerated test-Media files / 2,797,219,934 bytes after exact path, current hashes, retained independent receipts and test-off/detached checks. The original private native export, imported test VM and all encrypted F: payloads remain. Evidence: CA01-current-temporary-media-cleanup.json.

TWITCH01 was gracefully shut down and verified off at 13:47:00 UTC. Its first PowerCLI export showed no observable progress at the installation ISO, so only that read-only export was cancelled through its specific cancelable API task. Worker 16284 exited, originals and partial metadata remain. A later native transfer showed that an open destination file can report zero length despite active writes; the earlier observation therefore did not establish a stall or a new disk failure. The retry uses explicit received-byte counters and omits the unused installer ISO. A native retry initially stopped at its capacity guard before creating a lease; worker 9840 exited and its error-only folder was archived. Do not restart either worker.

After freeing the own regenerated CA media, native worker RDC 15772 is copying only TWITCH01's attached replacement disk over strictly validated HTTPS. At 14:00:49 UTC it had received 826,805,674 bytes. Private work is Current-TWITCH01-Cold-Native, with status.json/error.json/complete.json. It uses the native ExportVm lease and a descriptor with includeImageFiles=false, keeping the source configuration unchanged. It holds the exclusive production-shutdown lock and has static/dynamic space checks including the remaining Windows staging allocation. It will encrypt, actually decrypt and hash-check the native files on F: using the established recovery helper. **Current TWITCH recovery is not yet verified complete; do not duplicate this worker.** The original detached Twitch disk remains outside this attached-disk export.

CA01, ROOTCA01 and TWITCH01 are off; the other eight production guests remained on with ToolsOK at 14:00 UTC. Exchange still reports APIPA. No additional production shutdown, datastore deletion, RAID initialization, host reboot, firmware flash or cable move occurred.

The existing isolated UTIL01 recovery staging batch is still copying the verified 54.4 GB image set; its staging VDI had grown to 34.5 GB by 14:01 UTC. Do not restart, reformat or type into its console during the copy. C: had 61.9 GB free and F: 1.307 TB free. No bare-metal system recovery has started or passed.

The bounded current-data plan is on F: as CURRENT-DATA-CAPTURE-PLAN-20261224.md and in this runbook. Keep the remaining production services/control available while needed. Current AD, Exchange, APP, SEC, ChatGPT and UTIL C:/system captures, GAME's final cutoff, the detached original Twitch payload, final primary-file reconciliation and approximately 876 GB of older repository history remain open. Keep the destructive gate closed and present any remaining capacity/recovery choice together before cutover. The source Veeam job stays idle/schedule-off; no job settings or source-heavy live snapshots were introduced.

## Bounded current-data capture plan — 2026-12-24 13:46 UTC

SaveDaWorld has 1,307,455,782,912 bytes free at the last live check. All 246 baseline files / 670,294,958,602 bytes passed independent decryption and whole-file hashes. Current ROOTCA01 and CA01 cold recovery points have isolated OS boot evidence. The CA01 disposable test powered off by ACPI at 13:36:22 UTC; production CA01 and ROOTCA01 remain off.

Next bounded operation: TWITCH01 only. Its December 20 independent baseline has full native extraction, isolated Ubuntu login and verified graceful test shutdown. Verify the exact production VMX and attached 24 GiB replacement VMDK, no snapshots and ToolsOK. Hold the exclusive production-shutdown lock. Budget the remaining existing Windows test staging allocation (55 GB total ceiling), the full 24 GiB source disk plus native metadata, 3 GiB processing margin and 10 GiB C: reserve before shutdown. Require at least 100 GiB free on F:. Gracefully shut down TWITCH01, wait up to ten minutes, verify off and export its native stream-optimized OVF to protected V28 C:. Encrypt using the established age recovery key and actually decrypt/hash every file on F:. Leave production off after success. On failure preserve all partial copies and original VM; never force power, delete or retry automatically. No other VM shutdown in that worker. This export includes the attached replacement disk, not the original detached Twitch payload.

Subsequent current cold captures remain sequential and require individual staging/capacity checks. Keep UTIL01, both domain controllers and ChatGPT01 available until their dependent copying/control handoffs finish. The other eight non-UTIL guests still requiring current captures have an aggregate 1,284 GiB logical disk ceiling including TWITCH01; their live committed VM storage is approximately 725 GB including non-disk overhead. These are capacity bounds/estimates, not measured export sizes or completed copies. Do not reserve space based on logical provisioning alone or claim all fresh exports fit together with older history.

UTIL01 needs a bounded current C:/system capture separately from its repository-heavy 2 TiB D: disk, plus final primary-file reconciliation. No such current-C route has yet been implemented. About 876 GB of older native repository history is outside the selected chains; current F: free space cannot be promised to cover that plus all fresh data and test workspace. Preserve source history and Blue-Boi originals, measure the actual fresh exports and present any remaining capacity/recovery choice together before destruction.

The existing isolated Windows recovery staging batch continues without restart or interference; native bare-metal restore has not started. No new Veeam job/settings, live snapshots, datastore deletion, RAID initialization, firmware flash or cable move is authorized by this plan. The owner already authorized sequential graceful VM shutdown for cold recovery, but destructive cutover stays gated on the remaining current data, detached Twitch payload and stated recovery limitations.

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
