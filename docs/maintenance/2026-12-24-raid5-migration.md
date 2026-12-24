# SaveDaWorld recovery and hardware RAID 5 migration — 24 December 2026

## Current status at 04:02 UTC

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
