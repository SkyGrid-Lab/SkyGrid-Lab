# Administrator takeover checklist

Updated 27 December 2026 UTC • [Current state](current-state.md) · [Operations](../operations.md)

1. Confirm ChatGPT01 holds the active controller role. Inspect the transition receipt, last result, scheduled task and lock under `C:\ProgramData\SkyGrid\Recovery\ControlHandoff-20261226`. V28CM02 is the previous controller. Keep its schedule paused.
2. Check the existing 30-minute interactive task before beginning maintenance. Coordinate exclusive changes through the controller lock. Keep the designated Windows user logged in for scheduled checks.
3. Verify the [inventory](../architecture.md), both DCs, Exchange, CA01 and the original share path. ROOTCA01 should be off. The earlier import and isolation steps are historical.
4. Check the active Veeam session and current restore points on UTIL01 F: before starting any backup. Keep independent recovery copies intact. Follow the [backup report](../maintenance/2026-12-26-util-share-disk-and-nightly-backups.md).
5. Check RAID member health, DHCP reservations, two old EX01 aliases and monitoring gaps. Record verified changes in the [change log](../changes.md). Use the approved credential store on the controlling machine.


<details>
<summary>Earlier records and procedures, retained for reference</summary>

### ChatGPT01 continuation — 26 December 2026

- Confirm the local host and `chatgpt-primary-active` transition receipt in `C:\ProgramData\SkyGrid\Recovery\ControlHandoff-20261226`. Check the single `SkyGrid-Controller-ChatGPT01` scheduled task and its latest result. It runs in the interactive user's session.
- Confirm V28CM02's prior schedule remains paused. Never activate a second controller.
- Follow the [full controller handoff](controller-handoff-20261226.md). CA01's original vault entry was verified on ChatGPT01. Check approved temporary addresses and internal DNS before connecting EX01/CA01, then validate services and AD replication.
- Apply approved guest upgrades sequentially after recovery validation, then configure and verify autostart. Preserve rollback evidence and keep ROOTCA01 offline.

### Approved guest identifier work — 26 December 2026 14:10 UTC

- UTIL permissions verified 297/297 and temporary share cleanup passed. Veeam local queries and local monitoring passed. Confirm monitoring from the network.
- EX01 and CA01 remain isolated pending local guest credentials. Complete the approved internal address and DNS changes and validate their services.
- After recovery checks pass, upgrade DC02, DC01 and EX01 one at a time to hardware version 18 and set the Server 2022 guest ID. Verify service health and AD replication between VMs. Preserve rollback evidence. Do not change UTIL01 to a mismatched OS identifier.

### Pending approved recovery — 26 December 2026 13:31 UTC

- The owner approved temporary EX01 192.168.1.178 and CA01 192.168.1.177 with matching internal DNS. Enter domain credentials in the local SkyGrid approved recovery window on V28CM02. Verify network and UTIL permission receipts, then validate services and configure autostart. Keep public DNS and mail flow unchanged.

### Recovery validation pending — 26 December 2026

The import watcher completed 11/11 imports. Keep ChatGPT01 isolated while its guest standby and controller ownership are resolved. The UTIL01 permissions prompt is waiting for domain credentials. Confirm the repair receipt and temporary-share cleanup before application validation. Obtain owner approval for the temporary EX01/CA01 addresses. Check TWITCH01 LAN connectivity and validate services before applying the prepared autostart sequence.

### Current recovery handoff — 26 December 2026

Keep V28CM02 as the sole active controller while the guarded imports and UTIL01 file restore run. Check `restore-eta-live.json` and the F: recovery journals. The owner will approve the temporary EX01/CA01 addresses in the morning. Do not enable the restored ChatGPT01 controller or configure autostart until its ownership and the domain services have been verified. ROOTCA01 stays off and disconnected.

### RAID virtual drive reported optimal — 2026-12-26 03:31 UTC

The owner supplied a MegaRAID screen showing Virtual Drive 0, RAID 5, 5,363 GB, Optimal. ESXi HTTPS was unreachable from V28 at 03:31 UTC. Member serials and ESXi device identity still need verification. Boot the original ESXi installation, inspect the new device and existing storage read-only, then create VMFS only on the verified new RAID volume. Preserve the recovery drive and boot SSD. The affected SSD has prior read failures. Domain restore and service validation remain pending.

### ESXi gracefully shut down — 2026-12-26 03:08 UTC

All 11 production VMs were off with no running host tasks. ESXI01 entered maintenance mode and the graceful shutdown task succeeded. No force was used. ESXi HTTPS subsequently became unreachable. No cables were moved and no RAID or datastore was initialized.

The four current DATASTORE drives remain the intended targets. Verify that the chassis has no standby power before touching SATA cables. After the cable move, verify the same four serials and controller compatibility. One SSD remains above its recorded error baseline. Preserve the source and plan replacement before RAID creation. The read-only recovery set still accounts for 11 VMs with 10 full native packages. Migration readiness remains false.

### Portable recovery verified — 2026-12-26 02:52 UTC

The owner created the portable passphrase-protected recovery package and re-entered the passphrase for an independent disk readback. All four protected components matched their V28 originals. The encrypted package and readback receipt are on F:. Keep the passphrase separately in the owner's approved password manager. A synthetic portable native restore and the portable helper preflights passed. A full domain restore on another machine has not been tested.

The current scope accounts for 11 VMs, with 10 full native packages and UTIL's system disk plus selected current data and configuration. The latest read-only event check found all 11 production VMs off and no matching changes in available cutoff events. The four DATASTORE SSDs remain motherboard-connected, so zero MegaRAID paths is expected. The affected SSD exceeded its recorded error baseline. Physical cutover and actual domain permissions, Veeam import and service validation remain open. Migration readiness stays false.

The owner shut down the current isolated UTIL guest normally. The older WSB test remained running with all eight NICs disabled at the latest check. Preserve its disks. No production power change was made.

### Hardware topology clarification — 2026-12-26 02:41 UTC

The owner confirmed the four DATASTORE SSDs are cabled to the motherboard. Zero MegaRAID paths is expected before the cable move. Verify the exact four SSD serials and compatible cabling with the host powered down, then verify controller discovery before any virtual-disk initialization. The affected SSD's counters exceed the recorded baseline, so preserve the source and plan replacement. Initialization can destroy the existing datastore.

The recovery certificate on V28 is non-exportable. A portable, passphrase-protected recovery package has been prepared for local setup. Its creation awaits the owner's private passphrase entry. The original V28 recovery set remains unchanged. Do not mark migration ready until the required restore, access and hardware checks pass.

### Current-scope handoff — 2026-12-26 02:30 UTC

Use the V28 current-data recovery addendum and the main domain runbook in F:\\SkyGrid-Recovery-20261224\\Tools. Current scoped recovery sets account for 11 VMs, with 10 full native packages and a system-plus-selected-data recovery for UTIL01. The newest Veeam configuration backup is protected and hash verified. Older chains and staged archives remain preserved and outside the requested current-data scope.

The read-only inventory matched all 171 selected UTIL files by size and timestamp, and the earlier authenticated restore provides their content evidence. File and configuration helper preflights passed. The permission helper parsed 297 descriptors using a synthetic SID. Verify real domain permissions and Veeam configuration import after restoration. Full-domain boot remains untested.

All 11 production VMs were off at the latest check. DATASTORE remains on vmhba0 and MegaRAID has no device paths. The affected SSD reports 63 failed commands and 29 failed reads, above the 22 and 20 baseline. Coordinate exact physical targets and replacement planning before cutover. Keep migrationReady false and preserve originals, partials and rollback dependencies.

### Current-domain recovery scope — 2026-12-26 02:05 UTC

The owner requires a current-domain restore from V28 after RAID 5. Historical Veeam restore points are excluded from the requested scope. The native recovery map covers ten complete VMs and UTIL’s system disk. UTIL’s 171 selected files are verified. Review current-only repository dependencies, permissions and physical RAID targets before formatting. The isolated Veeam GUI enumerated one stopped job with zero objects. The isolated test remained running after normal ACPI shutdown. Coordinate any further shutdown with the owner.

The restore helper and runbook are in `F:\\SkyGrid-Recovery-20261224\\Tools`. Keep migrationReady false and preserve all originals and snapshots.

### UTIL01 interactive validation — 2026-12-25 23:28 UTC

The isolated cached interactive sign-in is independently verified. The test is stopped and encrypted state is preserved. A Veeam database-version log marker was observed, but a functional configuration query remains open. Older history, staged archives and hardware gates remain unresolved. Full native packages remain 10/11. Keep migrationReady false.

### UTIL01 isolated boot follow-up — 2026-12-25 23:08 UTC

The VBoxSVGA retry reached the sign-in screen. System events show PostgreSQL, Veeam Backup, Broker, Guest Catalog and Mount started. The isolated console is open for manual user sign-in. Keep NICs disabled and preserve encrypted snapshots and protected configurations. Verify interactive sign-in and a local read-only Veeam configuration query before claiming application functionality. Older history, staged archives and hardware gates remain open. Native packages are 10/11 and migrationReady remains false.

### UTIL01 offline verification — 2026-12-25 22:17 UTC

Offline Windows configuration and six critical service binaries passed presence and PE-header checks. Preserve the isolated v3 VM and encrypted snapshot. Its console remains black and live sign-in and service startup are unverified. Continue only with an authorized isolated diagnostic path. Resolve older history and staged archives before claiming complete scope. Full native coverage remains 10/11 and migrationReady remains false.

### UTIL01 restore checkpoint — 2026-12-25 21:04 UTC

The selected Blue-Boi archive and supplement are on V28 and verified. The isolated file test checked 171 current files, materialized and rehashed 169, and stream-verified two large files. ACL syntax was checked with domain aliases normalized; original ACLs were not applied. The current encrypted system disk passed source authentication and written-block readback. The isolated v3 VM has no NICs and reached Windows “Getting ready” before its screen went black. Sign-in and application checks remain open. A normal ACPI shutdown request did not stop the test by the checkpoint. Preserve the VM, snapshot, encrypted disk, protected password envelope and earlier test evidence. The VM configuration, including wrapped disk metadata, was additionally protected and independently read back in `UTIL01-Isolated-Current-System-v3-20261225/isolated-vm-config-protected.cms`; its receipt is alongside it.

The earlier v2 boot test lost encryption registration after closing the medium. Its correction is preserved. Use the v3 registered encrypted disk for the current test. The live ETA displays reflect the limited result. All 11 production VMs were off at the 21:03 strict-TLS check. Full VM packages remain 10/11. Older history, staged archives, application validation and RAID hardware/cutover gates remain open. No production changes or RAID initialization occurred. See F: `UTIL01-restore-validation-20261225.json`.

### DC01 current capture verified; RAID readiness pending — 2026-12-25 14:50 UTC

DC01 was gracefully shut down and verified off at 14:37:37 UTC after the other ten production guests were off. The V28 control path uses router DNS and direct strict-TLS ESXi access. Guest shutdown and powered-off events were recorded with no reconfiguration event. DC01's four-file, 13,148,516,143-byte native package passed independent decryption and hashes at 14:48:20 UTC, with source off and configuration unchanged. A descriptor reconstruction passed. No duplicate capture was started.

Full current VM packages now stand at 10/11. UTIL01 remains system-only with its 2 TiB D: disk excluded. Selected current primary data is separately protected, but whole-D coverage and approximately 875.7 GB of older repository history remain unresolved. The detached original Twitch disk, broader isolated OS and application restore checks, and hardware/cutover readiness remain open. The Dec 24 AD replication proof predates DC02 shutdown; no current bidirectional replication claim is made. All eleven production guests were verified off at 14:49 UTC.

The live ETA PowerShell display on V28 was refreshed and verified visible. It shows 10/11 full VM sets, UTIL system-only scope, and remaining RAID readiness blockers. Overall ETA remains pending. SSD failed commands/reads/writes were 63/29/32, unchanged from 13:50 and above the specified 22/20 baseline. Preserve originals and all test dependencies. No host reboot, live VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move was performed. MigrationReady=false.

### V28 primary accepted; UTIL system-only verified — 2026-12-25 13:44 UTC

The V28 local controller is accepted. Verify the active heartbeat and F: transition receipt before any ChatGPT01 shutdown. Keep DC01 available for directory dependencies and evaluate current capture capacity and source guards before each operation. Keep the old ChatGPT01 heartbeat paused.

V28 primary acceptance and the single active local continuation heartbeat are recorded on SaveDaWorld in PRIMARY-ACCEPTANCE-V28-20261225.json and controller-transition.json. The heartbeat target and active state were checked locally. The old ChatGPT01 heartbeat was verified paused at 13:33 UTC in the handoff and must remain paused. No duplicate backup or production power change was made. Preserve all originals and test dependencies. MigrationReady remains false. No forced power, host reboot, VMFS repair, firmware flash, datastore deletion, RAID initialization or cable moves are authorized.


### 2026-11-23 recovery and patch checkpoint

UTIL01 PostgreSQL 15.20 and Windows build 26100.33822 are verified after reboot; Veeam services, encrypted configuration backup and scheduled jobs are restored. All five Windows guests have VMware Tools 12.5.5 and refreshed Defender definitions. V28 tunnel is restored and independent VM/world copies are running, but none of the seven VM chains is yet verified complete. ESXi SSD failed-command/read/write counters increased to 87/50/35; current vmkernel records include WRITE failures. Prioritize recovery and hardware assessment; hold further disruptive maintenance. EX01/ChatGPT01 activation, ESXi/Exchange lifecycle and TLS findings remain open. The raw scanner still reports 115 Critical rows; see runtime/vendor reconciliation and full report. Do not claim zero vulnerabilities.

[Comprehensive report](../maintenance/2026-11-22-comprehensive-patching.md)

## ChatGPT01 takeover checklist

Use this checklist to make ChatGPT01 the primary SkyGrid administration workstation without transferring unsafe or machine-bound secrets.

### One-time setup on ChatGPT01

1. Install Git, the current Codex desktop application, and VMware guest tools.
2. Give ChatGPT01 a stable hostname, address, DNS registration, and time synchronization.
3. Clone `https://github.com/SkyGrid-Lab/SkyGrid-Lab` into a dedicated working folder.
4. Open that folder as the Codex project. Codex should discover the root `AGENTS.md` automatically.
5. Sign in to GitHub through Git Credential Manager. Do not paste a token into chat, a script, or a repository remote URL.
6. Connect the approved remote-administration tool and verify that it can reach UTIL01. Keep any unauthenticated bridge bound to localhost only.
7. ChatGPT01's restricted local vault is `C:\ProgramData\SkyGrid\CredentialVault`. APP01, GAME01, TWITCH01, ESXI01, Gitea, and Cloudflare credentials were enrolled directly on ChatGPT01; the SEC01 SSH key was transferred through certificate encryption.
8. Do not copy UTIL01 DPAPI `.clixml` files to ChatGPT01; they are machine/account bound. Re-enroll changed credentials using the **Enroll SkyGrid Credentials** desktop shortcut.
9. Verify HTTPS monitoring on UTIL01 port `8091`, AD replication, Exchange services, core public routes, backup state, and storage counters before making changes.
10. Enroll ChatGPT01 into monitoring and the patching workflow only after a backup/rollback path exists.

### First prompt on ChatGPT01

Use the reusable prompt in the repository root at `PROMPTS.md`. The agent must read `AGENTS.md` and the handoff documents before taking action.

### Authority transfer

- Use one primary control session for production changes. Do not have two agents independently mutate the same service.
- Git is the durable change ledger. Pull before work, make one coherent change, verify it, update documentation, and push afterward.
- The human administrator remains the approval authority for destructive actions, credential changes, public DNS, mail-flow changes, forced power operations, and permanent deletion.
- Keep the existing Codex workstation available until ChatGPT01 completes a read-only health audit and one low-risk, fully verified change.

### Acceptance test

ChatGPT01 can be considered ready to take over when it can:

- clone and read the repository and its `AGENTS.md`;
- access UTIL01 through the approved administration path;
- perform read-only health checks across monitoring, AD, Exchange, Git, games, backups, and ESXi storage;
- create a documentation-only test commit and push it to the intended remote;
- retrieve secrets only through the approved protected path without printing or committing them;
- produce a dated audit result in `docs/changes.md`.


</details>
