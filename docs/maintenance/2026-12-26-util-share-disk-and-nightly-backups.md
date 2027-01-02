# UTIL01 file storage and nightly backups

**2 January 2027 | 07:42 UTC | Scheduled backup finished**

Veeam session 9fb8db10-10cd-418c-ad2d-09403b4af8d6 ended successfully at 07:42:14 UTC. All ten VM tasks succeeded. The session window contains ten distinct VM restore points with zero catalog corruption flags. UTIL01 F: had 820 GiB free. The December 27 full also retained ten points. Prior native Validator coverage extends through the first incremental only. No January 2 byte validation, boot test or Exchange application consistency is established.

UTIL01 recorded ten Disk 4 surprise removals (157) since 07:00 UTC. Their cause remains unverified. No events 7, 11, 51, 129 or 153 appeared in that query. Keep the read-only hold for storage review, independent protection and outstanding VM coverage. All ten AD replication rows reported zero failures. From ChatGPT01, TWITCH01 TCP 8080 and 8090 connected. TWITCH01 8081 and UTIL01 8091 did not. Evidence is in the controller's 7012-vbr.txt and 7012-repl.csv.

**2 January 2027 | 07:18 UTC | Scheduled backup in progress**

Session 9fb8db10-10cd-418c-ad2d-09403b4af8d6 was Working with five successful tasks, SEC01 in progress and CA01, DC01, DC02 and UTIL01 pending. F: free space fell from 1,302.3 GiB before the run to 1,057.2 GiB. DataStore had 3,473.7 GiB free. Recheck capacity and all ten points after completion. Jellyfin and Checkmk remain outside this session.

The December 27 full still showed ten successful tasks and ten distinct points with no catalog corruption flags. Prior native validation covers the full and first incremental only. Independent protection and physical disk review remain open.


**2 January 2027 | 01:16 UTC | Read-only service checks**

UTIL01's existing SMTP bridge still maps 10.90.0.2:2526 to 192.168.1.214:25. UTIL01 listens on TCP 8091 locally, while the ChatGPT01 connection did not complete. TWITCH01 had no local listener on 8081. Miner 1 returned HTTP 200 on 8080 and maintenance returned HTTP 401 on its LAN address. Both DCs showed zero replication failures. Both still resolve the separate ex01.skygridlab.com record to .152 and mail and autodiscover to .214.

The December 27 full and January 1 nightly again showed ten successful tasks and ten distinct points each with zero catalog corruption flags. Native Validator results cover the full and first incremental. The same-array repository, physical SSD incident and Disk 4 event 157 review still block disruptive recovery. No production changes.


**1 January 2027 | 09:46 UTC | Nightly scope review**

ESXi showed 12 powered-on VMs. The January 1 nightly session covered 10. SKYGRID-Checkmk01 and SKYGRID-JELLYFIN01 were running but absent from its tasks. Confirm protection requirements separately before expanding the job. ROOTCA01 and both retired DCs were off.

The December 27 full and January 1 nightly each had 10 successful tasks and 10 distinct restore points with zero catalog corruption flags. F: had 1,302.3 GiB free. Prior native validation covers only the full and first incremental. Separate hardware protection, physical SSD assessment and Disk 4 event 157 review remain open. No production changes.

**1 January 2027 | 07:19 UTC | Nightly backup completed**

Veeam session a435de92-3ac8-412b-8d0b-fc795ee9e037 ended successfully at 07:18:18 UTC. All ten VM tasks succeeded. The catalog showed one new point for each expected VM and zero corruption flags after completion. The temporary flag on the unfinished UTIL01 point cleared. F: had 1,302.3 GiB free. UTIL01 logged ten Disk 4 surprise removals (event 157) at 07:01-07:05 UTC. Cause unconfirmed. Disks 0-3 were online with F: on Disk 3.

Native Validator coverage remains limited to the December 27 full and first incremental. No boot or Exchange consistency test. Independent protection and physical SSD assessment remain open. Continue read-only. Both DCs reported successful replication and still returned .152 for ex01.skygridlab.com. TWITCH01 port 8081 remained unreachable from both hosts. UTIL01 listened on 8091 but the remote status request timed out. No production changes. GitHub only, mirror unverified.

**31 December 2026 | 19:16 UTC | UTIL01 backup catalog available again**

Service Control Manager recorded Veeam Backup Service running at 19:01:31 UTC. PostgreSQL and Veeam are running, with listeners on 9392 and 8091. The installed Veeam module requires PowerShell 7.6 or later. A local PowerShell 7 query on SKYGRID-UTIL01 confirmed ten successful tasks for full b0344245-f0a2-4123-9ffe-23aa3719917e and ten for the latest session af0f3df4-4ad8-4c02-9d52-e6ba88f48674, which ended at 07:20:54 UTC before maintenance. All ten expected latest points were present with zero corruption flags. F: had 1,369.5 GiB free. Verify the next scheduled run. Maintenance completion and later incremental file integrity remain unconfirmed. The 27 December Validator results cover only the full and first incremental. No boot or Exchange consistency test. Same-array storage and physical SSD health remain open. Read-only hold continues.

**31 December 2026 | 18:48 UTC | UTIL01 backup verification interrupted**

UTIL01 booted at 18:36 UTC. Service Control Manager recorded Veeam Backup Service running at 18:37:03 and stopped at 18:44:09 UTC. It remained stopped at recheck. TCP 9392 refused the Veeam session query. Windows Installer recorded Veeam Backup Update Service installation activity. Maintenance scope and outcome are unconfirmed. PostgreSQL was running, monitoring listened on 8091 and F: had 1,369.5 GiB free. Preserve the earlier successful incremental evidence. Recheck maintenance status, service, session history and restore points before relying on the next schedule. No restart or backup initiated. Read-only hold continues.

**31 December 2026 | Nightly incremental verified at 07:21 UTC**

Veeam session af0f3df4-4ad8-4c02-9d52-e6ba88f48674 finished successfully. All ten tasks succeeded. Ten distinct restore point object IDs matched the ten included objects. The unfinished UTIL01 point was flagged during processing and cleared at finalization. No final flags or failed task log entries remained. F: had 1,369.5 GiB free. JELLYFIN01 and ROOTCA01 remain outside this scope.

The logical RAID device still showed five failed commands and zero failed reads or writes. Independent protection and physical SSD health remain unresolved. December 27 Validator results do not cover this incremental. Boot recovery and Exchange application consistency remain untested. Keep automatic recovery read-only. GitHub only, mirror unverified.

**30 December 2026 | Nightly backup coverage verified**

Kerberos to SKYGRID-UTIL01.ad.skygridlab.com succeeded after both DCs and VMware Tools agreed on 192.168.1.154. Use SKYGRID-UTIL01 for the guest name check. The stock controller probe still stops on old inventory names. A separate strict TLS check verified RAID identity, privileged CA01 access and all 13 previously recorded VM identities.

Veeam session de87aa98-a3c3-4c06-8d55-797f752832a1 ended successfully at 07:20:21 UTC. All ten tasks succeeded. Ten restore points matched included job object IDs and each job BIOS UUID matched its live ESXi VM. DC01 and DC02 map to active MoRefs 33 and 34, excluding retired 20 and 21. No point was flagged corrupt. F: had 1,386.5 GiB free. JELLYFIN01 and ROOTCA01 are outside this job.

December 27 Validator results do not validate the December 30 points. No boot restore or Exchange application consistency test was performed. Independent protection and physical SSD health remain unresolved. No production changes. Local evidence includes live1545.json, util1546.json and map1547.txt in the controller evidence folder. GitHub only, mirror unverified.


**28 December 2026, 16:45 UTC | Live ESXi object mapping**

Active SKYGRID-DC01 and SKYGRID-DC02 are MoRefs 33 and 34 with VMX paths under the respective (2025) folders. Retired DC01 and DC02 are powered off at 20 and 21 in the unsuffixed folders. Check current Veeam job objects and restore points against 33 and 34 before relying on DC coverage. AD roles and replication remain unverified.

SKYGRID-ChatGPT01 (32) matches the recovery VMX path and local MAC. SKYGRID-TWITCH01 (29) matches the repaired MAC. Strict TLS and RAID identity passed. The unchanged probe requires unprefixed names and stopped before CA guest access. No production changes. Local UUID inventory is in evidence/identity-blocker-20261228T164539Z.json. GitHub only, mirror unverified.

**28 December 2026, 00:15 UTC | DC inventory changed, controller check still blocked**

Strict ESXi TLS and RAID identity passed. ESXi now lists SKYGRID-DC01 and SKYGRID-DC02 powered on with Tools running, and DC01 (retired) and DC02 (Retired) powered off. The prior (2025) labels are absent. Names alone cannot establish continuity, AD roles, replication or Veeam coverage. Reconcile VM UUIDs and managed object references with the job before relying on the December 27 validated chains. The probe still expects ChatGPT01 and TWITCH01 where inventory shows SKYGRID-ChatGPT01 and SKYGRID-TWITCH01. It exited before CA01 guest access. No production changes.

**27 December 2026, 23:44 UTC | Controller inventory check blocked**

ESXi reported both SKYGRID-DC01 and SKYGRID-DC02 powered off and both corresponding (2025) VMs powered on with Tools running. AD roles and replication remain unverified. The probe expected ChatGPT01 and TWITCH01 but found SKYGRID-ChatGPT01 and SKYGRID-TWITCH01. Strict TLS and RAID identity passed. The probe stopped before CA01 guest access. Reconcile VM identities and Veeam object references before relying on current coverage. The 08:17 validation applies only to the earlier ten chains. No production changes by this run.

**27 December 2026, 08:17 UTC | Backup verification complete for the ten running VMs**

Both the full session `b0344245-f0a2-4123-9ffe-23aa3719917e` and scheduled incremental `f8d100a7-c1c2-4cdc-8834-55ade84e4cfb` succeeded on all ten VMs. The temporary UTIL01 flag cleared. All 20 restore points were unflagged. Native Veeam Validator 12.3 finished sequentially against each VBM. All ten per-VM XML reports show Success with one VBK and one VIB each, zero incomplete and zero failed files. All ten exit codes were zero. The earlier selection errors are superseded. Reports remain on UTIL01 in `C:\ProgramData\SkyGrid\Recovery\NightlyBackup-20261226\Validator-20261227T0747Z`.

This verifies native chain integrity within Validator's scope. No boot restore or Exchange application-aware recovery was tested. ROOTCA01 remains outside the job. The repository shares the physical RAID and the SSD incident remains unresolved. Future controller checks are read-only. Do not repeat this completed validation or launch another backup automatically.

**27 December 2026, 07:48 UTC | Nightly backup verification**

The scheduled incremental `f8d100a7-c1c2-4cdc-8834-55ade84e4cfb` finished successfully at 07:20:11 UTC. All ten VM tasks succeeded in both sessions. At 07:46 UTC all ten full and ten incremental points were unflagged, including UTIL01. F: had 1,798,228,410,368 bytes free.

Native Validator 12.3 could not select the last point by job ID and accepts one VBM per invocation. Sequential validation of the ten VM metadata files began on UTIL01. ChatGPT01 reached 7% at 07:48. Before any further validation, check worker PID 7404, Validator and `C:\ProgramData\SkyGrid\Recovery\NightlyBackup-20261226\Validator-20261227T0747Z` on UTIL01. Inspect per-VM XML, errors and status.txt for coverage and failures. Avoid duplicate runs. Integrity remains pending. No boot test or Exchange application consistency verified. F: shares the physical RAID and the physical SSD incident remains open.

**27 December 2026, 07:17 UTC ? Backup verification** ? Full session `b0344245-f0a2-4123-9ffe-23aa3719917e` finished at 02:40:22 UTC. All ten VM tasks succeeded. The F: repository lists one full point for each expected VM with no corruption flags. The scheduled incremental `f8d100a7-c1c2-4cdc-8834-55ade84e4cfb` was still working. Its unfinished UTIL01 point had IsCorrupted=true at 10% progress with zero failed task log entries and 1.798 TB free. Recheck after finalization before running native Validator. A persistent flag or new I/O error requires investigation. No boot test or Exchange application consistency verified. The repository shares the physical RAID and the SSD incident remains open.

At 02:16 UTC on 27 December, the full session was still working at 25% with 189.2 GB transferred and 2.02 TB free on F:. DC01, DC02, EX01 and APP01 tasks succeeded. GAME01 was at 51%. TWITCH01, ChatGPT01, SEC01, CA01 and UTIL01 were pending. ChatGPT01 saved the task snapshot in `evidence/full-20261227T021629Z.json`. Application-aware processing was disabled. EX01 task success does not establish Exchange consistency. The full run, ten restore points and backup integrity still need verification. The daily schedule is enabled for 2 AM Eastern.

The first attempt stopped before transferring data because two catalog entries referenced the same job. After an encrypted configuration backup, the repair removed only the obsolete D: entry from Veeam?s database. It finished at 22:50 UTC on 26 December. No backup files were deleted. The current session `b0344245-f0a2-4123-9ffe-23aa3719917e` started at 01:59 UTC on 27 December and passed that point.

| Check | Result |
| --- | --- |
| Share migration | 119 files totaling 116,457,169,076 bytes verified by SHA-256. File and directory permissions matched. |
| Network access | Authenticated enumeration returned all 119 files at `\\SKYGRID-UTIL01\Share Drive`. |
| Backup destination | Separate 2 TiB F: volume on UTIL01, restricted to SYSTEM and Administrators |
| Job scope | Ten running VMs. UTIL01 includes C:, D: and E:. F: is excluded at both the Veeam and VMware layers. |
| Recovery limits | Local storage shares the production array. ROOTCA01 remains offline. Independent recovery copies are retained. |
| Follow-up | ChatGPT01 scheduled checks were re-enabled. Review each task, validate restore points and test recovery separately. |

[Operations](../operations.md#nightly-backups) ? [Storage layout](../architecture.md#storage)

<details>
<summary>Earlier observations, identifiers and rollback evidence from 26 December</summary>


Status at 22:47 UTC: both new disks and the file share are verified. Nightly VM backup repair is still in progress; no successful new VM backup is claimed.

## Verified storage and share

Owner requested a new separate2TB share disk, then explicitly selected UTIL01 as the backup destination and requested a **second separate disk labeled BACKUP**. Added two thin-provisioned2TiB VMDKs to the exact restored SKYGRID-UTIL01 (MoRef25, original VMX on DataStore). C:120GiB and D:180GiB were preserved unchanged.

| Purpose | Guest volume | SCSI unit | Verified VMDK UUID |
|---|---|---|---|
| Share files | E:, UTIL01-SHARES |0:2|6000C294-8352-7878-8dbd-00a7d4a285ab|
| Local Veeam repository | F:, BACKUP |0:3|6000C297-9bbe-959d-9abe-3d46b56e53f6|

Both use GPT/NTFS64KiB allocation units. Only each newly verified RAW disk was initialized. F: has SYSTEM/Administrators-only filesystem permissions and is VMware independent_persistent so the repository is excluded from UTIL01 hypervisor snapshots. No VM restart or existing-disk resize/format occurred. Both remain on the same ESXi RAID; separate VMDKs are not independent hardware protection. Existing SaveDaWorld and Blue-Boi recovery sources were not deleted or overwritten.

Copied D:\Shares to E:\Shares, preserving NTFS permissions, owner and timestamps. **All119 files/116,457,169,076bytes matched SHA256 and file ACLs; all93 child-directory ACLs matched.** Copy completed with zero failed/mismatched files; full verification completed22:44:31UTC. Original D:\Shares remains for rollback.

Restored the original Share Drive name at E:\Shares\Share Drive using its saved security descriptor, requiring SMB encryption and access-based enumeration. Kept Domain Admins, SG-ShareDrive-Admins, SG-ShareDrive-RW and hunter.adams.da permissions; no Everyone/anonymous grant. Authenticated network enumeration of \\skygrid-util01.ad.skygridlab.com\Share Drive matched119 files/116,457,169,076bytes at22:45:57UTC. Existing UNC clients can retain \\SKYGRID-UTIL01\Share Drive. No public listener or DNS change.

## Nightly backup configuration

Veeam Community permits10 instances. Preserved a disabled pre-repair job clone, original options/scope metadata and encrypted configuration backups. Replaced eight obsolete pre-import VM references with verified current identities, then added CA01 and UTIL01: all10 running VMs. Intentionally offline ROOTCA01 retains its existing cold recovery copy.

Current references: DC01=20,DC02=21,EX01=24,APP01=28,GAME01=31,TWITCH01=29,ChatGPT01=32,SEC01=26,CA01=23,UTIL01=25. UTIL01 includes C:/D:/E: (SCSI0:0/0:1/0:2) and excludes F: (0:3), with exact filter membership checked. Its backed-up VM configuration removes the excluded repository disk. Other VMs retain all-disks processing.

Repository **SkyGrid BACKUP F**, ID31557741-4741-4fa3-aacb-dc056efb539f, F:\VeeamBackups. Maximum concurrent repository tasks1. Configured daily02:00Eastern and14 restore cycles. Existing changed-block, deleted-block nulling and swap-file exclusions remain enabled. The unsupported Enterprise per-VM-file switch was rejected before repository creation; the final repository uses the licensed Community configuration. No paid-edition restriction was bypassed.

Fresh encrypted Veeam configuration backups on F: completed successfully. Original VM job application-aware guest processing remains disabled; crash-consistent image backups must not be described as validated Exchange application-aware recovery. VM data encryption was also not enabled in the original job; destination permissions restrict local access.

## First test and current repair

Enabled schedule and job were read back true. First full session0232128c-4990-41f3-8d27-af1ac7faa51d ran22:42:26?22:42:35UTC and failed before transferring any VM data: duplicate backup records for the same production job ID. Old record a6dda4c5-e1ec-4181-a681-42b20b33ad7d points at restored D: repository8abee1be-5bb7-44d2-a3d2-3086aa992c36; new record79dad047-4683-4b17-b497-4b995c30887c points at F:. Both reported zero storage records; no old VBK/VIB/VRB files exist in D:\VeeamBackups. Retained historical restore-point metadata is not proof that its files are present.

A guarded repair worker (guestPID6936) is detaching **only the exact obsolete D: record from Veeam configuration**, using Remove-VBRBackup without FromDisk, after a successful fresh encrypted configuration backup and restricted metadata exports. At22:46:43UTC the worker was still running, both records remained, and the production schedule was temporarily disabled. **Do not start another repair or backup while this worker is pending.** Inspect its receipt/process first, then verify a single current record, re-enable the job and run a fresh full. No backup file deletion is authorized by this repair. Full VM backup/integrity/restore verification remains outstanding.

## Controller, hardware and rollback

ChatGPT01's periodic controller is paused for this maintenance; its preceding read-only cycle completed and the lock was free before changes. Restore its prior enabled state only after reconciling the pending worker and updating its prompt. V28's model-controller remains paused.

Owner is away from V28 and explicitly redirected backups to UTIL. The unused V28 setup helper was replaced with a cancellation guard; its UAC launch had been cancelled and created no confirmed backup account/share/firewall rule. The temporary UTIL document-encryption transport certificate was removed with its private key after the local destination was selected. No production certificate binding was changed.

Logical RAID failed commands remained5, zero failed reads/writes/blocks during copy; boot SSD2, SMART OK25?C, zero reallocated/uncorrectable errors. Individual RAID-member health and the pre-RAID SSD incident remain open.

Evidence/rollback: ChatGPT01 C:\ProgramData\SkyGrid\Recovery\ControlHandoff-20261226 holds exact before/add receipts for both VMDKs and F: snapshot mode. UTIL01 C:\ProgramData\SkyGrid\Recovery\UTIL01NewShareDisk-20261226 holds share registry export, full hash manifest, copy verification and share-complete receipt; preserve original D:\Shares. UTIL01 C:\ProgramData\SkyGrid\Recovery\NightlyBackup-20261226 holds disabled clone/options, scope/destination/filter receipts, encrypted configuration backup references and duplicate-record repair results. Any disk rollback must first verify no active consumer and detach only the specific new disk without deleting its VMDK or original disks.

Vendor references: [disk exclusions and snapshot caveat](https://helpcenter.veeam.com/docs/vbr/userguide/backup_job_excludes_vm.html), [configuration-only backup removal](https://helpcenter.veeam.com/docs/vbr/powershell/remove-vbrbackup.html), [Veeam Backup Validator](https://helpcenter.veeam.com/docs/vbr/userguide/backup_validator_validate.html). Validator checks integrity; it does not prove a full domain boot or application recovery.


</details>
