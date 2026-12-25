## Detached Twitch original verified — 2026-12-25 15:12 UTC

The distinct detached original Twitch extent and its descriptor were encrypted directly from the ESXi datastore and independently decrypted and SHA-256 checked. The 25,769,803,776-byte extent matched the archived descriptor mapping; the source descriptor and extent size remained unchanged, and no VM referenced the original. This is a source-stream hash comparison with independent readback. ESXi supplied no native server checksum. The descriptor restore-helper test passed.

Full current VM sets remain 10/11. UTIL01 has a verified system-only package and selected current primary data, with its 2 TiB D: disk excluded. Approximately 875.7 GB of older repository history exceeds current F: free space of 855.5 GB even before reserve. Additional staged/aborted archives have unresolved overlap and scope. Preserve all source storage and originals. UTIL remains off; a later startup requires a renewed cutoff review and explicit coordination.

The live V28 ETA display tracks the detached copy and reports it verified, with overall RAID readiness pending. Broader OS/application restore checks and hardware/cutover gates remain open. No duplicate backup, destructive storage action, host reboot, firmware flash or cable move occurred. MigrationReady=false. The next decision concerns additional protected capacity and the retained D:/history scope.

## DC01 current capture verified; RAID readiness pending — 2026-12-25 14:50 UTC

DC01 was gracefully shut down and verified off at 14:37:37 UTC after the other ten production guests were off. The V28 control path uses router DNS and direct strict-TLS ESXi access. Guest shutdown and powered-off events were recorded with no reconfiguration event. DC01's four-file, 13,148,516,143-byte native package passed independent decryption and hashes at 14:48:20 UTC, with source off and configuration unchanged. A descriptor reconstruction passed. No duplicate capture was started.

Full current VM packages now stand at 10/11. UTIL01 remains system-only with its 2 TiB D: disk excluded. Selected current primary data is separately protected, but whole-D coverage and approximately 875.7 GB of older repository history remain unresolved. The detached original Twitch disk, broader isolated OS and application restore checks, and hardware/cutover readiness remain open. The Dec 24 AD replication proof predates DC02 shutdown; no current bidirectional replication claim is made. All eleven production guests were verified off at 14:49 UTC.

The live ETA PowerShell display on V28 was refreshed and verified visible. It shows 10/11 full VM sets, UTIL system-only scope, and remaining RAID readiness blockers. Overall ETA remains pending. SSD failed commands/reads/writes were 63/29/32, unchanged from 13:50 and above the specified 22/20 baseline. Preserve originals and all test dependencies. No host reboot, live VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move was performed. MigrationReady=false.

## ChatGPT01 normal shutdown and current capture — 2026-12-25 13:52 UTC

V28 remains the accepted primary with one active local heartbeat. ChatGPT01 was gracefully shut down and verified off at 13:48:21 UTC. The coordinator stopped before capture because the ESXi change version changed at shutdown. The event query showed guest shutdown followed by powered-off, with no reconfiguration event in the queried interval. The exact VMX, one 100 GiB disk and absence of snapshots were verified. The shutdown receipt records both versions. DC01 remains on.

A single new ChatGPT01 native encrypted capture is running under PID 6948 on V28, started 13:49:14 UTC. It was transferring at 13:52:09 UTC. No independent completion proof exists yet. The initial launcher failed before shutdown because of Windows PowerShell module loading; the preserved logs distinguish that attempt. Do not start another capture.

The affected SSD PHYM816201EH1P9DGN reported 63 failed commands, 29 failed reads and 32 failed writes at 13:50:55 UTC, exceeding the recorded 22/20 baseline. SMART reported OK, which does not establish healthy storage. The reviewed recent vmkernel and hostd slices showed no matching new storage/transfer errors. The F: protection review records scope and limitations. Keep stopped workloads off, retain DC01 for directory dependency, preserve all originals and plan replacement under the existing gated migration procedure. No physical work or destructive cutover is authorized.

Full verified current coverage remains 8/11. UTIL system-only is partial, and D/history and restore limitations remain open. MigrationReady=false.

## V28 primary accepted; UTIL system-only verified — 2026-12-25 13:44 UTC

Recovery and control checkpoint. Current full recovery remains 8/11. The UTIL system-only package passed independent verification and descriptor reconstruction, with D/history excluded. V28 has accepted primary control and verified one active local heartbeat. Patching remains gated on recovery and storage prerequisites. Lifecycle, licensing, activation, services, hardware and security findings remain open.

V28 primary acceptance and the single active local continuation heartbeat are recorded on SaveDaWorld in PRIMARY-ACCEPTANCE-V28-20261225.json and controller-transition.json. The heartbeat target and active state were checked locally. The old ChatGPT01 heartbeat was verified paused at 13:33 UTC in the handoff and must remain paused. No duplicate backup or production power change was made. Preserve all originals and test dependencies. MigrationReady remains false. No forced power, host reboot, VMFS repair, firmware flash, datastore deletion, RAID initialization or cable moves are authorized.

## Native UTIL transfer complete; controller handoff corrected — December25 2026 13:35 UTC

UTIL's reviewed system-only retry completed native transfer and server size/checksum matching at13:28:56: C disk40,085,825,024bytes plus NVRAM270,840bytes. Selected descriptor validation passed, and native lease completed13:28:57 with source off/config unchanged. Descriptor SHA2568e462f98ce9aec19152d3c6bf0fefad15a2df3c7f0fa17ddd508ffcbbbc2c0d2. At13:33:37 actual F: independent decryption was21,899,640,832 of40,086,095,864bytes; final independent hashes/package/source-after-verification remain pending. Do not infer success or restart this sole producer3476/19196/17820. Full current count stays8/11; a successful UTIL system-only package remains partial, with D/history scope open.

The owner confirmed this chat is unavailable on V28 because the computers were never linked. Earlier instructions to resume the same chat there are superseded. Prepared a manual **new-chat handoff** in V28's C:\ProgramData\SkyGrid\Recovery\ControlHandoff-20261225. This transfers operational guidance, not chat history or credentials. No new model/agent was started.

**Paused and independently verified** the old ChatGPT01 heartbeat continue-skygrid-patch-remediation at13:33UTC to prevent concurrent controllers; its task remains retained. Already-running independent V28 backup/readback continues. Current old chat must stay idle after preparing the handoff. The new V28 chat must read START-HERE.md/HANDOFF-1335.md, use LOCAL execution to prove V28CM02, refresh canonical GitHub, verify strict-TLS ESXi access and inspect the existing producer/proofs, then record primary acceptance and configure a single continuation heartbeat locally before any ChatGPT01 shutdown. Do not copy raw scheduler files, authentication stores or machine-bound credentials. An old paused-controller receipt is dated evidence, not live V28 acceptance.

Nine production guests remain intentionally off; DC01 and ChatGPT01 remain on for directory/control dependencies. Current full recovery for UTIL/DC01/ChatGPT01 and outstanding OS/application restore checks remain open. The isolated UTIL force/RAM question is still unanswered; no such action occurred. All originals/partials and scope/capacity limits are preserved. No additional production shutdown, host reboot/repair, firmware flash, datastore deletion, RAID initialization or cable move. MigrationReady=false; no overall ETA or vulnerability-free claim.

## UTIL system-only capture restarted after diagnosis — December25 2026 12:15 UTC

Read-only authenticated diagnostics at12:06:48 confirmed all11 exact production guests: nine off, DC01/ChatGPT01 on; UTIL MoRef14 remains off with unchanged config2026-12-24T02:40:52.642326Z. Paged supported standalone DiagnosticManager calls to EOF: vmkernel57,136lines/58pages, hostd7,263lines/8pages. Kernel's latest timestamp was10:56:02, so no contemporaneous kernel record establishes storage health at the11:29 timeout. Hostd records a75,190ms write followed by broken pipe, HTTP NFC transfer failure/reset at11:30:34, and export task timeout at11:39:07. This corroborates failed transport termination but does not isolate physical storage versus client/network cause. Existing physical storage faults remain open. Sanitized F: UTIL01-export-paged-diagnostics-20261225-1205.json is preserved; current API behavior was checked against Broadcom's BrowseDiagnosticLog documentation.

V28 read-only checks at12:07:57 confirmed no other capture producer, original reviewed capture/module hashes,74.7GB C /984.6GB F free and direct Wi-Fi192.168.1.203 route to192.168.1.137. Last WLAN association informational events were11:30; those do not prove cause. Rechecked exact SaveDaWorld SanDisk2529K2A007DD, existing normal-off/readiness receipts and all nine-off/two-on dependencies. A fresh authenticated preflight found no active native export and no UTIL power-on event since the10:56:05 cutoff. No route, source power/config/data or service change occurred.

Launched **one reviewed retry**, using the unchanged hash-verified selected capture and standard encryption module, without a retry loop or overwriting anything:
- Coordinator **RDC3476 / child19196**, capture **17820**.
- Wrapper **retry-util-system-only-20261225-1210.ps1**, SHA256 **5334e073e7c82916753b09da01fc63a76e6d941c388ec871c1dd33c603a76f20**.
- Work **UTIL01-System-Retry-20261225-1210**; actual capture **Current-UTIL01-SYSTEM-SystemOnlyRetry1210-Cold-Native**.
- Review passed12:11:01; actual selected C transfer active12:12:20 at **71,920,418bytes**, no new observed error.
- **C plus NVRAM only**,121GiB native cap; both original source disks stay attached,2TiB D explicitly excluded. Original SystemOnlyV1 error,15 encrypted chunks/receipts and partial remain preserved.

Native server checks, lease/selected descriptor completion and actual independent F: decryption/full hashes remain pending. Unexpected behavior stops; no duplicate or automatic retry. Current proof/plan must remain system-only and outside full-role count. Restore helper stays unchanged until actual partial success can be integrated with explicit limitations. Review: F: UTIL01-system-only-retry-review-20261225-1210.json.

**Full independently decrypted/hash-verified coverage remains8/11**: ROOTCA,CA,TWITCH,APP,SEC,DC02,GAME,EX. UTIL/DC01/ChatGPT01 remain incomplete. UTIL's selected current primary171files/132,321,347,485bytes remain independently protected by actual baseline receipts plus the1055 delta/cutoff; this is neither whole-D nor full-VM recovery.875,684,333,213bytes older repository history, staged archive scope/capacity, detached Twitch original and other previously stated limits remain open. Only ROOTCA/CA/TWITCH have current isolated OS boot observations; other boots/authenticated applications remain limited.

Nine production guests remain off intentionally. Live V28 primary control handoff is still pending; owner step was already requested, so do not repeat it unchanged. Verify LOCAL execution host/tools/GitHub/surviving scheduler before stopping ChatGPT01. The separate isolated UTIL force/RAM approval remains unanswered; no force/resize/reset/repeated BMR occurred. All source/F:/legacy/Blue-Boi originals and test/snapshot dependencies remain preserved. No host reboot, VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move. MigrationReady=false; no overall ETA, complete-recoverability or vulnerability-free claim.

## Current UTIL primary verified; normal shutdown and system-only capture — December25 2026 11:00 UTC

The fresh read-only primary-data pass **completed10:21:58 UTC / EXIT0**: all171 files / **132,321,347,485bytes** had actual SHA256 reads, no unavailable hashes and matching source file/directory metadata before/after. Independent V28 CMS decryption, inner length/hash and comparison against actual F: payload receipts passed10:38:19: **170files matched; one542-byte catalog file differed**. Blank SHA256 fields in the source supplement plan were correctly excluded from the comparison. No132GB duplicate read was needed. Four additional old primary paths remain preserved in the175-file baseline.

Preserved that changed file with fresh inventory/ACL metadata; actual independent decryption, ZIP/member hash and reconstructed-file hash passed10:44:59. A fresh supported Veeam query then confirmed the known nightly schedule disabled and **zero active backup sessions**, without changing jobs or retention. Open SMB handles had no D: write access. **Normally stopped only VeeamCatalogSvc at10:48:38**, retaining its Auto startup mode; no forced stop or other service change. After quiescence, captured all8catalog files /1,414bytes plus the171-file/126-directory inventory, reusing163 actual content-verified baseline files. Independent decryption/reconstruction/hash checks passed **10:51:27**. Evidence: F: UTIL01-current-primary-content-hashes-20261225-1012.cms, UTIL01-current-primary-content-comparison-20261225-1040.json, and **UTIL01-current-primary-20261225-1055.cms /-verified.json**. The final capsule SHA256 is0733630dd06845042176a12ef6ef9c890e738c589b20f459b42a267f66740a90.

A second fresh job query at10:55:06 again found no active sessions/schedule changes. Source readiness at **10:55:24** checked every protected primary file/directory's size, time and ACL, confirmed Catalog stopped and zero open SMB D: write rights, and bound the result to the independent coordinator's unique preflight nonce. Exact source VM/two attached disks/no snapshots/Tools/previous8off and DC01+ChatGPT01 on guards passed.

**UTIL01 shut down normally and was verified off at10:56:05 UTC**, after the preceding eight guests, without force. F: UTIL01-shutdown-20261224.json binds the final source-readiness proof. Coordinator14808/child9748 launched the sole **system-disk plus NVRAM** native capture, child11120, in Current-UTIL01-SYSTEM-SystemOnlyV1-Cold-Native. Actual selected C: transfer was active at10:57:55, **317,178,872bytes** received without an observed error; native lease completion and independent readback remain pending. The original2TiB D: disk remains attached and is explicitly excluded from this native package, with121GiB selected cap and no full-D fallback. Its runtime selective-transfer path is still being validated.

**This is a partial system recovery stage, not a full UTIL VM backup.** Full current verified count stays **8/11**. Source D:, its older875.68GB repository history and staged/aborted archives remain preserved; full independent D: coverage, historical-capacity/scope decisions and granular restore validation remain open. Final primary metadata was checked just before normal shutdown; no post-off full D: read or whole-D recovery claim is made. The system-only scope review explicitly keeps migrationReady/fullVmRecoveryClaimed false. UTIL's monitoring/SMB endpoints being offline is now expected; do not diagnose that planned shutdown as a VPN failure or automatically restart the source.

Nine production guests are now off; **DC01 and ChatGPT01 remain on** for directory/control dependencies. They still need current captures, and ChatGPT01 cannot stop until an independent authenticated V28 control handoff is tested. ROOTCA/CA/TWITCH have current isolated OS boot observations; authenticated applications and other current boots remain limited as previously reported. The isolated UTIL Windows test's force/RAM approval remains unanswered; no such action occurred. All source/F:/legacy/Blue-Boi originals and own snapshot/media dependencies remain preserved. **No host reboot, forced production power, live VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move.** Physical storage, lifecycle/licensing and remaining security findings stay open; no vulnerability-free or overall-finish claim.

## Exchange verified; current Twitch isolated boot passed — December25 2026 10:15 UTC

**Eight of11 current recovery sets now pass independent decryption and whole-file hashes.** EX01 completed at **08:11:30 UTC**, coordinator9280 EXIT0: **five files /19,294,770,607bytes**, including both attached disks and NVRAM plus OVF/manifest. ESXi's native size/checksum checks passed and the lease completed07:56:38. Actual subsequent F: decryption/full hashes passed; a renewed independent session confirmed source off, unchanged configuration/no snapshots and no later power-on events. The normal07:11:31 cutoff is retained. No disk was exported again or plaintext EX disk staged. Exchange OS/application/MAPI recovery tests remain pending.

Integrated **current-ex-cold-plan.json** into Restore-SaveDaWorld.ps1, preserving its preceding version; five receipt mappings and parser passed. New helper SHA256 **dedd57041ee712b6df8d6d26f7d11406613cc4d746829a928e1ca23ff8434b28**. The updated helper actually reconstructed the10,321-byte EX descriptor with matching SHA25668780a3fa3ac323bbac0028f9804d3a5380f18e48fd73744dbca42a920944f99. Evidence: EX01-current-cold-verified.json, EX01-restore-helper-integration-20261225.json and EX01-helper-descriptor-reconstruction-20261225.json on F:.

**TWITCH01's current package was actually reconstructed from independent F:** all four files /11,564,831,759bytes passed the recovery helper at07:44:30, worker16932 EXIT0. Native OVF import produced a separate own VDI and isolated VM144a5c3d-e7b0-401f-a509-5397fe0542b8, all8NICs none, BIOS/IntelAHCI/1CPU/2GiB. All four reconstructed originals were hashed again after import and remained unchanged. At10:06 the actual console showed **Ubuntu26.04.1LTS twitch01 tty1/login prompt**. Normal ACPI shutdown was verified at **10:08:21**, worker10752 EXIT0; no force. Screenshot, boot/normal-off receipts and prior package-proof version are preserved on F:. **Authenticated login, miner state/login and filesystem/application write tests are not established.** This tests the current attached recovery disk; the original detached Twitch disk remains separately unprotected. Earlier baseline test and all originals were preserved. The native importer handled the zero-UUID streamOptimized VMDK; a direct media probe's UUID warning did not establish corruption. An initial wrapper mistook native progress stderr for an error before import; the corrected wrapper captured stdout/stderr safely and completed, with earlier evidence retained.

UTIL D: accounting now identifies **32,984,006,656bytes of VSS allocation on D:** in the independently decrypted source-layout metadata, despite only34,652,160bytes actually used by snapshots. This explains most of the earlier33,126,751,305-byte logical-versus-used gap; residual142,744,649bytes spans different observation times and is not independently classified as user data or filesystem overhead. No snapshot deletion, ACL change or cleanup occurred. F: UTIL01-D-space-reconciliation-20261225-0815.json records the exact verified D: mapping. This is accounting evidence, not full D: backup coverage. Staged archives, older875.68GB repository history and final scope/capacity remain open.

A fresh read-only **171-file /132.3GB current UTIL primary content-hash pass** is running on ChatGPT01, with enrolled credentials only in source memory. It preserves per-file evidence and final encrypted metadata, with no source changes. It is not yet a final data cutoff or independent new/delta backup proof; actual comparison must use the F: payload receipts, since the supplement plan lacks primary-file SHA256 values. Do not interpret preliminary comparison counters as changed-content evidence. No source-heavy duplicate scan was started alongside EX's active native capture; this began after EX finished.

Fresh independent production inventory at **10:13:47 UTC** confirmed **eight guests off** and **DC01,UTIL01,ChatGPT01 on** for dependencies. Current independently verified roles: ROOTCA,CA,TWITCH,APP,SEC,DC02,GAME,EX. Current full recovery still needed for DC01,UTIL01,ChatGPT01. Current isolated boot observations now cover ROOTCA,CA,TWITCH; other current OS/application tests remain open. The isolated UTIL Windows test still lacks sign-in validation; its force-restart/RAM approval remains unanswered and no such action occurred. V28 control handoff is still required before stopping ChatGPT01.

All source/F:/legacy/Blue-Boi originals and own test/snapshot dependencies remain preserved. **No additional production shutdown, host reboot, force, VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move.** Migration readiness remains false, and physical storage, lifecycle/licensing/activation and service vulnerabilities remain open. No overall finish time or vulnerability-free claim.

## GAME current recovery verified; Exchange cold capture running — December 25, 2026, 07:15 UTC

GAME01's retained disk and NVRAM passed actual independent decryption and whole-file hashes at **06:58:34 UTC**; verifier8708 exited0. Finalizer16104 exited0 and published the complete **four-file /180,901,358,976-byte** package at **07:08:53 UTC**, preserving the normal **December24 21:31:05** cutoff. Fresh native checks confirmed the same off source, unchanged configuration, one attached disk, no snapshots and no later power-on events. OVF/manifest were regenerated from native metadata and independently protected; **no disk was exported again**. Original failed-transfer-coordinator evidence remains preserved. F: GAME01-current-cold-verified.json/current-game-cold-plan.json and GAME01-VerificationResume-20261225 hold the proofs. GAME's restored OS/application boot remains pending.

Integrated current-game-cold-plan.json into Restore-SaveDaWorld.ps1, preserving its preceding version. Four receipt mappings and parser passed; the integrated helper actually reconstructed the9,859-byte current GAME descriptor and its SHA256 matched at07:12:31. Helper SHA256 is89aaf23df24e152e98ee3665a1ca35d9ba300f01b21ba7cc65547a0e72086eac. **Seven of11 current recovery sets now pass independent decryption/hash checks**: ROOTCA,CA,TWITCH,APP,SEC,DC02,GAME. Only ROOTCA/CA have current isolated boot observations; authenticated application/certificate tests are not implied.

Launched reviewed EXv3 coordinator **RDC9280 / child12516**, capture child **14372**, after GAME completion/helper validation and exact live preflight. Normal VMware Tools Windows shutdown requested07:10:54 and **EX01 verified off07:11:31**, without forced power. The preceding seven guests were off; DC01,UTIL01,ChatGPT01 stayed online. Both exact EX disks are included. **Sole current producer:** Current-EX01-DeferredV3-Cold-Native /capture-native-encrypted-stream-v3.ps1. Native export was actually transferring at07:12:48,59,338,240bytes on disk0; destination F:~1.021TB free. Source committed60,717,484,792bytes and stream cap61,791,226,616; logical400GiB is not the transfer prediction. Native server checks, descriptor/lease completion and subsequent actual F: decryption/full hashes remain pending. Do not launch a duplicate or count EX as verified. This is a normal shutdown/cold capture, not a new MAPI/mail-delivery health claim.

Read-only bounded UTIL D: file metadata at07:08–07:11 found1,875,047,932,855 logical bytes, versus the earlier1,908,174,684,160 allocated-used figure: **33,126,751,305bytes still unexplained by logical file totals**; System Volume Information was access-denied and no ACL was changed. No file-content/hash pass or allocation/dedup proof was performed. VeeamBackups contains1,742,726,585,241bytes; its nested blue-boi-extra-20261219 contains386,994,970,776bytes, including186,729,025,367 of UTIL staging and **196,582,522,605 in UTIL01-Archives** (age files and an aborted archive are present). Root Installers/Shares total132,321,298,429bytes. IRCache is empty by this enumeration. These additional staged copies/archives help explain the previous365.9GB aggregate discrepancy, but are **not proven disposable or independently covered**. Preserve them. Current primary metadata/ACL delta, Dec19 WSB and encrypted disk/share-layout evidence are retained; current UTIL C/final D cutoff and history/capacity reconciliation remain open. Older875.68GB repository history remains outside selected chains.

Current full captures still outstanding: **EX01(in progress),DC01,UTIL01,ChatGPT01**. Detached original Twitch disk, remaining boot/application tests, explicit history/capacity scope and independent authenticated V28 control handoff remain blockers. The isolated UTIL test force-restart/RAM question is unchanged and unanswered; no force/RAM retry or repeat question occurred. All source/F:/legacy/Blue-Boi originals remain preserved. No host reboot, live VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move. **RAID migration and vulnerability-free claims remain blocked.** Routine patching resumes after recovery/storage prerequisites.

## Finalization stages prepared; isolated-test retry awaits approval — December25 2026 05:25 UTC

GAME's sole retained-stream verifier8708/17096 continues without error: **57,658,015,744disk bytes read back at05:24:34**, of180,901,340,160. GUI19068 is visible and estimates roughly1h35m for this verification phase only. Current verified VM count remains6/11; no new native export or production power change.

Prepared, parser-reviewed and mirrored C/F three unexecuted stages. **finalize-game-existing-native-20261225.ps1** SHA256 **3b894a2e6cac0c991256e92785225798147976c975410e42082a92b067bfc5f4** requires full actual readback proof, regenerates/protects only OVF+manifest, validates source/off/configuration and power-event history, and publishes current GAME package receipts only after all checks. **capture-native-encrypted-stream-v3.ps1** SHA **2419d94fe668d2ae56d5f0cbafa9b97b1161289f861f3c37327c4806b5a58de4** loads corrected modulev3, persists source identity/descriptor/lease completion before readback, disconnects the API for offline verification and renews it for final guards. **start-ex-current-cold-v3-20261225.ps1** SHA **04bda7beb93653d02f8fd302c8d8277614a86fb931d2445518a48ad0cebc36b2** uses the resumed GAME completion/helper gate, corrected WindowsPS5 arrays and v3. Six existing EX baseline receipts matched. Receipt: prepared-next-stages-20261225-0513.json. These stages have **not executed**; do not run the older EX coordinator or v2 capture.

A read-only native descriptor preflight completed05:18:23 (worker10940 EXIT0), with **zero disk-export requests/source changes**. Same GAME source MoRef10 remained off with configuration version2026-12-24T02:40:52.641507Z; CreateDescriptor accepted the retained native keys and returned exactly one disk/two references with the correct180,901,340,160 and8,684byte sizes. Evidence: GAME01-descriptor-preflight-20261225-0518.json; XML remains in private C: control. This validates metadata regeneration, not completion of the pending full disk hash.

Preserved the stalled **isolated UTIL restore test** with snapshot **1dba6e36-52cb-46bc-9e92-e4a7aca836cd**, completed05:15:45 / worker8776 EXIT0. Its1,676,198,791-byte memory state exists; active target/stage differencing children **98a71854-d20b-482c-8df2-62ddb73d1840 / c2457abe-7366-4bfa-865e-5ea8c3443c21** were verified to retain the original63313213/e16f7868 parents. All eight NICs remain none. **Preserve these new snapshot dependencies during any future workspace cleanup.** Initial medium-query machine-readable syntax was unsupported; supported successful queries corrected the evidence before any power action. Evidence: display-rollback-memory-media-0520.json and display snapshot lists. No force stop or graphics/RAM change occurred.

Requested explicit approval to force-restart **only that isolated test copy** while diagnosing boot, first raising test RAM4→12GiB. AGENTS.md requires explicit authorization before force-power-off. Approval remains pending; GAME work continues independently. The guarded retry script **restart-isolated-util-test-with-more-ram-20261225.ps1** (SHA **dc3096d246556f13d250f0296ebde7333e074b72e39bf1a7d5b0a4f4cc0cc7db**) is prepared/parser-reviewed with one exact scoped power/resize/start path and an authorization switch; **not executed**. V28 measured~21GB free physical memory before this proposed retry. C:112.9GB/F:1.021TB free at05:24. Production, physical disk, RAID and datastore gates are unchanged; UTIL baseline sign-in/current system/data cutoff and remaining VM/history/restore limits stay open.

## GAME transfer complete; corrected verification resumed — December25 2026 04:46 UTC

GAME01's full native transfer finished at04:29: **180,901,340,160-byte disk plus8,684-byte NVRAM**. ESXi's native size/checksum comparison passed for both. Original coordinator10936/capture18256 then exited1: the offline verifier selected a32-bit Math.Min overload for a180.9GB length before decrypting the disk. **This was a script arithmetic failure; no current VM recovery proof was published.** All source and completed encrypted chunks remain preserved.

Created **Native-EncryptedStream-v3.ps1**, retaining v2, with the single targeted correction making both Min operands Int64. Windows parser and boundary cases1byte/1GiB/2GiB/180,901,340,160bytes passed. C/F module SHA256 **9e7b719e3ffecb5ae9c91c64604327683067c50bf1e9f197e6bbba53b7a77005**. The first resume7504 stopped at a WindowsPowerShell5 JSON-array wrapping guard before creating its work directory; direct assignment confirmed the exact two manifest entries and fixed that guard. This did not indicate damaged data.

**Sole active verifier: RDC8708 / child17096**, verify-game-existing-native-20261225.ps1, **Current-GAME01-VerifyResume20261225-Cold-Native**. It reads the existing F: encrypted streams only; no new export or shutdown. Original pending receipts/part metadata and error are preserved under **F: GAME01-VerificationResume-20261225/OriginalPendingMetadata**. Actual NVRAM decryption/hash passed at04:40:08. At04:45:36 the disk readback had reached **7,094,730,752bytes**, continuing without error past the former overflow; the whole180.9GB hash remains pending. Source disk SHA256 **12d29ba02b39e45273bb3bf75e126af11aba522576e25abff30244c397cf9120**;169disk chunks plus1NVRAM chunk. Do not restart or duplicate this worker.

After readback passes, **finalization still needs fresh exact source/off/configuration checks and regenerated/protected OVF+manifest metadata**, then complete receipts/current-game-cold-plan.json and Restore helper integration. Original v2 held its generated OVF in memory until after readback, so it was not saved before the error. Use the retained native keys/file names and same powered-off source to regenerate metadata via OvfManager.CreateDescriptor; do not repeat disk export. Current verified VM count remains **6/11**. **Do not launch the previously prepared EX coordinator unchanged:** its old GAME-coordinator completion gate can never pass, it still calls v2, and WindowsPS5 array normalization must be applied before use. A future reviewed capture version must load v3 and persist source identity/descriptor/lease completion before readback.

Upgraded only the existing visible read-only ETA app with a normal window close/relaunch; no backup worker or VM was stopped. **New UI PID19068 / Session2**, original6056 retired normally; prior source retained C/F and upgrade receipt saved. It now recognizes verification as a separate phase with its actual180.9GB total, normalizes VM names, labels UTIL's boot unvalidated and replaces the obsolete overall countdown with Pending. Actual GUI04:45 showed~2h15m remaining readback at21.4MB/s; that estimate excludes final package checks and remaining VMs. Owner closing this new window must still be respected.

UTIL's Dec19 native BMR remains successful/exit0, but isolated Windows sign-in is unvalidated and the one03:06 ACPI request had not powered it off at04:35. No repeat force/reset/restore. Remaining DC01, EX01, ChatGPT01 and current UTIL system/final D reconciliation, other current boot tests, detached original Twitch disk and older-history/capacity scope remain open. All destructive RAID/datastore/cable/host gates stay closed.

## Native UTIL recovery completed; isolated boot pending — December 25, 2026, 02:10 UTC

The existing isolated UTIL01 Windows recovery test completed the native system recovery successfully. At02:05 the console reported both EFI100MB and Windows C: recovered and returned to X:\sources>. The first subsequent guest command was `echo WBADMIN_BMR_EXIT=%ERRORLEVEL%`, which returned **0**. Screenshots **UTIL01-WSB-BMR-native-success.png** and **UTIL01-WSB-BMR-exit.png** and receipt **UTIL01-WSB-BMR-native-complete.json** are retained on SaveDaWorld.

Requested normal WinPE shutdown, verified this exact test VM off with all eight NICs none and the original target/staging UUIDs, ejected only its virtual DVD, selected disk boot and started the same test. Windows boot manager/kernel loaded; the02:09 screen showed the Windows spinner. **A usable Windows sign-in screen and authenticated/application functionality have not yet passed.** Do not rerun sysrecovery or claim full OS recovery. The Dec19 baseline test does not protect production UTIL01's current system or later D: cutoff. Physical F: and both own virtual disks remain intact.

GAME01's sole native encrypted export was still active at02:09, **121,254,277,360bytes** received; no error/final receipt observed. Current independently verified VM count remains **6/11**. Its final export size and independent decryption time remain unknown. The earlier10PM–midnight Eastern readiness window is under reassessment and is not a completion promise; current DC01/EX01/ChatGPT01/UTIL01 captures and remaining restore/history/scope work are still open.

Production shutdown/cutover gates are unchanged. No production restart, host reboot, physical detach, datastore deletion, RAID initialization, firmware flash or cable move. Next: inspect this same isolated first boot, continue the sole GAME producer without duplication, and verify before counting completion.

## UTIL primary refresh preserved — December 25, 2026, 00:15 UTC

A fresh read-only primary-data inventory at00:08 found the same171files/126directories. Of the170 baseline reuse candidates, file size/time/ACL metadata stayed matched; directory ACLs also matched. The same542-byte Veeam catalog index had a newer modification time (22:06 versus07:06). Captured it again with current inventory/ACL metadata into **UTIL01-current-primary-20261225-0010.cms**, preserving the earlier capsule.

Independent V28 verification passed at**00:13:30 UTC**: encrypted transfer byte hash, actual CMS decryption, ZIP length/hash, exact members, changed-file source/content hash and170 original independent receipts. Evidence: **UTIL01-current-primary-20261225-0010-verified.json**. The170 reused files were not freshly content-hashed, and **this is not a final cutoff or a current UTIL system-disk backup**. Native repository history scope remains separate.

At00:05 GAME's full export had received67,424,394,354bytes and the isolated Windows C: recovery was at59percent; both remained active without a new error. Current verified VM sets remain6/11, with all previous shutdown/dependency/destructive-cutover gates unchanged. The live display was refreshed from these observations.

## Workspace cleared; native Windows restore running — December 24, 2026, 21:55 UTC

The seven-file temporary cleanup **completed21:46:14 UTC**, worker19368 EXIT0: **54,757,450,243bytes** of own verified SEC/DC02 raw staging, two failed regenerated clones and three generated/decoded selftest files were removed. Fresh hashes matched the independent receipts/generated source; exact path/time/size/exclusive-open and six VM/snapshot reference checks passed. Only the two unused failed clone media were unregistered. C: free110.73→169.35GB also reflects release of the resumed test's saved-state file. **All F:/source/legacy/Blue-Boi originals, compact VDIs, current metadata and populated WSB staging remain intact.** Evidence: workspace-cleanup-2135.json. Rehydrate deleted current raw disks from F: if needed; do not rerun completed copiers/selftests against their old paths.

Resumed the **existing isolated UTIL test**, UUID46dabde7-1218-4e89-badc-860af1c48e32, all eight NICs none,1CPU/4GB/EFI. Source UTIL firmware was independently checked as EFI with a120GiB system disk. The test has only its own128GiB target,64GiB staging disk and official recovery ISO; source optical remains empty. DiskPart showed the own target online/raw/no volumes; wbadmin could not identify that uninitialized disk. Converted **only that empty virtual target** to GPT. Native wbadmin then identified target0 **c1118b46-f936-4051-8f4d-3c499c4873c6**,128GB/0used, and stage1 **17f20b5b-9512-4f89-8c4b-24f97f542a4f**,W:64GB/50.76GBused. Screenshots target-detail-before-bmr-2144 and native-disks-after-target-gpt-2148 preserve this.

Measured C:169,351,012,352free passed the conservative **162,135,015,424-byte** peak requirement (full128GiB target +20GiB existing native-capture metadata/operation reserve +3GiB processing). F: UTIL01-WSB-BMR-resource-preflight.json records the gate.

**Native wbadmin system recovery is now running**, requested inside that existing test at21:49 with exact returned version **12/19/2026-23:21**, backupTarget W:, machine SKYGRID-UTIL01, restoreAllVolumes/recreateDisks, and the staging GUID **explicitly excluded**. Native output accepted the December19 backup and confirmed disks recreated and **EFI100MB recovery successfully completed**. At21:54 it was copying Windows C: at1percent; target writes990,328,320bytes and staging reads876,725,248 confirm ongoing work. Evidence: UTIL01-WSB-BMR-request.json, bmr-progress-2154.png and bmr-stats-2154.txt. **No complete system recovery or restored OS boot has passed yet. Do not type into/restart the busy recovery command.** This tests the December19 baseline; production UTIL's newer system/current-primary cutoff remains open.

The live ETA window now correctly shows **Restore running**; its state was changed only after observed native acceptance. GAME's sole producer is coordinator10936/child13104/capture18256, Current-GAME01-DeferredV2-Cold-Native. At21:54:03 it had received9,169,240,306bytes. It still needs native manifest/descriptor/lease completion and actual subsequent F: decryption/full hashes; do not count a seventh current set. The earlier overall planning window remains provisional because the final export size and later verification are not yet known.

Current independently verified count remains6/11. Production OFF ROOTCA, CA, TWITCH, APP, SEC, DC02, GAME; DC01, UTIL, ChatGPT and EX remain online for dependencies. No host reboot, forced production power, physical datastore deletion, RAID initialization, firmware flash or cable move. Remaining current captures, detached original Twitch data, older-history/capacity scope and restore limits keep the destructive gate closed.

## DC02 verified; GAME final cutoff and full capture — December 24, 2026, 21:38 UTC

**DC02's current recovery set passed at21:14:27 UTC:** four native files / **13,507,165,507 bytes**, preserving the18:47:11 graceful cutoff. Actual independent F: decryption and whole-file hashes passed; source remained off/configuration unchanged. Worker15472 exited0. Four F: receipts match the current plan; added current-dc02-cold-plan.json to Restore-SaveDaWorld.ps1, preserving its preceding version. Current-set OS boot is still pending. **Six current recovery sets are independently verified** (ROOTCA, CA, TWITCH, APP, SEC, DC02); all eleven older baseline roles remain separately verified.

Both Minecraft servers logged **Saved the game at21:26:19 UTC**, followed by normal stop requests at21:26:54. ATM exited0 at21:26:59.212; BRC exited0 at21:26:54.550, neither OOM-killed nor paused. Normal shutdown/save-world events were observed, not inferred from accepted API requests. Fresh21:27:55 proof is on local/F GAME01-final-world-stop.json. The configured panel HTTPS Wings URL timed out; the existing Wings listener is HTTP on local8080 with TLS disabled. Used the already-authenticated client with a caller-only127.0.0.1 base URL; both GETs200, commands204 and normal stop202. No persistent configuration, DNS, firewall or public-route changes.

**GAME01 gracefully shut down and was verified off at21:31:05 UTC**, after confirming the preceding six guests off and DC01/UTIL/ChatGPT online. F: GAME01-shutdown-20261224.json binds the world-stop proof hash. Coordinator **RDC10936** / start-game-current-cold.ps1 now runs the single version2 native encrypted capture in **Current-GAME01-DeferredV2-Cold-Native**. Preflight source committed203,488,662,941bytes, native cap204,562,404,765, logical200GiB, F:1,202,582,454,272free. At21:36:29 it had received1,876,075,002bytes. Source stays off; there is no plaintext disk staged on C: or F:. Actual native server manifest/descriptor validation, lease completion and subsequent independent F: decryption/full hashes remain pending. **Do not count GAME as a verified current recovery set yet.**

| Role | Current protected state / remaining work |
| --- | --- |
| ROOTCA, CA | Current independent copies plus isolated OS boot passed; production off |
| TWITCH, APP, SEC, DC02 | Current independent decryption/full hashes passed; current OS/application boots pending; production off |
| GAME | Final world saves and clean exits observed; OS off21:31; full current capture in progress |
| DC01, EX01, ChatGPT01 | Current full captures still open; kept online for dependencies; EX last reported APIPA |
| UTIL01 | Older WSB staging/catalog passed; current system/final primary reconciliation and older-history scope open |

Preparing workspace for the existing isolated UTIL restore test. A preflight identified exactly seven own temporary files / **54,757,450,243bytes**: independently protected SEC/DC02 raw staging disks, two failed regenerated DC02 clones and three generated/decoded selftest files. All F: proofs, exact owned paths/sizes/times, exclusive-open and six registered VM/snapshot-reference checks passed. Actual cleanup worker **RDC19368** rechecks hashes before deletion/unregistering only the two unused failed media; **completion has not yet been observed**. Preserve every source/F/legacy/Blue-Boi original, compact DC02/Twitch VDIs, saved tests and populated WSB staging disk. Evidence: workspace-cleanup-2135-plan.json; inspect final/progress/error receipts before further cleanup.

Requested resume of the **existing** isolated WinPE VM (worker14872), after checking its saved identity, all eight NICs none, own target/stage UUIDs, official ISO and source optical empty. No recovery command has been issued. After cleanup completes, require measured C: peak budget (full128GiB target +20GiB metadata/operation reserve +3GiB processing), then re-read native marker/catalog/disks. Explicitly exclude staging GUID17f20b5b-9512-4f89-8c4b-24f97f542a4f and identify/online only the own blank target before system recovery. The current target was last offline. **Actual bare-metal recovery/OS boot remains pending.**

Production OFF now ROOTCA, CA, TWITCH, APP, SEC, DC02 and GAME; DC01, UTIL, ChatGPT and EX remain needed online. Detached original Twitch data, approximately876GB of older repository history/capacity, remaining current cutoffs and stated restore limits still block destructive cutover. No forced power, host reboot, datastore deletion, RAID initialization, firmware flash or cable move. The planning ETA remains an estimate.

## Staged DC02 advancing; deferred readback route prepared — December 24, 2026, 20:33 UTC

DC02's sole active producer remains **RDC15472 / child18244**, native-dc02-current-staged.ps1, **Current-DC02-Staged2024-Cold-Native**. Preflight20:27:03 required45,818,676,722bytes of C: workspace/reserves with124,255,641,600free; source cap30,819,753,970bytes. At20:30:28 the native disk export had received1,552,343,448bytes. Original graceful cutoff18:47:11 is retained. **No new verified current DC02 set yet**, and both earlier interrupted encrypted attempts remain preserved. No duplicate producer or additional production shutdown.

Prepared a separate candidate **Native-EncryptedStream-v2.ps1 / capture-native-encrypted-stream-v2.ps1** for large disks that cannot fit C: staging. It keeps native HTTPS transfer continuous into standard encrypted chunks, compares native server manifest/size and descriptor/source state, completes the native lease, and then performs actual independent encrypted-payload decryption/chunk/full hashes. Pending payloads are explicitly unverified until that final readback passes. It retains the bounded nondecreasing progress handler and uses a process-only connection allowance16. The earlier inline-readback controller is unchanged and should not be retried again without review.

A focused test on the existing generated1,073,807,361-byte source passed at**20:30:37 UTC**: two standard chunks, pending state before verification, actual later independent decryption and full SHA256 equality. Evidence: **native-stream-deferred-selftest.json**; worker14128 EXIT0, parser checks20240 passed. **No actual native ESXi capture has run through version2, so live API interoperability remains unverified.** This preparation did not touch production VM power or data. Continue the already-running staged DC02 capture; do not switch or duplicate it to test version2.

Local **resume-20261224/game-request-graceful-stop.php** is prepared only, not executed. It validates the two known server identities, requests save-all flush and normal Pelican stops, and suppresses exception details that could contain credentials. A successful request alone must not be treated as confirmed container exit; inspect actual stopped state and preserve final cutoff before graceful GAME OS shutdown. Wait for the preceding independent recovery to pass.

Current independent count remains5/11. Windows actual system recovery/boot, other current VM cutoffs, detached Twitch original and older-history/capacity limits remain open. Keep source/dependent directory and management available. No forced power, host reboot, datastore deletion, RAID initialization, firmware flash or cable move. The planning ETA remains an estimate.

## DC02 timeout; switched to established staging method — December 24, 2026, 20:26 UTC

The encrypted-stream retry **RDC10844 finished EXIT1 at20:23:28 UTC**. Its progress call at24percent waited five minutes and failed with a request-channel send timeout. A separate authenticated native query at20:23:46 confirmed **VirtualMachine.exportVm = error / vim.fault.Timedout**, with source DC02 still powered off. Management HTTPS responded200 from both ChatGPT and V28 (0.03s/0.24s); those observations do not establish the exact export-channel cause. No new physical-storage failure is established by this timeout.

The retry received7,516,192,768bytes and stopped during an encrypted chunk readback. Its partial set and the first13.5GB attempt remain preserved; neither has completed native package validation. **DC02 is still not a verified current recovery set.** Do not restart either old stream worker or the old coordinator.

Started **one staged DC02 capture, RDC15472**, at20:25 UTC, using **native-dc02-current-staged.ps1** and new work **Current-DC02-Staged2024-Cold-Native**. It uses the same native-to-protected-C staging, followed by established independent F: encryption/decryption/full hashes, that completed the other roles. The measured committed footprint (~29.7GB) fits C: with the existing staging and operating reserves. The script passed parsing, contains no guest shutdown operation, retains the original18:47:11 graceful-off proof, checks prior five guests off and DC01/UTIL/ChatGPT online, and rejects concurrent native export tasks. Process-only HTTP connection allowance is16. Final success remains pending; inspect live state before retrying.

The existing stream adapter's interleaved transfer/readback path is **not yet a dependable live route for large GAME data**. Keep it out of new production captures until its timeout behavior is resolved and actual native interoperability passes. A potential correction is to keep native transfer continuous and do independent encrypted-payload readback after native manifest/descriptor and lease completion; that change has not been implemented. Do not simply repeat the timed-out worker or increase the timeout without investigating.

The verified current count remains5/11. DC02 and the prior five production guests stay off; the remaining five guests remain needed. Actual Windows bare-metal recovery, other current cutoffs, detached original Twitch data and older-history/capacity scope remain open. No forced power, host reboot, deletion, RAID initialization, firmware flash or cable move occurred. Keep the destructive gate closed.

## DC02 export handler corrected; retry running — December 24, 2026, 19:55 UTC

The first direct encrypted DC02 export stopped at **19:25:02 UTC** with ESXi's `HttpNfcLeaseProgress` fault, **"A specified parameter was not correct: percent"**. Its complete disk input stream was **13,506,884,608 bytes in13chunks**, and actual F: decryption/whole-file hashes passed; however, native server manifest validation and package metadata were not completed. **This attempt is not a verified current DC02 recovery set.** All source data, its encrypted chunks and private receipts are preserved. There is no evidence here of another disk fault.

The handler reset progress to zero at each file boundary. Replaced that behavior with one explicitly typed, bounded, nondecreasing progress function and added private last-request/last-accepted diagnostics. A focused check passed range limits, file-boundary regression prevention and rejection of invalid arithmetic at19:53:52 UTC (native-progress-handler-test.json). The earlier controller was retained. The exact failing call was not logged by the first version, so the file-boundary reset is a suspected cause; **the correction still requires live native completion**.

Started **one retry, RDC10844**, at19:54 UTC using `capture-native-encrypted-stream.ps1 -Role DC02 -PreviousRole SEC01 -AttemptTag Retry1955`. New work is **Current-DC02-Retry1955-Cold-Native**, with unique encrypted payload names; the original failed work/payload is untouched. The retry requires the same recorded graceful-off source identity, SEC's completed proof and baseline integrity, and performs all source/native manifest/decryption/hash guards again. It does not initiate another production shutdown. Do not restart the old coordinator16644 or its failed child7976.

Production DC02 remains off from18:47:11; DC01, UTIL01, ChatGPT01, GAME01 and EX01 remain needed online. The verified current count remains **5/11**. Other current captures, final cutoffs, Windows actual restore, detached original Twitch data and older-history/capacity scope remain open. No forced power, host reboot, datastore deletion, RAID initialization, flash or cable move. The ETA window reflects the active work; the10PM–midnight Eastern overall window is still a planning estimate.

## SEC verified; DC02 recovery started — December 24, 2026, 18:48 UTC

SEC01's current independent recovery set passed at **18:34:33 UTC**: four native files / **12,860,608,229 bytes**, cutoff **18:09:21 UTC**, actual SaveDaWorld decryption and whole-file hash checks. Source configuration stayed unchanged and production remains off. Current SEC OS/application boot remains pending. Evidence: SEC01-current-cold-verified.json and current-sec-cold-plan.json. Added SEC's plan to Restore-SaveDaWorld.ps1, retaining the preceding helper. Worker RDC13656 exited0; do not restart it.

**Five current sets are independently verified**: ROOTCA, CA, TWITCH, APP and SEC. All eleven older baseline roles remain separately verified. The visible V28 ETA window (PID6056) correctly reports5/11 and passed SEC checks; it remains read-only.

Started **one DC02 coordinator, RDC16644 at18:45 UTC**, private queue-dc02-current-stream.ps1. Its dependency gate passed: SEC recovery complete, baseline DC02 receipts, and fresh18:36 AD inbound replication observations for both DCs (Domain/Configuration/Schema, zero failures/stale rows). It keeps DC01, UTIL01 and ChatGPT01 available, verifies preceding five guests off, and permits only graceful DC02 shutdown before its cold capture. DC02 was gracefully shut down and **verified off at18:47:11 UTC**, without forced power; DC01 stayed online. Its direct encrypted native capture was running at18:48:57 UTC (235,999,420 bytes received); **the current DC02 backup is not yet verified**. Inspect DC02-Stream-Coordinator-20261224 and Current-DC02-Cold-Native before any retry. No duplicate workers.

Prepared a direct encrypted native export route because a large GAME export can exceed C: scratch capacity. The standard one-GiB chunk adapter passed a **1,073,807,361-byte, two-chunk** functional test, actual independent decryption/full hashes, and a full roundtrip through the existing restore helper at18:30. Synthetic native-manifest matching and wrong-checksum rejection passed. Evidence: native-stream-adapter-selftest.json. Its initial inventory timestamp omission was corrected in the finishing test; it was not a production backup failure. **Actual native API interoperability remains pending the DC02 capture.** No complete raw disk is staged by this route. Final success requires native server size/checksum comparison, all attached disks, unchanged/off source, and normal HTTPS validation.

The isolated UTIL image test remains saved: staging/catalog passed, actual bare-metal recovery/OS boot pending. GAME/final worlds, DC01/DC02, EX's two disks, ChatGPT, UTIL's current system/final primary reconciliation, detached original Twitch payload and approximately876GB of older repository history remain open. Preserve source and recovery originals. No host reboot, forced production power, firmware flash, datastore deletion, RAID initialization or cable move occurred. The migration gate remains closed.

# Comprehensive SkyGrid patching — current through 24 December 2026

**Status: IN PROGRESS.** Latest verified checkpoint: 24 December 2026. This report covers SkyGrid-managed systems including ESXI01 and does not certify zero vulnerabilities.




## APP verified; SEC capture active; Windows catalog validated — December 24, 2026, 18:20 UTC

**APP01's current independent copy passed at 16:13:17 UTC:** four native files / **43,428,694,208 bytes**, cutoff 14:46:36 UTC, actual F: decryption and whole-file hashes. Source configuration was unchanged and production remains off. F: APP01-current-cold-verified.json and current-app-cold-plan.json record this. Added the APP plan to Restore-SaveDaWorld.ps1 and retained its preceding version. Current APP OS/application restore has not been tested. Four current recovery sets are now independently verified: ROOTCA, CA, TWITCH and APP; the eleven-role December 19–20 baseline remains separately verified.

**SEC01 gracefully shut down and was verified off at 18:09:21 UTC**, after checking the prior four guests off and APP's copy complete. Active worker **RDC 13656**, native-sec-current-backup.ps1, uses Current-SEC01-Cold-Native. At 18:16:44 UTC it had received 9,409,383,066 bytes. It is not a verified current SEC recovery set yet. Preflight cap 97,419,701,486 bytes (live committed footprint plus 1 GiB), required C: 112,418,624,238 bytes with existing staging/reserves, available C: 144,217,264,128 bytes; F: 1,252,302,782,464 bytes free. Native manifest digests are reused for inventory to avoid a duplicate full staging read; independent encrypted-payload decryption/hash verification remains mandatory. No snapshots or source job/retention changes were introduced.

**UTIL01's twenty-file staging and native catalog checks passed**, with the actual guest marker confirming 54,407,513,518 bytes copied using COPY /V and expected lengths. Native wbadmin lists version **12/19/2026-23:21**, snapshot **2617c0a3-f0d6-475c-85ad-477dfe7a547b**, and capability to recover volumes, files, applications and bare metal. Native display time zone is Pacific; preserve the exact returned version identifier. Staging disk 1 is the own 64 GiB W: disk with GUID **17f20b5b-9512-4f89-8c4b-24f97f542a4f**. The own 128 GiB target disk remains offline. **No system recovery command or restored OS boot has passed.** Evidence: UTIL01-WSB-staging-catalog-test.json, source marker/catalog screenshots and stage-plan.json.

Detached only the test's source optical E: (SATA3 emptydrive verified), leaving the physical F: drive/official D: ISO and populated W: staging disk intact. At 16:20 UTC removed twenty exact regenerated source-image files and the independently protected APP staging VMDK: **97,836,189,102 bytes**. All independent F: receipts, image staging/catalog proofs, exact paths/sizes and disk-registry guards passed. C: free space rose 46.38→144.22 GB. Native APP metadata, all F: files, source VMs/repository and all legacy C:/Blue-Boi data were retained. Evidence: temporary-staging-cleanup-20261224-1620.json. Rehydrate APP payload/WSB source Media from F: if needed; don't reuse empty source mappings.

Saved the existing isolated WinPE test at 18:11:58 UTC to release idle RAM and preserve its session while current recovery copies use workspace. Evidence: UTIL01-WSB-test-saved.json. Its eight NICs remain none, source optical empty, both own VDIs retained. Resume this existing test for a capacity-checked native recovery; use fresh target identification and explicitly exclude the staging GUID. Do not start a full target restore concurrently with a native capture unless their combined peak workspace and reserve fit.

At 18:13 UTC, ROOTCA01, CA01, TWITCH01, APP01 and SEC01 were off. GAME01, ChatGPT01, UTIL01, DC01, DC02 and EX01 remained on with ToolsOK; EX still reported APIPA. The owner's ETA display remains running (UI PID 6056, parent RDC 5812), follows SEC and shows Windows staging complete with actual OS recovery pending. No host reboot, array creation, firmware flash, datastore deletion or cable move has occurred.

Keep the destructive gate closed. Current GAME/final-world cutoff, both DCs, EX's two disks, ChatGPT, UTIL C:/system and final primary reconciliation remain open; SEC is active. The detached original Twitch payload and approximately 876 GB of older repository history still need separate accounting/preservation. GAME's large committed footprint needs a capacity-specific capture route; don't blindly exceed C: staging or duplicate provisioned UTIL D:. Use bounded current-data capture work, not new source-writing backup jobs or repeated passed tests. Keep directory/source management available until dependencies finish, and prepare V28 independent control before shutting ChatGPT down.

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

## Minecraft archive tests passed; domain recovery remains in progress — December 24, 2026

The current ATM10 and BRC archives passed full archive reads and primary world metadata checks at 08:37 UTC. The configuration archive passed its SQLite header check and matches the source database that passed integrity_check. All three files match the independently decrypted SaveDaWorld payloads. This is not a Minecraft server boot test or final data cutoff.

The current ROOTCA01 cold export also completed reconstruction, native import, isolated OS boot and verified graceful test power-off. DC02's full native extraction passed; its isolated Windows boot remains under observation after correcting the test platform's EFI/display settings. All production guests remain in their prior power states: ten on, ROOTCA01 intentionally off. Current Exchange still reports its APIPA address.

At 08:50 UTC, 46 of 48 core-chain files / 451.89 GB had verified receipts; supplemental recovery is still pending. The migration gate remains closed while copying, remaining recovery tests and newer domain/system state preservation continue. Do not move cables or initialize drives yet. [Recovery details](2026-12-24-raid5-migration.md)

## SaveDaWorld copies resumed; newer world data protected — December 24, 2026

The original transfer recovered from an unexpected UTIL01 crash. At 08:25 UTC, at least 48 original files / 446.49 GB had complete verified receipts; the 246-file / 670.3 GB baseline is still incomplete. All 198 supplemental source files now pass read-access preflight. Do not restart obsolete copy workers or treat the old 04:05 incomplete marker as current failure.

Both Minecraft application archives and a consistent Panel/configuration archive are independently encrypted, decrypted and hash-verified on SaveDaWorld. Current UTIL01 primary-file differences and ACL metadata are also encrypted and verified, with the unchanged-file reuse limitation recorded. Current ROOTCA01 cold export passed reconstruction/import and isolated OS boot. TWITCH01 passed a fresh full extraction, isolated console boot and graceful test shutdown; DC02 full extraction passed and its boot test is being prepared. These results do not establish complete current domain recovery.

**Do not delete or initialize the datastore.** Current AD/Exchange/other VM system state, final data cutoff, broader restore tests and UTIL01 bare-metal recovery remain open. Older repository history beyond the selected chains is not yet copied. Exchange has a confirmed address conflict; the original storage I/O faults remain unresolved. Production VM shutdown has not started. Native Veeam scheduling remains paused during this work. See [the current migration checkpoint](2026-12-24-raid5-migration.md) for exact processes, evidence, scope and remaining work.

## SaveDaWorld recovery and RAID 5 preparation — December 24, 2026

The owner supplied V28CM02's SaveDaWorld F: drive and authorized backup validation followed by sequential graceful shutdown of every VM for migration to the installed MegaRAID 9341-8i. The owner explicitly requires preservation of changes after December 20 before datastore deletion. The existing recovery points are December 19–20 and are copying independently; they do not satisfy the current-data requirement by themselves.

The copy plan covers all 11 VM roles in 246 files / 670.3 GB, with chunk decryption and integrity checks. At 03:53 UTC, 18 files / 66.6 GB had passed; the transfer remains in progress. Today's ESXi configuration export and independent V28 management login passed actual verification. TWITCH01's reconstructed chain matched its source hashes and enumerated correctly; full extraction and broader restore tests remain pending. The nightly Veeam schedule was paused while idle to prevent overlap. Re-enable after recovery and repository validation.

ESXi booted independently at 02:39:41 UTC. Current kernel storage timeouts and faults on two original datastore paths remain unresolved. The hardware RAID controller is recognized by lsi_mr3 but currently has no drives attached. No VM was shut down by this work, no datastore was deleted and no array initialized. Preserve the Samsung boot SSD, both TWITCH01 disks and all Blue-Boi recovery material. Read [the current recovery and migration runbook](2026-12-24-raid5-migration.md) before acting; it supersedes earlier RAID 10/onboard-trial assumptions for the owner's selected RAID 5 migration.

## TWITCH01 restore completed in isolation, production blocked by VMFS I/O — December 20, 2026, 23:30 UTC

- The owner authorized restoration to the existing VMware `DATASTORE`. Veeam restored the December 20 point to a new thin-provisioned 24 GiB disk on ESXI01. Session `f1eb1492-c457-4350-a312-d4a7163499e7` ended successfully at 23:17 UTC. The recovered guest booted with the NIC disconnected, passed a root write, sync and readback, matched both live miner data-folder inventories, started both healthy Docker containers, and returned HTTP 200 locally on ports 8080 and 8081.
- The original guest finished a graceful shutdown at 23:24 UTC after waiting for a Wazuh process. Attached the tested disk `[DATASTORE] TWITCH01-Recovery-20261220/TWITCH01-Recovery-20261220.vmdk` to the original TWITCH01 VM at SCSI 0:0 and verified the explicit boot entry. The original VM’s ID and NIC addressing were retained. The original disk `[DATASTORE] TWITCH01/TWITCH01.vmdk` was detached and preserved. The isolated staging VM is off, with its disk detached and NIC disconnected. The staging directory now holds the production disk. Do not remove that directory or issue delete-from-disk against the staging VM. The exact prior mapping is recorded on ChatGPT01 under `C:\ProgramData\SkyGrid\Maintenance\TWITCH01-DiskCutover-20261220.json`.
- **Production validation failed.** TWITCH01 powered on from the restored disk, then VMware Tools became unresponsive and application checks did not confirm restored service or writable root. Public authentication redirects still respond and do not establish backend health. An approved test restore on the same datastore does not guarantee that the production guest remains writable.
- **Additional storage fault.** ESXi recorded failed WRITE commands and repeated VMFS sync timeouts between 23:27 and 23:29 UTC against Intel SSD `PHYM816200CQ1P9DGN`, path `vmhba0:C0:T3:L0`. Its current-boot counters rose from 5/3/0 to 6/3/1 failed commands/reads/writes. The previously identified Intel SSD `PHYM816201EH1P9DGN` remained at 4/2/0. These are two members of the same four-extent VMFS datastore. The cause could be the drive or its storage path. Other VMs still reported powered on, with intermittent VMware Tools status on UTIL01 and DC01. End-to-end domain service impact remains unverified.
- **Hold further restores and disruptive shared-storage work.** Keep the independent Blue-Boi recovery copy and original disk intact. Recovery requires a healthy storage target or verified resolution of the datastore errors. Check current service availability before maintenance, avoid repeat writes to this datastore, and reassess nightly backup load before it runs. If reverting the disk mapping after storage is stable, shut down TWITCH01 gracefully and reattach the original disk at SCSI 0:0 using the verified rollback record. The original filesystem was read-only, so reattaching it is a rollback of the mapping and does not repair the incident. [Veeam alternate-location restore](https://helpcenter.veeam.com/docs/vbr/powershell/start-vbrrestorevm.html) · [Broadcom spanned-datastore incident guidance](https://knowledge.broadcom.com/external/article/323044)

## TWITCH01 recovery copy verified writable — December 20, 2026, 23:03 UTC

- **Live ESXi VM.** TWITCH01 still reports `emergency_ro` on the root EXT4 filesystem. Its boot log records an unreadable inode-table block, an aborted journal and a read-only remount. Docker and both HTTP backends answered, while Wazuh and filesystem-dependent maintenance units were failed. Its only VMDK is on the four-extent `DATASTORE`. The failed-command/read/write counters on Intel SSD `PHYM816201EH1P9DGN` remained 4/2/0 for this boot during preflight. ESXi has no separate VM datastore.
- **Independent recovery.** Reconnected to Blue-Boi and confirmed that the December 20 TWITCH01 restore point had booted in VirtualBox with all NICs disabled. Made a separate 24 GiB working copy of its extracted disk on Blue-Boi D:. On the working copy only, both identified EXT4 partitions passed offline `e2fsck` with exit 0. A root write, sync and readback passed, followed by another clean offline root check. The two miner data directories matched the live guest by filename and SHA-256 content checks. This test did not verify miner account login, running jobs or all guest files. The working disk and verification log are in `D:\SkyGrid-Recovery\TWITCH01-filesystem-check-20261220`. The original backup chain and earlier console restore were preserved. [Ubuntu e2fsck reference](https://manpages.ubuntu.com/manpages/jammy/man8/e2fsck.8.html)
- **Production decision.** The owner chose to keep TWITCH01 on ESXi until healthy datastore capacity is available. There was no guest restart, forced remount, production filesystem repair or network cutover. Once a healthy datastore is available, validate it and restore TWITCH01 in isolation. Recheck the files changed since the backup and ensure only one guest can claim the production address. Verify root writes, both miner services and Wazuh after the controlled cutover.

## Domain sweep and service repairs — December 20, 2026, 22:26 UTC

### Changes verified in production

- **CA01 startup.** ESXi now starts the issuing CA at order 10, after the configured domain startup sequence. Its policy uses guest shutdown with a 120-second stop allowance and inherits the host startup delay and heartbeat behavior. The prior nine entries and defaults matched the pre-change inventory. The issuing CA’s HTTPS health check passed and nginx and Step CA were running. ROOTCA01 remains intentionally offline. To roll back, remove only the CA01 entry with the incremental autostart API using `StartAction='none'` and `StopAction='none'`. [Broadcom autostart API](https://developer.broadcom.com/xapis/vsphere-web-services-api/latest/vim.host.AutoStartManager.html)
- **SEC01 patch scheduler.** The Linux patch playbook at `/opt/skygrid-security/patch-linux-security.yml` now reads the root mount flags before attempting package writes and defers only the guest whose root reports `ro` or `emergency_ro`. Ansible syntax and targeted check-mode runs passed. TWITCH01 deferred with zero task failures, and writable APP01 passed the check. The installed file’s SHA-256 is `f688078c24fcd9501713acdfd0c5f77b25a87b92dc0f3d1fbc0f4ead8c0cb659`. Rollback source is `/opt/skygrid-security/patch-linux-security.before-readonly-guard-20261220.yml` with SHA-256 `580f9eb22a549cb9b0b0bfee9039ea817187a83070ad803f78579e940a39c025`. The scheduler remains active, with its next regular run on December 27. Verification covered the new guard and did not install packages. [Ansible host deferral](https://docs.ansible.com/projects/ansible/latest/collections/ansible/builtin/meta_module.html)

### Service checks

- **Active Directory.** DC01 and DC02 reported zero replication failures, with DNS, NTDS, Netlogon, DFSR, SYSVOL and NETLOGON available. Both recorded three startup Group Policy 1058 errors on the private TLS CA trust GPO. Periodic computer policy succeeded on both at 22:20–22:21 UTC. AD and SYSVOL both reported computer version 5 and identical policy file hashes. The Windows guests checked had real-time Defender protection and no pending restart.
- **Exchange and web.** Exchange had a mounted database, a successful authenticated MAPI test and an empty transport queue. IIS and the tunnel were running. Mail, the portal, Git and the documented Nextcloud route responded. `files.skygridlab.com` timed out separately from the working Nextcloud route at `drive.skygridlab.com`. Its intended use should be confirmed before any route change.
- **Applications and monitoring.** APP01’s application containers and GAME01’s panel dependencies were running. Both Minecraft instances answered on the LAN and via EDGE. SEC01’s Wazuh manager, indexer, dashboard and Filebeat were active. CA01 and required application guests passed service checks. Ten required VMs were powered on with VMware Tools and guest operations ready.
- **Backup execution.** The native Veeam job succeeded for all eight covered VMs at 07:27:57 UTC. The next job is December 21 at 07:00 UTC. The signed executables running as Veeam Backup and Mount services were both version `12.3.2.4934`. The Blue-Boi agent was offline during the sweep. The earlier independent 11-VM recovery inventory, checksum evidence, isolated console boots for DC02 and TWITCH01, and the tested host configuration export remain the last verified evidence.

### Open faults and patch work

- **ESXi and TWITCH01 storage.** The Intel SSD `PHYM816201EH1P9DGN` recorded four failed commands, including two failed reads and zero failed writes, in the current boot epoch. These are separate from the previous boot’s 41 failed commands. The four physical SSDs still serve the datastore through `vmw_ahci`. TWITCH01 reports the EXT4 emergency read-only flag. Docker and both miner backends respond again, but their application checks returned login required or initialization in progress. The Wazuh service and log collector remain failed despite recent agent heartbeats. Package maintenance and log rotation remain impaired. Keep the affected filesystem protected and avoid heavy I/O on the datastore. Recheck independent backups and plan storage repair and a validated TWITCH01 recovery before cutover.
- **Exchange recovery and Windows update.** The December 20 backup had VSS freeze disabled for DC01, DC02 and EX01. The last Exchange application full was October 9. Verify AD-aware and Exchange-consistent recovery before a disruptive storage change. EX01 is on Windows build `20348.5870`, below the December fix build `20348.6016` for the two flagged OS CVEs. Apply the current supported cumulative update in a protected maintenance window after recovery readiness is verified. [Microsoft December Server 2022 update](https://support.microsoft.com/en-gb/servicing/os/windows-server/2026/12/kb5133464-windows-server-2022-security-update)
- **UTIL01 capacity.** D: has 290.8 GB free, or 13.2%. The duplicate temporary VolumeD staging folder accounts for about 123 GiB. The independent encrypted archive previously passed decryption and payload hash checks. Confirm Blue-Boi access and preserved recovery data, then obtain explicit authorization before removing the staging copy.
- **Starlink.** The bridge is active, but its configured dish endpoint timed out through the UniFi gateway. UniFi reported Spectrum as its active WAN with a 1 Gb/s link. Verify the Starlink path before changing the gateway or bridge configuration.
- **Vulnerability review.** Wazuh returned 19,884 raw rows at 22:26 UTC, including 170 critical rows across 26 CVEs. This includes overlapping kernel packages and Exchange language packs. The two Veeam findings use older installer inventory, while the signed running service build exceeds the vendor’s published fixes. The flagged Ubuntu pip packages have vendor fixes under Ubuntu Pro Apps. Confirm applicability and entitlement before installation. Active kernels, remaining Exchange findings and the ESXi upgrade still need a separate maintenance decision based on vendor fixes and healthy recovery storage. [Veeam build and security history](https://www.veeam.com/kb3103) · [Ubuntu pip notice](https://ubuntu.com/security/notices/USN-9294-1)

## ESXi post-reboot service verification — December 20, 2026, 22:10 UTC

ESXI01 booted at 21:39:45 UTC and is connected on 7.0.3 build 24784741. The onboard controller is now enumerated as Wellsburg RAID Controller with the `vmw_ahci` driver. ESXi still mounts the same four Intel SSDs as separate VMFS extents. There is no evidence that an Intel RAID virtual disk replaced the production datastore. This check made no BIOS or storage configuration changes. The affected SSD was at 4 failed commands, 2 failed reads and 0 failed writes in the new boot epoch. The earlier 41/29/10 counts belong to the preceding boot and the storage incident remains open.

TWITCH01 started at 21:46 UTC. Docker and both miner containers are running. Both backend status requests returned HTTP 200 with `Login required` and `Initializing...`. The app is reachable and mining activity is unverified. The guest still recorded EXT4 inode I/O, journal-abort and read-only remount errors in the new boot, and its Wazuh agent remains failed. Hold changes that write to the affected filesystem. The independent TWITCH01 console restore remains available.

CA01 was powered off following the host reboot and has no ESXi autostart entry. With host preflight clear, started only the issuing CA at 22:09:19 UTC and verified Step CA HTTPS health and active Step CA/nginx units. The next EDGE snapshot dropped the CA01 outage alert. ROOTCA01 remains intentionally powered off. Both DCs reported DNS and AD running, with zero replication failures. Exchange's database was mounted, MAPI passed, and its transport queue was empty. Both Minecraft routes returned status.

The native Veeam job is idle and scheduled for December 21 at 07:00 UTC. UTIL01 D: remains at about 13.2% free. The temporary Blue-Boi recovery account reached its configured expiry at 22:09:53 UTC with no active sessions. No extension was made. The RAID trial still requires physical confirmation of blank test disks and boot media, and the verified production VMFS extents and Samsung boot disk remain the rollback path.

## TWITCH01 miner outage verified — December 20, 2026, 17:38 UTC

The live TWITCH01 VM is powered on. The guest's current boot started around 16:00 UTC. The guest recorded EXT4 directory checksum and buffer I/O errors, an aborted journal, and a read-only remount around 16:00:37 UTC. Docker and its socket are failed. Docker's startup log reports that the daemon could not change permissions on its data directory because the filesystem is read-only. Containerd is retrying and Wazuh Agent is failed. Direct connections to both miner backend ports failed. This is an actual miner outage. Earlier reports that both miners were healthy no longer describe the live guest.

ESXI01's affected SATA SSD still reported 41 failed commands, 29 failed reads and 10 failed writes, with the last matching host entry at 16:01:25 UTC. Ten production VMs are powered on. Keep storage-destructive repair, guest filesystem remounts or repair on the active disk, and RAID initialization on hold. The independent TWITCH01 copy from December 20 has already passed an isolated console boot test on Blue-Boi. The DC02 test, verified ESXi configuration bundle and UTIL01 archive validation remain available. A test restore stays isolated from the production network.

UTIL01 D: has 290,841,559,040 bytes free (13.2%). Read-only inventory confirmed that the already packaged temporary primary-data staging folder contains 175 files and 132,321,506,369 bytes. Its corresponding encrypted archive on Blue-Boi passed full decryption and member-hash validation. If cleanup is authorized after checking the final independent record and path, removing only that temporary source staging copy could bring free space to approximately 19.2%. The live primary directories and the native Veeam chains are separate. No files were removed or altered.

The proposed onboard RAID trial is pending spare drives and boot media. Preserve the Samsung boot SSD and all four original VMFS extents for a reversible trial. No BIOS, production power, service, or network settings were changed during this check.

## T5820 hardware RAID cutover preparation — December 20, 2026

**Proposed datastore configuration.** Keep the Precision 5820 SATA controller in AHCI for the Samsung ESXi boot SSD. The board's BIOS RAID for its onboard SATA ports is Intel RSTe. Intel excludes RSTe volumes as ESXi boot devices and datastores. The supported approach is four healthy SATA SSDs in hardware RAID 10, presented as one device to ESXi and formatted VMFS6. The available Dell OEM 9341-8i (0WFN6R) supports RAID 10 in MegaRAID firmware. Its installed firmware and the exact ESXi driver combination are still unverified. Validate both with a spare disk and the 0K0WKF FlexBay breakout before committing the datastore. [Dell controller guide](https://dl.dell.com/manuals/all-products/esuprt_software/esuprt_it_ops_datcentr_mgmt/enterprise-client-solution-resources_white-papers_en-us.pdf#page=11) · [Intel ESXi and RSTe support](https://www.intel.com/content/www/us/en/support/articles/000037947/memory-and-storage/datacenter-storage-solutions.html) · [9341-8i capabilities](https://docs.broadcom.com/doc/12351983#page=2)

At 16:10 UTC ESXi 7.0.3 build 24784741 showed the Intel AHCI and VMD adapters. The live datastore uses four Intel 1.92 TB extents, with 2,427.7 GiB used and no inventory snapshots. The affected serial ending EH1P9DGN rose to 41 failed commands, 29 read failures and 10 write failures. The latest matching vmkernel entry was 16:01:25 UTC. RAID 10 on four 1.92 TB devices provides about 3.84 TB (3,576 GiB) before VMFS overhead. The current occupied footprint fits on paper. The aggregate provisioned footprint is about 3,635 GiB, so preserve thin provisioning where applicable and verify separately restored UTIL01 repository scope and growth headroom before cutover.

**Recovery evidence.** The native ESXi configuration bundle was exported and encrypted to the existing Blue-Boi recovery certificate. Blue-Boi independently decrypted it in memory and matched the source SHA-256. The encrypted archive, verification record and recovery instructions are in `D:\SkyGrid-Recovery\ESXI01-Config-20261220`. The eight December 20 VM backup chains and the three December 19 supplemental VM sets remain verified on Blue-Boi. TWITCH01 completed an isolated restore and console boot earlier today. The isolated DC02 extraction from the December 20 point completed with a 120 GiB disk. The isolated DC02 VM reached the Windows sign-in screen with all eight virtual NICs disabled. Guest ACPI shutdown and power-off were verified at 16:27:46 UTC. The boot evidence is in the restricted Blue-Boi test folder. Domain service recovery and authenticated sign-in remain unverified.

**Domain baseline.** DC01 and DC02 reported zero AD replication failures, both were DNS/global catalog servers and exposed SYSVOL and NETLOGON. All five FSMO roles remained on DC01. Exchange database MailboxDatabase01 was mounted, MAPI connectivity succeeded, Exchange transport showed an empty queue and the Exchange VSS writer was stable. Mail, portal, Git, the documented drive endpoint and both Minecraft game routes responded. A separate files alias timed out. UTIL01 backup services were running and the December 20 native job succeeded for its eight VMs.

**Exchange cutover dependency.** Veeam's December 20 EX01 task log says VSS freeze was disabled. Exchange reports October 9 as its last full application backup and no incremental timestamp. The December 20 VM point exists. Obtain and verify a current application-consistent Exchange recovery point or a controlled cold recovery copy before destructive datastore work. The unstable datastore and recent failed writes weigh against launching a new heavy production backup during preflight.

The December 20 DC01 and DC02 Veeam task logs also show VSS freeze disabled. Both live NTDS writers and the live Exchange writer reported stable. Capture a verified current AD-aware recovery point and an Exchange application-consistent recovery point before retiring the original datastore. The Exchange mailbox database was 247.9 MB and its database/log volume used approximately 2.17 GiB, giving a bounded scope for a targeted backup on verified healthy storage.

**Maintenance sequence**

1. Test that the RAID controller exposes a spare-disk virtual drive to the current ESXi build. Confirm four healthy data SSDs, identify the Samsung boot disk and label the existing four datastore extents by serial and slot. A separate new disk set preserves the original datastore as a rollback option.
2. Confirm the independent recovery set, the exact recovery point and disk layout for each VM, and the cutoff for Exchange and Minecraft data. Note that UTIL01 recovery uses a Windows system image plus primary files and Veeam configuration. Older Veeam repository history remains outside the independent copies. The signed Veeam extractor on Blue-Boi allows recovery to begin while UTIL01 is down. Confirm the transport path and staging capacity for restoring VM files to a new datastore.
3. At the approved window, stop application writes and shut down workloads before the domain controllers. Keep DC01 and DNS available until other guests are stopped. Stop the host only after confirming guest power states. Preserve the existing storage paths and configuration unless the hardware decision calls for changing them.
4. After direct host access and the RAID logical disk are verified, initialize only the approved data drives and create VMFS6. Recover DC01/DNS first, then DC02 and AD replication. Start CA01, UTIL01, Exchange and remaining applications in dependency order after directory health checks. ROOTCA01 stays offline. Verify mail, backup, web and Minecraft health after each dependency returns.

Both production domain controllers and the datastore remain live. Preparing the change left BIOS settings, disks and guest power states untouched.

## December 20 Blue-Boi restore test passed for TWITCH01 — 13:45 UTC

Blue-Boi's December 20 refresh folder now contains all eight Veeam catalogs with their complete five-file linked chains. The 32 parent VBK/VIB entries are NTFS hard links to the verified December 15 files on the same D: drive. Their Windows file IDs matched the originals. All eight refreshed catalogs passed the link check and the signed Veeam 12.3.2 standalone extractor enumerated every December 20 VM point successfully. The hard-linked layout shares the original bytes. It adds an import location and consumes little extra storage. The verified sets should be handled as read-only recovery sources. [Veeam standalone extraction utility](https://helpcenter.veeam.com/archive/backup/120/vsphere/extract_utility.html)

The signed extractor restored TWITCH01 from its December 20 incremental and produced the complete 24 GiB disk. The original VMware descriptor is preserved. A separate VirtualBox descriptor attaches only the extracted disk on Blue-Boi. The test ran with all eight network slots disabled. The boot initially stalled in a Linux RAID module under VirtualBox's Windows hypervisor backend. The guest progressed after pause/resume and reached the Ubuntu 26.04.1 LTS console login. It then shut down through guest ACPI. Power-off was verified at 13:45:22 UTC. The restricted test folder contains the saved console evidence, extraction log and boot-test verification record. No production instance or network was touched.

This is an isolated full VM extraction and console boot for TWITCH01. The other seven December 20 VM points passed the metadata check. Guest sign-in, application/service restore, the other VM boots, CA recovery, and UTIL01 bare-metal restoration remain untested. Retain the 24 GiB test disk and evidence until cleanup is authorized.

The authenticated ESXi read at 13:38 UTC showed build 24784741 and the same 39 failed commands, 29 reads and eight writes on the affected SSD. The 13:35 UTC EDGE snapshot still showed the ESXi storage alert, TWITCH01 read-only root and seven failed maintenance units, SEC01 patch failure, UTIL01 low space and unavailable Starlink telemetry. The native VM backup schedule remains active. Physical storage repair and any RAID rebuild remain on hold.

## December 20 Blue-Boi refresh verified across all eight nightly VM chains

Blue-Boi D: completed the December 20 refresh at 10:24 UTC. A follow-up audit matched all 16 destination ledger records to the frozen source proofs and current destination file sizes and timestamps. The refresh is 68,666,537,415 bytes and has no partial files. Each copied December 20 catalog links its new incremental to the four verified files in the corresponding December 15 chain. The refresh and prior chain files are retained in separate folders on D:. Together they cover APP01, ChatGPT01, DC01, DC02, EX01, GAME01, SEC01 and TWITCH01.

Blue-Boi G: retains the verified full backups for CA01 and ROOTCA01 plus UTIL01 recovery material. The read-only UTIL01 content audit finished at 09:47:46 UTC. Both encrypted archives decrypted successfully and all 195 payload files matched their embedded SHA-256 records. The UTIL01 set contains a Windows system image, primary files and an encrypted Veeam configuration export. Older Veeam history remains outside the copy.

All 11 current VMs have recovery material on Blue-Boi. The copy and archive-content audits are complete. An isolated full restore and boot, a UTIL01 bare-metal recovery test, and the physical ESXi storage diagnosis remain open.

## Nightly backup resumed and ESXi read errors increased — December 20, 2026, 09:38 UTC

The scheduled Veeam job ran at 07:00 UTC and completed successfully at 07:27:57 UTC. All eight VM tasks succeeded, including EX01 and GAME01. The December 20 restore point adds one incremental per VM to the already verified December 15 chains. The backup-age alert cleared. The next native job is scheduled for December 21 at 07:00 UTC. UTIL01 D: had 290,842,935,296 bytes free of 2,199,005,364,224 (13.2%) and triggered the low-space warning. Existing recovery sets and retention remain in place.

A separate refresh is copying the eight new incrementals and eight frozen catalogs to Blue-Boi D: at `D:\SkyGrid-Recovery\VM-Backup-20261220-refresh`. The checked plan totals 68,666,537,415 bytes. The existing December 15 copies are preserved. UTIL01 worker PID 9924 publishes source checksums as it finishes hashing each file. Blue-Boi worker PID 10052 uses the existing encrypted, read-only SMB share. At 09:38:52 UTC it was copying DC01's new incremental, 1,879,048,192 of 6,766,448,640 bytes. Verify the complete ledger against the source proofs and assemble the linked chain before calling December 20 an independent restore point.

An additional read-only content audit is decrypting the real UTIL01 archives on Blue-Boi G: and comparing each payload file to its embedded source hash. It streams plaintext in memory. At 09:38:51 UTC it had authenticated and read 7,516,192,784 plaintext bytes of the Windows system archive. The audit is in progress. A bare-metal recovery and isolated VM boot remain separate tests.

ESXI01 reported **39 failed commands, 29 failed reads and eight failed writes**, up from 37/27/8. The latest matching vmkernel error was December 20 at 08:01:04 UTC. Host build remains 24784741. Hold discretionary restarts, filesystem repair and any datastore rebuild until the physical storage issue and recoverability are addressed.

The scheduled SEC01 patch service returned exit 2 because TWITCH01's read-only root prevented unattended-upgrades from opening its log. EDGE's 09:33 UTC snapshot still showed TWITCH01's read-only root and six failed housekeeping units. It showed no miner-outage or public-route alerts. The UTIL01 Starlink bridge task was running. Direct TCP to the configured dish API at 192.168.100.1:9200 failed from UTIL01 and Windows selected the UniFi default route. Dish reachability remains open.

## Blue-Boi recovery copies verified — December 20, 2026, 05:36 UTC

Blue-Boi D: completed the independent Veeam copy at 04:17:21 UTC. The follow-up audit matched all 40 destination files and ledger records against 40 frozen source checksum records and current destination sizes and timestamps. Total: 411,216,784,849 bytes. Each of the eight copied catalogs links three incrementals back to its full backup, with a December 15 restore point. Coverage includes DC01, DC02, EX01, APP01, SEC01, TWITCH01, ChatGPT01 and GAME01. No partial files remain. The older transfer error marker predates the completed copy.

Blue-Boi G: completed the encrypted UTIL01 transfer at 03:59:52 UTC. Both archive SHA-256 records and on-disk sizes matched the source manifests. The system archive contains 20 source files and 54,407,513,518 source bytes. The primary-data archive contains 175 source files and 132,321,506,369 source bytes, including ACL exports. The encrypted CA01 and ROOTCA01 full backups and UTIL01 Veeam configuration archive also have verified records on G:. The recovery instructions and certificate-wrapped envelope are present, and the small decryption test passed previously. The older 1.2 TiB Veeam history remains outside this copy.

This checkpoint verifies file integrity and the copied catalog links. Full VM restoration, UTIL01 bare-metal and primary-data restoration, and coverage of changes since the December 15 VM points are still pending. The normal Veeam job was idle and scheduled for 07:00 UTC. Its latest confirmed success was December 15 at 07:11 UTC. Both independent transfer workers exited and UTIL01 showed no active recovery-account SMB session.

ESXI01 remained on 7.0.3 build 24784741. The affected SATA path was steady at 37 failed commands, 27 failed reads and eight failed writes. The latest matching vmkernel entry remains December 19 at 19:31:52 UTC. The live datastore used about 2,014 GiB. The active EDGE timer recorded eight alerts: the ESXi storage fault, TWITCH01's read-only root and four failed housekeeping units, old nightly backup, and unreachable Starlink telemetry. No public-route or miner-outage alert appeared in that snapshot.

Keep host upgrades, guest filesystem repair and any RAID initialization on hold pending physical storage diagnosis, isolated restore validation and recovery-point review. The proposed RAID 10 rebuild requires explicit approval before any existing datastore member is initialized. Keep the Samsung ESXi boot SSD separate if that plan goes ahead.

## Blue-Boi verification checkpoint — December 19, 2026, 8:37 p.m. Eastern

UTIL01 produced both encrypted archives. `UTIL01-System.tar.age` (54,420,841,867 bytes) matched its source SHA-256 on G: at 01:37:34 UTC on December 20. `UTIL01-PrimaryFiles.tar.age` (132,354,190,955 bytes) started copying next. The independently verified Windows image and Veeam configuration archives are available. The primary data copy and a complete restore test remain pending.

The separate D: recovery set has 35 verified files totaling 210,206,693,372 bytes. The complete linked chains for DC01, DC02, EX01, APP01, SEC01, TWITCH01 and ChatGPT01 are verified. GAME01 is the final chain. Its full file was copying, with 47,445,966,848 of 166,024,544,256 bytes transferred at 01:37 UTC. Both Blue-Boi workers remained active. The native Veeam nightly job was idle and enabled for 2 a.m. Eastern. Its latest completed success remains December 15 at 07:11 UTC.

ESXi's affected SSD stayed at 37 failed commands, 27 failed reads and eight failed writes in the current boot epoch. The last matching kernel error remains 19:31:52 UTC on December 19. All five public monitoring groups passed. The current EDGE alerts still report the physical storage fault, TWITCH01 read-only protection with two failed housekeeping units, unreachable Starlink telemetry and the native backup age. The two false miner-outage alerts remain cleared.

## UTIL01 encrypted archive transfer — December 19, 2026, 7:12 p.m. Eastern

Desktop Commander rejected the approved `cipher` command under its device blocklist. The original idle transfer worker was retired. UTIL01 now creates encrypted `age` archives on the source and Blue-Boi pulls the ciphertext over the existing encrypted, read-only recovery share. The verified Windows amd64 release is age 1.4.0. [Official age release](https://github.com/FiloSottile/age/releases/tag/v1.4.0).

The Windows system image contains 20 files and 54,407,513,518 bytes. The primary D: stage contains 175 files and 132,321,506,369 bytes, including four saved ACL exports. Long-path validation matched the Robocopy staging logs and accepted paths through 294 characters. The original `files-status.json` error is superseded by the successful archive preflight. Older Veeam history remains a separate capacity-dependent recovery scope.

Source task `SkyGrid UTIL01 Encrypted Archives 20261219` is processing `UTIL01-System.tar.age`. The first attempt exited at 00:12 UTC and its incomplete ciphertext was retained separately. The replacement worker tolerates transient progress-file access errors and records failures. It passed the previous stopping point, with 10,871,635,984 bytes processed at 00:18 UTC. `archive-status.json` is under `C:\ProgramData\SkyGrid\Maintenance\UTIL01-System-Recovery-20261219` on UTIL01. Blue-Boi worker 28264 is active. It waits for source checksums and copies each completed archive to `G:\SkyGrid-Emergency-Backup\VM-Recovery-20261219\UTIL01-Archives`. Check `.util-archive-copy\status.json` and the per-archive verified records in the parent backup folder. The existing G: CA01, ROOTCA01 and Veeam configuration checksums remain verified. The independent eight-VM copy to D: is still active.

The archive identity is saved only in a CMS envelope for the Blue-Boi account's recovery certificate and the existing offline recovery certificate. Blue-Boi successfully decrypted the test file with the portable recovery tool. Recovery instructions are alongside the envelope. The two large archive transfers and a full VM restore are pending.

## Used-data backups on Blue-Boi G: — December 19, 2026, 6:31 p.m. Eastern

The owner selected Blue-Boi's `Games #2` SSD (`G:`, Samsung SSD 870 EVO) for the three VMs outside the nightly job and requested a copy of occupied data. The independent destination is `G:\SkyGrid-Emergency-Backup\VM-Recovery-20261219`, with restricted access and 613.17 GiB free before this batch.

Veeam completed and encrypted full, compressed VM backups for CA01 and ROOTCA01. CA01's 2,710,149,120-byte archive matched its source SHA-256 on G: at 23:26:14 UTC. ROOTCA01's 972,242,944-byte archive matched at 23:31:28 UTC. The issuing CA stayed powered on and ROOTCA01 remained powered off. The new 1,030,740-byte encrypted Veeam configuration backup also matched its source on G: at 23:29:02 UTC.

UTIL01's native Windows Server Backup produced a 20-file, 54,407,513,518-byte set from its system volumes. The catalog confirms EFI, C:, system state and bare-metal recovery. The source image is staged and its checksum job is running. The separate source job stages occupied files and saved ACLs from the primary `Shares`, `Installers`, `Backup` and `VeeamCatalog` directories, approximately 123 GiB. The G: copy worker waits for the approved destination-encryption step in Desktop Commander before copying the utility image or file data. Restore testing is pending.

The UTIL01 data volume uses about 1,322 GiB. About 1,200 GiB consists of the existing Veeam repository and related files, which exceed G:'s capacity. The current eight-VM recovery set remains a separate verified-in-progress copy on Blue-Boi D:. The G: payload covers the Windows system and primary files with the encrypted backup catalog. The older Veeam history remains on its original storage.

## Blue-Boi recovery copy and SkyGrid alert checks — December 19, 2026, 5:28 p.m. Eastern

The independent copy is running to `D:\SkyGrid-Recovery\VM-Backup-20261215` on Blue-Boi, a separate Windows computer at `192.168.1.129`. D: had 696.7 GiB free before launch. The December 15 Veeam set contains eight VM chains including GAME01, 40 files and 411,216,784,849 bytes. The source published all 40 SHA-256 records. The live copy uses the encrypted, read-only SMB share and a separate folder restricted to the destination owner, SYSTEM and Administrators. At 22:28 UTC, all five DC01 files totaling 20,118,682,620 bytes had verified, and the DC02 full was copying. The worker retains partial files and records each verified file. The copy and restore validation are pending. The next scheduled native backup is December 20 at 2 a.m. Eastern.

Started the issuing CA01 and verified nginx, Step CA and its HTTPS health check. ROOTCA01 remains offline. The existing renewal jobs issued new management certificates on UTIL01, DC01, DC02 and EX01. All four WinRM TLS endpoints and both DC LDAPS endpoints served the January 18, 2027 leaves. Both DCs returned zero replication failures.

Re-ran APP01's GRUB boot-status unit successfully once its environment file was present. Started EX01 Cloudflared and verified the process and active Exchange services. HTTPS and SMTP STARTTLS both served the existing March 12, 2027 mail certificate. Exchange IIS, internal transport and the explicitly configured receive connector use that renewed leaf. The monitoring collector now omits superseded mail leaves from forecasts while retaining active IIS bindings. EDGE confirmed the obsolete certificate alert and the Cloudflared, APP01 and CA01 alerts cleared.

TWITCH01's root filesystem is in emergency read-only protection mode. Both miners pass direct Docker health checks. The alert collector's expanded Docker query encounters a damaged snapshot directory and misreports the containers as stopped. A narrower query succeeded. The collector correction was installed. The 22:28 UTC host observer snapshot recorded the read-only filesystem and both failed housekeeping units, and the incorrect miner outage alerts were absent. The man-db and sysstat failures, ESXI01 storage fault, stale native backup and Starlink telemetry warnings remain open. The Starlink bridge responds but receives a timeout from the dish, and UTIL01 could not reach its API port. ESXI01 still reads 37 failed commands, 27 failed reads and 8 failed writes for SSD path `PHYM816201EH1P9DGN`. Avoid disruptive filesystem or host maintenance until recovery readiness and physical storage diagnosis are verified.

## ESXI01 returned after graceful power-off — December 19, 2026, 4:34 p.m. Eastern

The host worker confirmed every guest was powered off at 18:08:59 UTC and ESXi accepted the power-off at 18:09:10 UTC. Both Minecraft servers had saved and exited cleanly. ESXI01 booted at 19:14:26 UTC and is connected, out of maintenance mode, on ESXi 7.0.3 build 24784741. Nine expected guests are powered on with VMware Tools running. The two CA guests are off. The temporary ESXi SSH service is stopped and its startup policy is off.

The Intel SSD `PHYM816201EH1P9DGN` (`SSDSC2KG019T7R`, `vmhba0:C0:T1:L0`) reported **37 failed commands, 27 failed reads and 8 failed writes** in the new boot. The latest matching kernel failure was at 19:31:52 UTC. The same storage path still has I/O errors. Physical inspection findings are pending. Hold additional disruptive maintenance while storage and recovery readiness are assessed.

All five monitoring groups returned healthy. Both DCs report directory and DNS services running, zero failures on the queried domain replication partnerships and clear observed Windows Update restart flags. Exchange Store, Transport and IIS are running. Veeam Backup, Mount and PostgreSQL are running. Both Twitch miner containers are healthy. TWITCH01 has two failed housekeeping units (`man-db` and `sysstat-collect`) to investigate.

ATM10 8.8 returned on port 25565. BRC 1-27 remained stopped after the shutdown. After checking its successful Pelican backup and accepted EULA, BRC was started at 21:34:05 UTC and logged `Done`. Both Minecraft servers answered status requests from the LAN and through EDGE on their assigned ports.

The latest successful native Veeam run remains December 15 at 07:11:16 UTC with eight successful tasks. V28CM02 is offline, no recovery SMB sessions are open, and the transfer account has expired. The independent copy remains incomplete. Resume only after the storage and network path are available and the transfer account expiry is renewed.

The 21:34 UTC authenticated Wazuh query returned **20,232 indexed rows**, including **197 Critical rows across 29 CVEs**, 4,342 High, 7,296 Medium, 1,651 Low, 6,741 `-` and 5 `None`. The query returned findings for six agents. These are indexed package findings, with repeats across agents and packages. Running exposure remains to be validated.

## ATM10 updated to 8.8 — December 19, 2026, 12:43 p.m. Eastern

Updated the GAME01 modded Minecraft server from ATM10 8.7 to **8.8**. CurseForge server file **10433928** matched both the publisher metadata and its available integrity hashes. The verified archive SHA-256 is `58ff45e3ae3296f84e2b3b5118ab6d2e79fe16f3db7a846ec783e4c67cc8e8ce`. [Official server release](https://www.curseforge.com/minecraft/modpacks/all-the-mods-10/files/10433928).

Pelican backup **75** matched its recorded SHA-1 and size before maintenance. The server stopped cleanly, and the rollout copied the stopped volume before switching paths atomically. The complete 8.7 volume remains at `/var/backups/skygrid/atm10-8.8-20261219/candidate`. The rollout verified that the copied world metadata, JVM arguments, server properties, EULA and user lists matched. It installed all 468 official JARs and applied 23 upstream config and script changes. The official 8.8 defaults for Smart Pickup persistence and the first-login guide were applied while retaining other local settings. NeoForge remains **21.1.268**, and the existing launcher is in use.

Minecraft opened the existing world and logged `Done` at **12:43:38 p.m. Eastern**. KubeJS loaded all 22 startup and 207 server scripts with zero reported errors or warnings. Pelican installation record **24** and the volume metadata report **8.8 installed**. ATM10 responded on port 25565 over LAN and EDGE. BRC 1-27 continued responding on port 25566 with its original container start time. ESXi path counters held at **24 failed commands, five reads and 17 writes** after the rollout. Modded clients should install the matching pack. [ATM10 8.8 client release](https://www.curseforge.com/minecraft/modpacks/all-the-mods-10/files/10433859).

## Full system check — December 19, 2026, 12:28 p.m. Eastern

All five monitoring groups reported healthy. Direct tests verified AD replication for the domain partition, a mounted Exchange database with an empty transport queue, both Minecraft game ports through EDGE, both healthy Twitch containers and the Wazuh inventory. The four domain Windows guests had clear CBS and Windows Update restart flags. Today's Pelican backups passed for both worlds.

The affected ESXi path remains at **24 failed commands, five reads and 17 writes** in today's boot epoch, up one command and one write from the first sample. Veeam services are now Running. The last recorded nightly VM backup is **December 15, 2:11 a.m. Eastern**. The enabled next run is December 20 at 2 a.m. Eastern. V28CM02 remains offline, its transfer account is expired, and the off-host chain set is incomplete. Renew the four management certificates before **December 27, about 8:01 p.m. Eastern**. The issuing CA is currently off.

The Files hostname failed via both the LAN and public paths. The Drive URL returned HTTP 200 through EDGE, and Nextcloud 34.0.6 passed its native status check. The Wazuh index still reports **163 critical findings across 22 CVEs**. The check was read-only.

[Full system check and evidence](2026-12-19-full-system-check.md).

## ESXi storage failures recurred after host boot — 19 December 2026, 16:55 UTC

**Protect workloads and validate recovery before another disruptive change.** ESXi booted at **16:39:49 UTC** and remains **7.0.3 build 24784741**. This run did not initiate the host boot; its cause is not established. The affected SSD/path **PHYM816201EH1P9DGN** already recorded **23 failed commands, five failed reads and 16 failed writes** in the new counter epoch. At16:50:09UTC, vmkernel logs show failed READ/WRITE commands on that path and AHCI virtual resets. These are fresh errors, not a decline from the previous boot's188/155/31. Physical path diagnosis/repair remains the priority; no host reboot, storage reset or new VM restart was requested by this check.

- **Completed 16 December:** TWITCH01's authorized single-VM reboot activated **7.0.0-48-generic**, clearing its restart flag. The changed Linux boot ID, both healthy miners and zero failed units were verified at03:47:47UTC. It had a hash-verified independent12December full and matching frozen metadata plus a successful15December native backup. The newer independent incremental chain was still incomplete. Today's later host boot is a separate event: the kernel is still active, but the miners were both reporting unhealthy during the last container check.
- **Current services:** APP01 and GAME01 also now run **7.0.0-48-generic** with cleared flags after the host boot, and their expected containers are running; one GAME01 container had only just started at the check. DC01/DC02 report **20348.6019**, directory and DNS Running; DC02 still flags a restart. CA01 is powered off; ROOTCA01 is intentionally offline. EX01 Information Store and Transport are confirmed Running at16:54:28UTC. UTIL01 returned to WinRM, but Veeam Backup is StartPending and Mount Stopped at16:54:31UTC; latest backup success was not revalidated. Public monitoring returned from502 to200: directory1/2 degraded, mail no recent data, other three groups healthy at16:53:12UTC. Verify mail reporting, AD replication, backup services and application paths before further reboots.
- **Recovery:** V28CM02 is offline in Desktop Commander (last seen about64hours earlier); no recovery SMB session was found. The last worker advanced the first TWITCH increment to742,391,808bytes at02:21:19UTC on16December and exited on a network-path read error at02:23:08UTC. Its independently verified9.88GB full and138,098-byte metadata remain the last confirmed copies, with all28 source SHA256 records ready. Reconnect V28CM02/VPN and inspect the retained files/worker before resuming. The narrow transfer account expired19December00:49:38UTC; extend expiry only as needed after connectivity returns, without changing credential or access scope.
- **Vulnerabilities:** SEC01 initially returned503 while starting, then a successful16:51:55UTC inventory again returned **19,503 rows, 163 Critical across22CVEs, 3,794 High, 5,274 Medium, 1,156 Low, 9,116 unrated**. Kernel activation is verified separately from package-inventory rows; no reduction is claimed from unchanged scanner totals. Retain rollback kernels pending validation. Exchange licensing/Lifecycle, Veeam vendor fix, ESXi hardware and recovery gates remain open.

[Sanitized evidence](evidence/2026-12-19-storage-recurrence.json).

## VPN restored; recovery worker resumed — 16 December 2026, 02:09 UTC

After the user reconnected Homelab Express, V28CM02 again has tunnel address **192.168.2.3** and a fresh TCP445 probe to UTIL01 succeeded at02:05:12UTC. UTIL01 independently confirms the scoped recovery SMB session. The missing-adapter/route blocker is resolved at this checkpoint.

The finite watcher reached the endpoint at02:04:40UTC, but its nested script invocation failed before copying because the Script-scope PSDrive was not visible to a called module. Restarted `copy-v2.ps1` as its own native `powershell.exe -File` process. Current worker **16032** started **02:05:55UTC** (Desktop Commander launch18276), holds the normal single-copy lock and is actively **rehashing the retained first full locally**. Native read-transfer count reached4,961,468,051bytes in this process; `progress.json` moved to a fresh02:06:07UTC hashing state. It has not yet completed this worker's first-file pass or downloaded the next increment at this checkpoint. The earlier standalone first-full verification remains valid; no completed VM chain or restore is claimed. The02:04:44UTC PSDrive error belongs to the terminated watcher attempt, not the live16032 worker.

Corrected the finite watcher's invocation to use a separate native PowerShell `-File` process for future reconnects; its PowerShell parse check returns zero errors. The current copy script/process was not replaced or duplicated. All28 source checksum records remain complete. Existing scheduled continuation was updated and confirmed ACTIVE with the restored path and current worker.

Keep V28CM02 awake with WiFiman and Desktop Commander connected. Inspect actual workers/markers before resuming anything. The batch is the frozen14December recovery point, not a copy of all newer source retention points; assess required freshness before disruptive maintenance. No VM/host reboot or additional vulnerability clearance is claimed. Continue one authorized VM restart at a time only after recovery and service/dependency checks; ESXi hardware and licensing/vendor blockers remain open.

## VPN service restart verified — 16 December 2026, 02:04 UTC

User approved the native UAC prompt. V28's `vpn-service-repair.json` confirms WiFiman Desktop Service restarted successfully and returned Running at02:02:40UTC. The subsequent02:03:33UTC probe still fails TCP445 and Windows still has no tunnel IP, so the user was asked to reconnect Homelab Express after the backend restart. This does not establish a working VPN.

A new finite resume watcher is active as V28 worker **748** (Desktop Commander launch22704), with `vpn-watch.json` state waiting-for-backup-port at02:03:30UTC. It invokes the locked copy-v2 worker only when the known backup endpoint is reachable. No recovery SMB session or resumed copy has been observed yet. All28 source hashes are complete; one retained9.88GB full file is independently verified, with no completed VM chain or reboot claimed. Inspect watcher/copy processes before starting anything else.

## Source checksums complete; elevated VPN repair requested — 16 December 2026, 02:02 UTC

UTIL01's source-hash worker completed **all28 checksum records at01:50:49UTC**. The first9,881,124,864-byte destination full remains independently verified; the VM chain is incomplete. At02:01UTC there is no recovery SMB session, V28 has no tunnel IP/route, and a fresh TCP445 probe fails. All five monitored service groups remain healthy. The earlier finite VPN watcher timed out at01:06:35UTC without starting a copy.

Prepared a scoped `restart-wifiman-service.ps1` in the protected V28 recovery directory and requested standard Windows UAC elevation through Desktop Commander process14232. The script restarts **only WiFiman Desktop Service**, verifies Running, and records `vpn-service-repair.json`; no VM/host reboot or gateway change is included. User was asked to approve the native prompt and reconnect Homelab Express if needed. **Elevation/service restart and restored VPN connectivity are not yet verified.** Check the prompt/process/result before repeating, then validate route/TCP445 and resume the locked copy-v2 worker. Do not restart another copy or claim a completed recovery chain.

## WiFiman mismatch and first independent file verified — 16 December 2026, 00:50 UTC

User supplied a WiFiman screenshot showing Homelab Express connected. Live Windows checks nevertheless show **no tunnel adapter, no192.168.2.3 address and no route to192.168.1.0/24**, including all network compartments; TCP445 to UTIL01 fails. WiFiman GUI and daemon are running. This is a VPN client/tunnel mismatch rather than an offline Desktop Commander agent. A backend service restart was attempted but denied because the remote agent cannot control that service; no service was stopped. User was asked to disconnect/reconnect the existing Homelab Express profile.

**First independent file passed verification:** TWITCH01 full `TWITCH01.1D2026-12-12T024440_5398.vbk.partial`, **9,881,124,864 bytes**, SHA256 `b95ef5b3bfa1301b277804e2301c0eb0dc0be5b11902af47ac0655372817e31e`. Trusted source hash was obtained through authenticated UTIL01 administration and matched the locally computed V28 hash. Destination `first-full.verified.json` records this at00:47:57UTC. The file remains under its partial name for the normal worker to finalize; **this is one verified file, not a complete/current VM chain or restore test**.

Source hash worker5724 is still active on UTIL01; four TWITCH checksum records are published and DC02 hashing is underway. A finite, single-instance `resume-when-connected.ps1` watcher was started on V28 (Desktop Commander process22136), polling only the known backup endpoint for roughly15minutes. If reachable, it invokes the reviewed, locked `copy-v2.ps1`; otherwise it records timeout without starting a copy. Check `vpn-watch.json`, current workers and destination progress before any new launch. No copy progress beyond the verified retained full is claimed here.

Extended only the existing read-only transfer account's expiry to **19December00:49:38UTC** to accommodate the long recovery batch; password, share/NTFS permissions and server-enforced encryption are unchanged. No gateway rule, public DNS, mail flow, VM reboot or ESXi host restart was changed. All five monitored service groups remain healthy at00:48:25UTC; hardware/recovery/remediation blockers remain open.

## Reconnection and safe remediation — 16 December 2026, 00:45 UTC

V28CM02's Desktop Commander agent is online again. Its **SkyGrid VPN address192.168.2.3 and route to the lab are absent**, so the user was asked to activate the existing VPN. Agent connectivity alone does not restore recovery SMB access. Old copy worker17536 exited with a network-read error at00:12UTC. Its first TWITCH full backup is retained at complete size **9,881,124,864 bytes**, but the seven-VM chain set is still incomplete.

Completed a supported Defender update from **1.467.11.0 to1.467.16.0** on **DC01/DC02/EX01/UTIL01**. Native final checks show **Normal mode and real-time protection enabled on all four**. CHATGPT01 was not included in this new update batch. No VM reboot or disruptive upgrade was performed.

Prepared an optimized recovery worker, `copy-v2.ps1`, in the existing protected V28 recovery directory. It passed PowerShell parsing with zero errors and uses authenticated, source-side SHA256 records rather than rereading whole source backups over the VPN. It retains the manifest pin, byte/time checks, destination hashing, reserve and single-worker lock; **it has not been launched without the VPN**. The previous worker remains available.

Source hash worker **5724** is active on UTIL01, launched through its Desktop Commander process13172 after the initial WinRM-launched child did not persist. State is under `C:\ProgramData\SkyGrid\Maintenance\Recovery-20261214`; checksum records are atomically published under the encrypted read-only share's `recovery-hashes-20261214` subdirectory. First full's source checksum is published; the worker has moved to the next increment. Source files and Veeam scheduling were not modified. V28 local first-full hashing is also running (process25020); compare `first-full.local-hash.json` with the trusted `first-full.source-hash.json` before claiming independent file verification. Standalone file integrity does not establish a complete VM chain or a successful restore.

Continue by reconnecting the VPN, checking both workers and source/account expiry, then resuming `copy-v2.ps1` without duplicating active work. Perform authorized rolling VM reboots only after recovery/dependency validation, one VM at a time. ESXi storage, independent recovery, Exchange/licensing and vendor-fix blockers remain open. Existing continuation automation was updated and confirmed ACTIVE.

## Daily validation — 15 December 2026, 20:08 UTC

Read-only validation: authenticated Wazuh inventory remains **19,503 rows: 163 Critical across22CVEs, 3,794 High, 5,274 Medium, 1,156 Low, 9,116 unrated**. All eight enrolled agent records remain active at4.14.10; coverage/applicability limits from the14December report remain. ESXi affected-path counters remain **188 failed commands /155 reads /31 writes**; unchanged counters do not resolve the physical fault.

V28CM02 remains offline (agent last seen about21hours earlier), its VPN address does not answer from UTIL01, and no recovery SMB session exists. Destination copy completion remains unknown; no duplicate worker was started. No UTIL01 setup/msiexec process was returned. All five monitoring groups returned healthy at20:07:15UTC. The15December nightly backup previously verified Success ended07:11:16UTC, but is not a fresh independent copy. No additional patch or reboot completion is claimed. Sequential reboot authorization remains in force after recovery checks; the ESXi hardware/recovery/licensing/vendor blockers remain unchanged.

## Recovery unavailable at status check — 14 December 2026, 23:59 UTC

V28CM02's Desktop Commander agent is offline (last seen about47minutes before this check); its VPN address192.168.2.3 does not answer UTIL01's ping, and UTIL01 has no SGRecovery22 SMB sessions or open recovery files. No recovery transfer is active at the source. Destination progress/error/verification markers cannot currently be read, so the completed byte/file count is **unknown**; do not treat the184.6GiB batch as complete or blindly restart its worker after reconnection. Reconnect V28CM02, its VPN and Desktop Commander, inspect its worker and markers, then resume retained partial files without duplicating a live process.

All five public monitoring groups returned healthy at23:58:51UTC; this does not clear the known ESXi storage fault. Native DC01/DC02/EX01/UTIL01 boot times remain11December, so those four have not rebooted during today's work. Standing authorization for sequential VM reboots remains valid, subject to recovery verification and health checks. No additional patch completion or fresh vulnerability count is claimed at this checkpoint.

## Recovery reconnected and rolling-reboot authorization — 14 December 2026, 20:27 UTC

V28CM02 is online in Desktop Commander (v0.3.6), VPN **192.168.2.3**, and TCP445 to UTIL01 succeeds. C: has approximately **325.9 GB free (303.5 GiB)** before the batch. Windows reports a recent installation and the previously documented recovery folder is absent; November copy verification must not be treated as currently available independent recovery. Existing recovery recipient certificate still has its private key, and CMS decryption/authentication succeeded without exporting or displaying credentials.

Started a **new seven-VM recovery batch: 28 files / 198,249,797,277 bytes (184.6 GiB)**, using the latest 14 December recovery point's Veeam storage LinkId chain back to each full backup, plus frozen VBM snapshots. Scope/order: TWITCH01, DC02, DC01, EX01, SEC01, APP01, CHATGPT01. Each selected chain was checked for missing parents/cycles and a full-backup root. Older VBM catalog entries refer to files outside this selected set; this is not a copy of all retention points. GAME01's full chain is excluded for capacity; fresh targeted world recovery and CA/EDGE/configuration recovery coverage still need verification.

- Destination: `C:\ProgramData\SkyGrid\Recovery\PatchSweep-20261214` on V28CM02. Access is restricted to its current admin account, local Administrators and SYSTEM.
- UTIL01's existing read-only recovery share still enforces SMB encryption. Extended the existing scoped transfer account's expiry by two days without changing its password or access scope. Its pre-existing recipient-encrypted credential was delivered only to protected recovery storage; no secret or CMS blob is committed.
- Worker **17536** started **20:25:44 UTC**. Verified actual first-file growth from **4,194,304 to 71,303,168 bytes** by **20:26:49 UTC**, with an authenticated UTIL01 SMB session and source file open. **Zero completed files or chains verified at this checkpoint.**
- Worker has a single-instance lock, resumable partial files, 30 GiB free-space reserve, manifest SHA256 pin, source size/time consistency checks, source/destination SHA256 comparison and per-VM completion markers. These are copy-integrity checks, not native restore validation. No automatic reboots are embedded in the copy worker.
- Initial attempts failed before transferring data because of local script policy and unprivileged SMB status-query access. The reviewed script uses process-only script execution policy; machine policy was unchanged. Encryption is enforced at the verified server share. The older `error.json` at20:25:11 belongs to that failed attempt; compare timestamps with later worker/progress state before treating it as current failure.
- Manifest SHA256: `1cace6d658815ce6795390a17b0aa2906c3726d18bd963a2112e26d81e35c58b`.

**New standing user authorization:** restart any restart-flagged VM, strictly one at a time. Wait for that VM to return and verify services/dependencies before restarting another; halt the sequence after a failed health check. This does not authorize an ESXi host reboot. No VM was rebooted at this checkpoint because fresh recovery is still being established under the active storage fault. The existing four-hour continuation heartbeat was updated with the worker location, recovery gates and this authorization, and confirmed ACTIVE. Keep V28CM02 awake with its VPN and Desktop Commander connected.

## Remediation resumed — 14 December 2026, 20:15 UTC

**Incomplete; disruptive maintenance remains held.** This checkpoint supersedes November “current” statements below; those sections remain dated history.

### Completed and verified today

- Updated Microsoft Defender definitions from **1.465.81.0 to 1.465.95.0** on DC01, DC02, EX01, UTIL01 and CHATGPT01. Post-update checks show **Normal mode and real-time protection enabled on all five**. Signature cmdlets briefly returned RPC errors during the platform handover; final native status, not those transient errors, establishes completion. No reboot or protection disabling was performed.
- Revalidated ESXi version, boot epoch, VM power/tools state, Linux runtime kernels, application containers, native backup result and authenticated Wazuh inventory. All ten expected online VMs are running; ROOTCA remains intentionally powered off.
- Monitoring returned all five service groups healthy at 20:03 UTC. The host-observer task subsequently completed at 20:09:25 UTC with result 0; an earlier published observation was stale. Service-group health does not establish storage health or authenticated application correctness.
- Latest **SkyGrid Nightly VM Backup** finished **14 December 07:10:58 UTC**, native state Stopped/result Success. This is job-level verification, not a fresh per-VM restore test or independent recovery copy.

### Current findings and outstanding work

Authenticated inventory: **19,503 finding rows (exact total), 163 Critical, 3,794 High, 5,274 Medium, 1,156 Low, 9,116 unrated**. Critical rows cover **22 distinct CVEs**: 120 kernel package rows, 39 Exchange package/language-pack rows, two Veeam base-MSI rows and two pip rows. Installed old/new kernels and multiple package identities repeat findings; these are neither 163 distinct vulnerabilities nor proof of exploitation. All eight enrolled Wazuh records are active at v4.14.10. CA01, EDGE01, CHATGPT01 and ESXi still require native/manual coverage; absent scanner findings do not clear them. Counts increased from the dated November inventory; a complete row-by-row regression and applicability reconciliation is outstanding.

| Priority | Open issue | Verified state and next required step |
| --- | --- | --- |
| P0 | ESXi storage fault / independent recovery | ESXi 7.0.3 build 24784741 booted 11 December 23:13:29 UTC. Affected SSD/path PHYM816201EH1P9DGN currently reports **188 failed commands / 155 failed reads / 31 failed writes**. Some counters reset/decreased versus November; no lifetime delta is claimed. Physical SSD/controller/cable/power diagnosis and repair remain open. V28CM02 agent and VPN recovery path remain unavailable at this checkpoint; user is bringing it online. Revalidate destination capacity, reserve, existing workers and complete recoverable chains before new copies. Nightly copies on the affected ESXi storage are not independent protection. |
| P1 | Linux kernel activation and remaining vendor findings | APP01/GAME01/TWITCH01 run **7.0.0-44**; SEC01/CA01 run **6.8.0-151**. All report restart required. Scanner also inventories 7.0.0-48 and 6.8.0-155; package presence does not prove activation or complete remediation. Canonical [USN-9766-1](https://ubuntu.com/security/notices/USN-9766-1), published 10 December, supplies a 26.04 generic fix at **7.0.0-48.48** and requires reboot. Reconcile every outstanding CVE/vendor threshold, refresh package candidates safely, then stage rolling activation only after recovery/storage gates. November's blanket “six fixes pending” statement is obsolete. |
| P1 | Windows pending reboots | DC01/DC02/EX01 native build **20348.5870**, UTIL01 **26100.33822**; all four have pending reboot flags. Existing December package installations were observed, not performed today. Validate activation, AD/DNS replication and mail/backup health after controlled reboots when protected. |
| P1 | Exchange lifecycle/licensing | Scanner retains 39 Critical rows across three CVEs and 13 package identities. Licensed supported Exchange migration/upgrade, current build/applicability reconciliation, fresh independent recovery and controlled mail maintenance remain open. No license entitlement was established or Exchange upgrade performed today. |
| P1 | Veeam applicability/private fix | Two base-MSI Critical rows persist; distinguish native patched component versions from MSI inventory. The outstanding authenticated vendor helper/private-fix acquisition and validation remain unresolved; do not install an unverified download or suppress inventory findings without evidence. |
| P2 | pip/ESM and user-space packages | Two Critical pip records use ESM fixed-version conditions. Verify Ubuntu Pro entitlement and supported vendor remediation; do not overwrite distribution pip through an unmanaged pip install. Cached upgrades also remain for GPG/LDAP/apt/libarchive and other packages; caches were not refreshed today, so these are not an exhaustive current candidate list. |
| P2 | Coverage / application and exposure review | Reassess external exposure, legacy TLS, unsupported software, package applicability, certificate renewal state, authenticated application workflows and restore coverage. No new penetration-test clearance or certificate-renewal completion is claimed by this checkpoint. |

Current application observations: APP01's eight expected containers are running (reported health checks healthy where configured); both GAME01 Java containers are running; TWITCH01 miners report **2.8.0** and healthy. These versions are observed drift since November, not upgrades performed today. EDGE runs 7.0.0-1016-oracle. Linux dpkg audits and failed-unit checks returned no entries on APP01/GAME01/TWITCH01/CA01/SEC01; an unattended-upgrade process exists on SEC01, so further package operations must check locks/activity first.

### Recovery and execution limits

No new independent copy, restore test, ESXi upgrade, kernel/Windows reboot, Exchange update, firewall/DNS change, forced package action, credential rotation or storage cleanup was performed today. Prior November independent chain verification remains historical, not a current complete copy. Next order: reconnect and verify V28CM02; protect the latest critical chains within available storage; resolve the hardware fault and supported host upgrade path; then perform protected patch/reboot batches with native and scanner validation. Licensing/vendor-only fixes and unavailable recovery capacity must remain explicit blockers. A zero-vulnerability outcome cannot be certified from this inventory.

[Sanitized dated evidence](evidence/2026-12-14-remediation-resume.json).


## Historical checkpoints

# Comprehensive SkyGrid patching — 22–28 November 2026

**Status: IN PROGRESS.** This is the consolidated current report, updated 28 November at 02:33 UTC. It covers SkyGrid-managed systems, including ESXI01. It does not certify zero vulnerabilities or a completed host upgrade. Observation times below distinguish completed work from current transfer activity. Earlier execution checkpoints remain in [Git history](https://github.com/SkyGrid-Lab/SkyGrid-Lab/blob/3bd18bcea0bc0742d435afa781f64375dad94ae9/docs/maintenance/2026-11-22-comprehensive-patching.md).

## Continuation and fresh findings — 28 November 2026, 02:33 UTC

All five monitoring groups are healthy; Veeam Backup/Mount are running and no setup/msiexec process was returned on UTIL01. Latest native backup remains 27 November, completed 07:11:49 UTC with Success. No duplicate installer or recovery worker was started.

**Fresh authenticated index inventory: 6,729 rows, including 103 Critical, 1,904 High, 2,670 Medium, 391 Low and 1,661 unrated.** The 103 Critical rows represent 17 CVEs: 62 kernel, 39 Exchange and two Veeam base-MSI inventory rows. Relative to the 25 November export, 48 added Critical identities all concern six kernel CVEs: 99343, 99344, 99362, 99385, 99513 and 99634 (all CVE-2026). The Exchange/Veeam Critical groups are unchanged. This is an updated finding inventory, not evidence of new package installation, exploitation or 48 distinct new vulnerabilities. The broader total-row change has not been fully reconciled; prior vendor comparisons are dated, not blanket clearance of newly indexed rows.

Canonical's current generic-linux tables list both Ubuntu 24.04 and 26.04 as vulnerable for these six CVEs. Five 26.04 entries identify work in progress in 7.0.0-45.45; 99634 lists vulnerable without a released fixed version. No released fix threshold was established for these added rows. Preserve scanner and vendor severity separately; runtime KVM/NFS/CIFS/MPTCP feature exposure still needs assessment. No kernel cherry-pick, test-repository replacement, suppression or reboot was performed. Sources: [99343](https://ubuntu.com/security/CVE-2026-99343), [99344](https://ubuntu.com/security/CVE-2026-99344), [99362](https://ubuntu.com/security/CVE-2026-99362), [99385](https://ubuntu.com/security/CVE-2026-99385), [99513](https://ubuntu.com/security/CVE-2026-99513), [99634](https://ubuntu.com/security/CVE-2026-99634).

Affected ESXi SSD/path counters remain **88 failed commands / 51 reads / 35 writes**, failed blocks read 7,752. This does not clear the 26 November AHCI reset/read failure. The disruptive-maintenance hold remains. Physical diagnosis/repair, exact supported ESXi hardware/license path, Exchange entitlement/pending maintenance and authenticated Veeam helper fix are still open.

**V28CM02 is now online**, with 55,018,344,448 bytes free at this check. Its completed 25 November Exchange refresh marker and independent/verification manifests remain present. This is marker/metadata observation, not a new full-file hash or restore. Source now holds newer 26/27 November increments; these were not represented as independently copied. Reserve remains 30 GiB; prioritize a separate immutable Exchange refresh within available capacity, then evaluate the remaining critical chains. Inspect existing workers/locks and source backup activity before starting.

Earlier user-requested work in this thread renewed four Windows management certificates through **28 December UTC**, verified fresh RDP/WinRM and DC LDAPS bindings, packaged 26 public certificates on V28CM02 and passed seven live V28 TLS tests with revocation checking. Server/CA private keys stayed on their servers. Corrected lifetime-inappropriate/retired-leaf dashboard alerts; zero certificate alerts does not imply zero vulnerabilities. V28's scoped domain DNS and CA host TCP80 rule were corrected for its current VPN address; no gateway firewall change. The portal's Network tab now has protected UniFi usage graphs above Starlink, and the user-authorized single-account password-expiry exemption was applied. These changes did not resolve the outstanding patch/lifecycle/storage findings.

[Dated evidence](evidence/2026-11-28-continuation-review.json). Automation remains active because remediation is incomplete.


## Recovery milestone — 25 November 2026, 13:52 UTC

**All21files/218,525,913,088bytes across the seven planned independent VM backup sets are verified.** APP01's final increment completed13:03:41UTC; independent-manifest/worker-SHA256-ledger and destination metadata audit passed13:47:08UTC for APP01, EX01, DC01, DC02, SEC01, TWITCH01 and ChatGPT01. This is not a new full-file rehash. The final copy worker is terminal; no transfer restart is needed.

A native standalone restore extraction of TWITCH01's latest copied22November recovery point completed13:52:14UTC with exit0 on physical V28CM02. The hash/publisher-verified Veeam tool reconstructed the full24GiBdisk plus VM configuration in a private local test directory. No Linux helper appliance, guest boot, hypervisor registration, filesystem mount or application check was performed. Restored files retained privately; destination free41,404,989,440bytes, above30GiBreserve. **One full native extraction passes; full-host and guest/application recovery testing remain incomplete.**

Fresh ESXi device failure counters remain87/50/35,7752failed blocks read; stable counters do not resolve the historical AHCI/storage-path fault. No production software/service/network or credential change. Continue recovery validation and supported remediation; storage assessment, ESXi exact hardware/licensing path, Exchange entitlement, Veeam helper fix requiring authenticated download, and documented residual findings remain open. [Dated evidence](evidence/2026-11-25-1352-independent-recovery-complete.json).

## Isolated restore boot and inventory refresh — 25 November 2026, 16:14 UTC

**TWITCH01's independent restored VM reached its normal Ubuntu26.04.1LTS login prompt and then shut down through guest ACPI.** Existing VirtualBox7.2.22 on physical V28CM02 ran only the extracted test disk,2GiB/2CPU, with all8network adapters disabled. The ESXi VMFS descriptor was unsupported by VirtualBox; a separate desktop monolithicFlat descriptor was created, preserving the original. A second test with VBoxVGA/oneSATAport resolved console visibility; VirtualBox/NEM timing/display differences limit performance conclusions. Final test state is verified powered off. No production VM, application or network change. Guest authentication, application/network recovery and full-host recovery remain untested. [Boot evidence](evidence/2026-11-25-isolated-boot-test.json).

Authenticated inventory refresh at16:09UTC reports **3,261indexed findings:55Critical,1,015High,1,541Medium,201Low,449unrated**. Critical groups:Exchange39,kernel14,Veeam base-MSI inventory2. Compared with23November, exactly4Critical rows disappeared, all SEC01 image6.8.0-151 at the same installed version for CVEs72329/89654/63978/63979, previously reviewed against vendor fixed thresholds; no new Critical identity. This is scanner/vendor reconciliation, not a package change in this turn. The1,037total-row decline is not treated as1,037new fixes. Coverage gaps and vendor-no-fix/lifecycle findings remain. [Inventory evidence](evidence/2026-11-25-inventory-refresh.json).

All5monitoring groups healthy at16:14:50UTC. Newer Exchange increments for23–25November total13,259,997,184bytes; retained test disk leaves41,476,616,192bytes free, insufficient to add these while preserving30GiBreserve. Explicit cleanup approval requested for only the temporary24GiBrestored test disk; originals and evidence will be retained. Do not delete while approval is pending. Storage diagnosis/repair, supported ESXi/Exchange entitlement paths, authenticated Veeam helper fix and other residual work remain open.

## New storage-path fault; Exchange refresh completed — 27 November 2026, 10:28 UTC

**Disruptive-maintenance hold remains: affected SSD/path PHYM816201EH1P9DGN counters increased87→88failed commands and50→51failed reads; failed writes35 and failed blocks read7752unchanged.** Authenticated vmkernel context records26November11:26:56UTC AHCI Port IRQ exception, device/comreset, internal-command error and failedSCSI0x28 to this exact drive (H0/D2,sense4/44). This is a new dated storage-path incident, not merely an old counter. SSD/cable/controller/power/driver root cause remains undetermined. No drive reset, tuning, repair, firmware operation or reboot attempted. [Evidence](evidence/2026-11-27-storage-path-recurrence.json).

All5monitoring groups healthy at10:26:13UTC and Veeam Backup/Mount running; these do not clear the physical fault. Latest native Veeam session27November07:00–07:11:49UTC: all8VMtasksSuccess,noactive session. Repository remains on affected ESXi storage, so this is not independent protection.

Corrected the stale prior transfer status: the25NovemberExchange refresh worker completed20:05:47UTC with all4files independently SHA256verified; this was authenticated on25November21:11UTC. No transfer is still presumed active. Today V28agent is offline(last seen~32hours); current destination retention/newer independent copies cannot be checked. Do not restart completed copy workers. Reopen Desktop Commander/leave V28awake and reconnect existing VPN if needed, then prioritize fresh independent recovery and physical storage-path inspection/replacement planning.

User is considering licensing for~100remote company users, including Exchange Online; no purchase, migration, mail-flow or DNS change has been authorized. Existing Exchange/ESXi entitlement/compatibility, Veeam authenticated helper fix and other residual findings remain open. No new vulnerability scan was performed in this check;25November's3261/55Critical counts remain a dated observation.

## Current decision and scope

Supported Linux, application and several Windows updates have completed and passed their stated checks. **Further disruptive maintenance is held because ESXi storage failure counters increased and current independent VM recovery is incomplete.** Exchange and ChatGPT01 still have pending Windows activation. ESXi 7 remains unsupported; a supported upgrade needs recovery, hardware/driver certification and a licensed upgrade path.

The independent physical destination is V28CM02, reached through its restored SkyGrid WireGuard tunnel. The user authorized continuing seven critical VM chains and targeted GAME recovery, and confirmed no additional storage is available. The four-hour continuation automation remains active; inspect existing workers before actions and remove the automation when the goal is fulfilled or the user stops it.

| Target | Verified patch/result | Remaining work or limitation |
|---|---|---|
| APP01 | Kernel 7.0.0-44 active; Nextcloud/Gitea/PostgreSQL/Redis updates complete; 8 containers running at validation | Independent three-file set verified; physical datastore fault |
| GAME01 | Kernel 7.0.0-44 active; Pelican rc.4/Wings rc.3; both game routes validated | Full VM chain excluded for capacity; targeted artifacts independently verified, selected-file tests passed |
| TWITCH01 | Kernel 7.0.0-44 active; both miners 2.6.0 | Account 1 needs its pre-existing Twitch sign-in; account 2 logged in at validation; independent file set verified |
| SEC01 | Kernel 6.8.0-151 active; Wazuh central 4.14.10, cluster green at validation | Python Pro ESM fixes/Ansible applicability, residual kernel findings; independent file set verified; boot recovery untested |
| CA01 | Kernel 6.8.0-151 active; current Smallstep releases; native CA health passes | No Wazuh agent; current software version is not a full vulnerability assessment |
| DC01/DC02 | Windows build 20348.5870; Tools 12.5.5; replication zero failures at validation | Internal LDAPS still accepts TLS 1.0/1.1; independent file sets verified; boot recovery untested |
| EX01 | Tools 12.5.5; cloudflared 2026.11.1; MAPI passed and queue empty at 05:28 UTC | Windows build 20348.5761 pending November activation; Exchange 2019 CU15/SE entitlement and supported patch path unresolved |
| UTIL01 | Windows 26100.33822 activated; PostgreSQL 15.20; Node 24.22.3; .NET 8.0.34; Veeam protection restored | .NET 8 lifecycle/migration; Veeam old installer inventory; no full VM restore test |
| ChatGPT01 | Tools 12.5.5; Node 24.22.3; Python 3.15.2 already current | Build 26300.9711; downloaded KB5132061 targets 26300.9974, pending controlled reboot/control continuity |
| EDGE01 | Oracle kernel 7.0.0-1016 active; Caddy 2.11.9; public game paths restored | Outside Wazuh agent coverage; configuration recovery is not a full cloud VM restore |
| ESXI01 | Existing 7.0 U3w build 24784741 is latest 7 build checked in this window | Unsupported lifecycle, active storage incident, recovery/hardware/license prerequisites; no upgrade performed |
| ROOTCA01 | Intentionally offline under existing runbook | No blind power-on; offline patch/coverage review remains separate |

## Completed component changes

| Component/targets | Before | Verified result |
|---|---|---|
| APP/GAME OS | Kernel 7.0.0-43 | 7.0.0-44 activated |
| TWITCH OS | Running 7.0.0-42; 43 installed | 7.0.0-44 activated |
| CA/SEC OS | Running 6.8.0-147; 149 installed | 6.8.0-151 activated |
| Wazuh manager/indexer/dashboard | 4.14.9 | 4.14.10-1, ordered indexer → manager → dashboard upgrade |
| All 7 enrolled remote Wazuh agents | 4.14.9 | 4.14.10; identities/configuration retained, original repository/hold policy restored |
| Nextcloud | 34.0.4 | 34.0.6.2; custom SMB extension and LDAP trust preserved |
| Gitea | 28.1.0 | 28.4.0; custom LDAP trust preserved |
| APP PostgreSQL container | 16.15 | 16.16 |
| APP Redis container | 7.4.11 | 7.4.12 |
| Pelican Panel | 1.0.0-rc.3 | 1.0.0-rc.4 |
| Wings | 1.0.0-rc.2 | 1.0.0-rc.3 |
| Both Twitch miners | 2.5.0 | 2.6.0, sequential stopped-volume recovery/recreation, settings/mounts retained |
| EDGE Caddy | 2.6.2 | 2.11.9; host reboot activated 7.0.0-1016-oracle |
| UTIL/ChatGPT Node.js | 24.22.1 | 24.22.3, official OpenJS-signed MSI verified |
| UTIL .NET Core/ASP.NET Core/Windows Desktop | 8.0.33 | 8.0.34; official Microsoft SHA512/publisher verification; old 8.0.33 versions no longer in runtime list |
| EX cloudflared | 2026.10.7 | 2026.11.1; Cloudflare signature/hash checked, service command preserved |
| All five Windows VMware Tools | 12.5.4 on DCs/UTIL, 12.5.1 on EX/ChatGPT | 12.5.5 build 25704436; official Broadcom signature/hash checked |
| UTIL PostgreSQL | 15.19 | 15.20, same-major supported Veeam procedure; GIN index rebuilt |
| UTIL Windows | Pending KB5131080 | Build 26100.33822, postboot verified 05:37 UTC; no OS update/pending reboot in 05:43 UTC online scan |
| Five Windows Defender instances | Earlier signatures | 1.463.426.0 / Normal at 05:43–05:48 UTC; definition servicing remains ongoing |

Guacamole client/server 1.6.0 and Authelia 4.39.28 publisher registry manifests matched deployed image digests; no unnecessary replacement. Minecraft runtimes were Temurin 21.0.13+9 and 25.0.5+8. CA01 step-ca 0.30.2 and CLI 0.31.0 match the publisher's latest release metadata checked 23 November. These checks establish the stated version alignment, not absence of all embedded dependency vulnerabilities.

Linux evidence now includes all six hosts and exact before/after versions, including Wazuh agents and GAME's new acl 2.3.2-2 recovery helper. Total installed/new-version differences: **159 across six hosts**. Counts are package differences, not distinct vulnerabilities fixed.

### Automatic cleanup correction

The 14:14 UTC audit found **four removed older headers/tools packages on each of APP/GAME/TWITCH/CA/SEC**, 20 package removals total relative to the recorded baseline. APT/dpkg logs attribute them to the existing /usr/bin/unattended-upgrade on 23 November. No manual autoremove or extra cleanup was performed in this maintenance continuation. Earlier broad “no removals” checkpoint wording is superseded.

Running and fallback boot images remain installed: 7.0.0-44 plus 43 on APP/GAME/TWITCH, and 6.8.0-151 plus 149 on CA/SEC. No active apt/dpkg command was returned by the removal audit. Fresh package audits were clean and no failed systemd units were listed. Exact removed names appear with each host's package evidence below.

## Service and dependency validation

- APP: controlled rollout completed; database/Redis, authenticated Gitea API, LDAP and Nextcloud checks passed. Original custom trust/SMB features retained. Anonymous Gitea version HTTP 403 is intentional, not an authenticated-service failure.
- GAME: panel environment/plugins, server/node limits, schedules, six-backup retention and ATM's 12 GiB heap retained. Authenticated Wings and required-TLS SMTP authentication passed; no extra test email sent in this sweep. Both public Minecraft status handshakes passed at roughly 118–120 ms from the administration location, LAN roughly 2–8 ms, zero players during those probes. This does not measure peak-player TPS.
- EDGE: reboot exposed Oracle netfilter-persistent legacy rejection rules overriding the intended transit. Seven precise live/persistent allowances restored WireGuard and game paths while retaining default-drop/rejection policy and metadata protection. Public game TCP 25565/25566 passed afterward. Public Git/auth, drive/games/security, mail OWA/Autodiscover and miner routes returned their expected success/redirect/authentication responses; portal response varied by client/Cloudflare policy.
- Exchange: pre-existing Store/RPC condition recovered with a Health Manager-only restart; Store/Transport remained running. GuestOps-local MAPI test at 05:28 UTC passed, queue empty. A WinRM Exchange-management attempt failed AD credential delegation; it was not treated as a new mailbox outage or invalid vault credential. Pending reboot still prevents claiming RPC mitigation activation/recurrence prevention.
- UTIL: all 17 originally running Veeam services restored after PostgreSQL maintenance; nightly job and encrypted configuration-backup schedules restored, fresh encrypted configuration backup Success. Online Windows scan completed; temporary maintenance startup/install tasks disabled after success.
- Monitoring: all five service groups healthy in the 11:07:58 UTC UTIL-local validated HTTPS observation. A prior direct workstation probe timed out while the same probe on UTIL passed; no universal monitoring outage inferred. Aggregate storage health does not clear device errors.
- AD/TLS: DC replication returned zero failures at post-update validation. At 14:02–14:03 UTC, all four live Windows WinRM 5986 endpoints served renewed management certificates and passed hostname/chain checks **with revocation checking explicitly enabled**, negotiating TLS 1.3. UTIL/DC leaves expire 22 December UTC, EX 23 December. Three renewal tasks last result 0; EX renewal service Running. [Public TLS evidence](evidence/2026-11-23-management-tls-renewal.json).
- CA: native step ca health with configured root returned ok; issuer/nginx active. CA's own native 9443 API certificate separately produced Schannel CRYPT_E_NO_REVOCATION_CHECK. No TLS bypass applied. This revocation-availability limitation is distinct from the four successfully validated enrolled Windows leaves.
- Public mail/Git reject TLS 1.0/1.1 and accept 1.2 in the recorded probes. Internal DC LDAPS still accepts 1.0/1.1; compatibility-aware hardening remains open.

### UTIL PostgreSQL and SMTP details

The official EnterpriseDB 15.20-1 installer completed with exit 0. A first GIN-rebuild command lost identifier quotes through Windows PowerShell native argument handling and failed; Veeam protection was restored, then a targeted SQL-file retry passed while services were stopped. **The installer was not repeated.** A preparation restart also required reconnecting Veeam PowerShell before restoring jobs; recovery passed. Postboot actual SQL 15.20 and Windows build 26100.33822 were independently queried.

The existing SMTP bridge 10.90.0.2:2526 → 192.168.1.152:25 needed IP Helper refresh after boot; SMTP 220 verified. The scoped **SkyGrid SMTP Bridge Startup Check** waits for the existing WireGuard address, validates the exact existing rule, refreshes IP Helper only when listener absent, and checks 220. Live execution passed; its startup trigger has not been tested with another reboot. No mail routing change.

## Storage incident and ESXi upgrade prerequisites

Affected SSD/path **PHYM816201EH1P9DGN** rose from 64 failed commands /31 reads /31 writes at 23:00 UTC on 22 November to **87/50/35**, failed blocks read 7,752, at 05:52 UTC on 23 November. Rechecks through approximately 13:59 UTC remained unchanged. Current authenticated vmkernel tail contains 23:28 UTC device quiescing and failed WRITE10 commands with host status 0x8 on that device; another SSD showed transient latency warnings.


Expanded context for the known incident shows vmw_ahci ABORT at23:27:59UTC, VIRT_RESET at23:28:00UTC, queued READ/WRITE cancellations, and VMFS heartbeat timeout/reclamation through23:28:05UTC. The collected log's last line was23November07:13UTC; this is incident context, not a new14:31fault or proof of no later events. [Broadcom's status reference](https://knowledge.broadcom.com/external/article?legacyId=1029039) identifies H:0x8 as host reset; its [AHCI abort guidance](https://knowledge.broadcom.com/external/article/390700/the-system-is-experiencing-a-prolonged-d.html) calls for hardware-path diagnosis. These observations support the storage-path investigation, **not a confirmed NAND diagnosis**. No timeout, queue-depth, driver, SMART, controller or power setting was changed.

A controlled SMART-query sample left counters unchanged, so the new increase was not reproduced as a collector artifact. SMART Health OK and normalized media-wear 100 do not establish remaining life or clear observed I/O faults. NAND, controller, cable/power and driver causes remain undistinguished. No counter reset, disk clean/erase, forced power operation or offline test was used.

Other disk counters at the recorded recheck: Samsung boot 2/0/0; Intel ...006C 3/0/1; ...00CQ 5/2/1; ...00E6 2/0/0. All four Intel exact-model SSDSC2KG019T7R drives report OEM DL5C, matching [Dell package V141M](https://www.dell.com/support/home/en-us/drivers/driversdetails?driverid=v141m). This is an OEM-package match, not proof of physical repair or no newer firmware. No retail firmware substituted. Samsung inquiry shows only 1B6Q; full ATA firmware applicability remains unverified.

Live ESXi inventory: Precision 5820 Tower, Xeon W-2235, BIOS 2.50.2 (firmware release 31 July 2026), ne1000 0.9.0 on Intel I219-LM PCI 8086:15e3/subsystem 1028:0738; AHCI 8086:a282 uses vmw_ahci, VMD 8086:201d uses iavmd. [Hardware evidence](evidence/2026-11-23-esxi-upgrade-hardware.json).

[Dell's supported OS list](https://www.dell.com/support/home/en-us/drivers/supportedos/precision-5820-workstation) does not list ESXi. Exact target-release Broadcom system/controller/NIC certification is unproven; a different I219-LM variant listing is insufficient. Follow [Broadcom's compatibility procedure](https://knowledge.broadcom.com/external/article/381824/checking-vmware-esxi-host-compatibility.html). Do not force hardware overrides or replace existing backup-capable licensing with a restricted free edition. BIOS version review is now current: Dell's HTTPS CatalogIndexPC manifest2026.11.20 links a model-specific Precision5820/08B1 catalog2026.11.18. Its CAB SHA25636d9bc54df29581d43716252e2885b207f25bab44e53976479d136c49a6dab29 matches the index. The highest BIOS entry is2.50.2 (package6JP6Y, released25August2026), matching the installed firmware. No BIOS update is indicated by that catalog and no flash was performed. The earlier June generic catalog was correctly rejected as stale. [Dated catalog evidence](evidence/2026-11-23-dell-bios-applicability.json). This does not establish ESXi system/controller/NIC certification.

## Independent recovery: exact scope and limits

Veeam job session 4fa89228-ee04-4d48-97dc-f0eca5476920 completed 23 November 00:16:32 UTC with Success for all eight tasks. Its repository shares affected ESXi storage; native success alone is not independent recovery or a restore test.

Seven frozen VM chains comprise **21 files /218,525,913,088 bytes (~203.5 GiB)**. GAME full VM chain is excluded because all eight required approximately 333 GiB against roughly 273 GiB free on V28. User approved the seven-chain/targeted-GAME approach. Frozen source manifest SHA256: **87c08b26666f9c6314be424cac9f9a180949e376879d653a954dd83fb8bf8c2b**. VBM metadata ZIP 72,031 bytes, SHA256 **fa70dda3012c9a01ef9a943350e3f7027e83126ee4bba25b6441423602e22250**, independently verified on V28.

| Independent artifact | Verified result | Recovery limit |
|---|---|---|
| SEC01 full VBK, 21 November | 13,726,748,672 bytes; SHA256 5c0515e13c0e077cea27b20ece8113fb467e4c939e1c112d004c1989cf599450; verified 14:11:28 UTC | Incrementals still copying; no isolated VM restore |
| ATM backup 50 | 7,275,533,228 bytes; SHA256 78ffa6ea46a8c7a6a397688e789d8120b5d8c1277be5c46a3b37dbf859ec1b7e; destination verified 10:39:44 UTC | Targeted game archive, not full GAME VM |
| BRC backup 51 | 233,268,784 bytes; SHA256 34e62ff7161f5fbe3fce81d756455b3c673ea10137a75f2fb9077ff4a355cf1a | Targeted game archive |
| GAME runtime/Panel configuration | 1,866,211 bytes; SHA256 3d7582c59b9653fa8201f0372661b27e077663687ed42d8ad470637ba05805e5 | Protected targeted configuration |
| UTIL PostgreSQL recovery ZIP | 134,892,817 bytes; SHA256 50821296872b768c0ea9c2d6b2a47ec64a1a02242e950a1bbf57ec032ef48fa5; independently checked 05:25 UTC | Targeted engine/Veeam rollback, not full UTIL VM |
| EDGE configuration archive | 693,747 bytes; SHA256 3c5e4cf668760ceb55ca4d4f6d6e62b16e2452227ebc651fee1ea4bea28e92a5; matched on UTIL | Configuration recovery, not independent physical cloud VM restore |

Both Minecraft source archives passed whole tar/gzip checks and included world/level.dat. Destination selected-file restores also passed: BRC 13:59:07 UTC, ATM 14:03:32 UTC. Five files extracted to separate SYSTEM/Administrators-only directories; full bounded level.dat gzip/NBT parsing passed (36 and 230,486 nodes), JSON parsed and archived EULA/server-port property verified. **Not a full-world boot or VM restore test.** Production servers/worlds unchanged.

The UTIL ZIP's 11 required members and contained stopped-cluster archive SHA256 **28bd7def8ae8405c29b8d5996da0cc1845f5c43b7b41b654e1e7c4b9e7ac10fa** matched; logical dump TOC had 10,038 entries. Original permissions, registry, exact service/job states and encrypted configuration recovery retained.

### Standalone recovery-tool check — 23 November, 14:25–14:27 UTC

Copied the two Windows extraction utilities from the installed Veeam product to physical V28 through existing encrypted SMB. Source and destination publisher signatures and individual hashes passed. Tool archive:4,042,796bytes, SHA256c1b3884bd7f19f84e5117e80c2d044c9f4cdc261e84026fcf43ee775b91726e8. CLI Extract.exe reports12.3.2.3617, GUI extractor12.3.2.4934; exact versions are retained rather than normalized. The [Veeam12 standalone utility](https://helpcenter.veeam.com/archive/backup/120/vsphere/extract_utility.html) ran on V28 and enumerated the independent SEC01 full backup successfully (exit0), finding SKYGRID-SEC01,120GiB,21November restore point. No backup server interaction was needed for this metadata read.

Resource preflight: V28 has approximately32GiB physical RAM,22GiB free memory and255,371,792,384bytes free disk at observation. SEC's virtual disk is120GiB. Retaining a full-size extraction alongside all outstanding chain copies and the30GiB reserve is not covered by the capacity plan; no full disk extraction or VM boot was started. Metadata enumeration proves format metadata is readable, **not validation of every backup block or successful VM restoration**. Full integrity/isolated-restore testing remains open. Verified tools stay in the restricted V28 Veeam/ExtractTools12 directory for recovery.

At14:27UTC both original copy workers remained live; SEC incremental reached490,733,568of621,916,160bytes after its base-file verification. No new production installer, reboot, hypervisor feature, service or network route was added in this step.


### Frozen-chain reconciliation — 23 November, 14:31 UTC

The exact frozen21-file manifest is now preserved independently on V28 with matching SHA25687c08b26666f9c6314be424cac9f9a180949e376879d653a954dd83fb8bf8c2b. A reviewed local audit joins approved worker SHA256 ledgers to that manifest and verifies destination presence, length and no later modification time. It does not rehash every file again or replace VM restore testing. **SEC has2of3files verified; no complete latest VM chain yet.** [Dated chain evidence](evidence/2026-11-23-1431-independent-chain-audit.json).

| VM | Verified files | Required files | Frozen chain bytes |
|---|---:|---:|---:|
| ChatGPT01 | 0 | 3 | 58016333824 |
| SKYGRID-APP01 | 0 | 3 | 51708035072 |
| SKYGRID-DC01 | 0 | 3 | 13778890752 |
| SKYGRID-DC02 | 0 | 3 | 15527100416 |
| SKYGRID-EX01 | 0 | 3 | 36500758528 |
| SKYGRID-SEC01 | 2 | 3 | 32250572800 |
| TWITCH01 | 0 | 3 | 10744221696 |

The audit is saved privately on V28 as Veeam/independent-chain-audit.ps1 with chain-audit.current.json. It starts no copy worker and adds no scheduled task or network listener. Existing workers remain the only transfer controllers.

### Active transfer and cleanup controls

Original SMB worker failed 02:21 UTC and world HTTPS transfer stopped 02:20 when V28's tunnel disappeared. The user restored it; connectivity verified 05:44. No restart based solely on an observer timeout.

Existing V28 stream workers: **A PID 20556** (EX→DC01→DC02→APP) and **B PID 17156** (SEC→TWITCH→ChatGPT), launched 05:50 UTC; creation times/live CPU/progress checked before actions. At 14:18 UTC A had 14,399,045,632 bytes of EX's 25,461,567,488-byte base file; B had 205,520,896 bytes of SEC's 621,916,160-byte incremental after verifying its base. Temporary keep-awake PID 15456 watches the exact workers and releases its process-scoped request on exit.

Encrypted SMB3 transfer uses a frozen manifest, sequential resumable partials, 30 GiB reserve and whole-file SHA256 before final rename. Earlier incomplete/preallocated Robocopy destinations are retained as .failed-prior-copy and are not counted verified. Source manifest/per-file hashes must remain valid across scheduled backup/retention runs. Read-only Veeam review 13:53 UTC: schedule enabled, no running session, RetainCycles 14/RetentionType 0, synthetic-full settings enabled; no schedule/retention changes.

VMware HTTPS read links were short-lived, CMS-encrypted for V28 and certificate-pinned from a validated TLS source. The endpoint ignored Range, so interrupted ATM restarted rather than byte-resuming. Completed ATM worker exited. No new public port/login key.

GAME temporary artifact/traverse ACLs were restored 11:08:50 UTC; exact saved-baseline equality across 12 paths verified and fallback timer stopped. Do not regrant unnecessarily. SGRecovery22 remains a read-only encrypted-SMB transfer account, secret only in RECOVERYTRANSFER22 vault record, expires 30 November. Disable/remove owned share/read grant after all VM files validate. Preserve CMS recipient private key only on V28.

Private operational locations:
- Linux patch recovery: /var/backups/skygrid/patch-sweep-20261122; Wazuh cold indexer data and configuration/manager archive retained under its wazuh subdirectory. These local rollback artifacts alone are not independent recovery.
- APP rollback: /var/backups/skygrid/app-update-20261122, stopped application archive plus PostgreSQL dump.
- Pelican/miners: /var/backups/skygrid/pelican-update-20261122 and /var/backups/skygrid/twitch-update-20261122.
- GAME artifacts/ACL baseline: /var/backups/skygrid/game-recovery-20261122.
- UTIL controllers/results: C:\\ProgramData\\SkyGrid\\Maintenance\\PatchSweep-20261122.
- V28 recovery/verified ledgers: C:\\ProgramData\\SkyGrid\\Recovery\\PatchSweep-20261122.

No passwords, private keys, signed read URLs, runtime environments or decrypted configuration archives are included in Git.

## Refreshed vulnerability findings

At approximately 13:50 UTC, Wazuh reported **4,298 findings:59 Critical,1,226 High,1,841 Medium,304 Low,868 unrated**. Seven guest agents plus SEC central version 4.14.10. Prior checkpoints were 7,497 total/102 Critical before updates, temporary 18,437/566 after inventory expansion, then 9,312/115. Different feed/inventory scope and retained packages prevent treating count deltas as distinct CVEs fixed. No suppression, inventory/registry falsification or blanket CVE closure.

[Current row reconciliation](evidence/2026-11-23-1351-critical-reconciliation.json) and [all-severity aggregation](evidence/2026-11-23-1351-all-severity-summary.json):

| Critical rows | Assessment |
|---:|---|
|39|Exchange component/language-pack inventory across CVE-2026-55008,69356,69641; supported SE/entitlement path unresolved|
|2|Veeam inventory 12.3.2.3617; BackupSvc and MountSvc binaries both 12.3.2.4934, above checked vendor fixed builds; inventory discrepancy remains visible|
|4|Retained older kernel versions below individually checked Canonical fixed versions|
|4|Kernel versions meet checked Canonical fixed thresholds; scanner mismatch remains visible|
|2|CVE-2021-3773; one running SEC kernel and one fallback; Canonical no-upstream-fix|
|8|New CVE-2026-99287 package rows; vulnerable vendor status, current Xen backend prerequisites not observed|

For CVE-2026-99287, [Canonical](https://ubuntu.com/security/CVE-2026-99287) still records vulnerable packages. [Xen XSA-532](https://xenbits.xen.org/xsa/advisory-532.html) describes a Xen network-backend path. At 13:52 UTC APP/GAME/TWITCH/SEC reported VMware, /proc/xen absent, no Xen module loaded, backend built as a module. Limited current applicability is an inference from those prerequisites, **not a patched-package claim**.

High rows: 972 kernel,247 Exchange,4 Veeam installer-inventory,3 SEC tools. SEC enabled repository candidates equal installed ansible-core 2.16.3-0ubuntu2, python3-pip 24.0+dfsg-1ubuntu1.3 and python3-wheel 0.42.0-2. Canonical's [Ansible assessment](https://ubuntu.com/security/CVE-2026-11332) remains Needs evaluation; malicious Galaxy role/dependency installation is the trigger. [Pip](https://ubuntu.com/security/CVE-2025-66418)/[wheel](https://ubuntu.com/security/CVE-2026-24049) fixes are listed through Ubuntu Pro ESM. SEC is not attached; account availability was requested, tokens to remain in the vault. No system-pip overwrite/untested Ansible major upgrade.

ESXi, EDGE, ChatGPT and CA are outside enrolled Wazuh coverage; offline ROOTCA remains a separate gap. Current versions/service probes on those hosts do not establish zero vulnerabilities. Lower-severity/kernel applicability and application/container embedded dependencies require continued assessment.

### Full kernel applicability review — 23 November, 14:43–15:04 UTC

Reviewed **3,814 kernel finding rows /1,087 CVEs across all severities** against the official Ubuntu CVE Tracker at commit **dda032ff88b24c03d56fc60f513274886e32bd67** (commit time14:40:17UTC). Every CVE was present. The source uses generic linux package status for Ubuntu26.04/resolute and24.04/noble; other kernel variants were not substituted. Strict numeric kernel version comparison was used only for released fixed versions. Vendor pending, deferred, ignored and unevaluated states remain explicit.

[Per-host/package/CVE assessments](evidence/2026-11-23-all-kernel-assessment.json) preserve all3,814rows in grouped form; [deduplicated vendor matrix](evidence/2026-11-23-all-kernel-vendor-matrix.json) records both release statuses and source paths at the pinned commit. [Live-page cross-check](evidence/2026-11-23-kernel-source-crosscheck.json): all322sampled release-state/fixed-version comparisons matched. Two individual page fetches failed in the partial page collection; the full tracker contained all CVEs. The redundant page collector was intentionally stopped after this complete-source check, and a local superseded marker prevents accidental resume. Git snapshot acquisition completed; no vendor collection worker remains active.

| Vendor/version assessment | All kernel rows | Running-kernel rows |
|---|---:|---:|
|Released fix version satisfied|1,015|1,012|
|Vendor not affected|22|11|
|Older than released fix|1,009|0|
|Vulnerable, no released fix|1,140|570|
|Fix pending/work in progress|218|109|
|Fix deferred|216|108|
|Needs evaluation|162|81|
|Ignored, requires individual review|22|11|
|No upstream fix|10|5|
|Total|3,814|1,907|

Thus **none of the reviewed running-kernel rows is below a released fixed-version threshold in this snapshot**. That is not a vulnerability-free result:884running-kernel rows still have pending/no-fix/deferred/ignored/unevaluated status. Counts include duplicate CVEs across hosts and installed versions, not distinct exploitable vulnerabilities. The1,009below-fix rows are non-running fallback packages; do not delete rollback kernels merely to lower counts while recovery/storage is unresolved. The individual Xen runtime-prerequisite assessment above remains separate from this package/vendor review.

### Remaining indexed groups and Linux tools

A repeated total-count query at14:54UTC retained4,298findings. The indexed scope reconciles as follows; it does not include unenrolled systems:

| Finding group | Rows | Remaining assessment |
|---|---:|---|
|Generic kernel images|3,814|Full vendor/version review above|
|Exchange components/language packs|468|39Critical/247High/182Medium; supported product/SE entitlement and activation path unresolved|
|Veeam installer inventory|6|2Critical/4High; inventory/runtime discrepancy; service-build assessment as recorded above|
|Python tools on SEC/APP|5|2High/3Medium; ESM Apps fixes listed, neither host attached to Pro|
|Ansible/Ansible Core on SEC|5|1High/4Medium; Canonical public and ESM status both needs-triage|
|Total|4,298|No suppression or inventory editing|

[Exact non-kernel Linux tool evidence](evidence/2026-11-23-nonkernel-tool-review.json) distinguishes scanner upstream versions from actual dpkg revisions and public from ESM Apps status. SEC affected Python rows:wheel CVE-2026-24049; pip CVE-2025-66418,66471 and2024-35195. APP python3-pip-whl adds CVE-2025-66471. Fixed ESM package versions are recorded in the evidence. APP's installed/enabled-repository candidate is25.1.1+dfsg-1ubuntu2; sanitized live Pro check confirms unattached, as already observed on SEC. Pro-account availability remains unanswered; no token or subscription was invented.

Ansible findings are CVE-2026-11332,2025-14010,2024-11079,8775 and9902. Actual SEC packages are ansible9.2.0+dfsg-0ubuntu5 and ansible-core2.16.3-0ubuntu2; Canonical still marks these CVEs needs-triage, including ESM Apps. An upstream replacement requires an isolated compatibility/rollback assessment for the existing automation before cutover. No system-pip overwrite, production tool replacement, package removal or service restart was performed in this review.


## Residual blockers and ordered next actions

1. Finish and hash-verify seven independent VM chains; preserve source identity and perform format/integrity validation and an isolated restore test with adequate healthy destination capacity.
2. Investigate/repair the SSD/path fault and protect the spanned datastore before extent removal or host maintenance. No extra storage is currently available. Stable counters do not prove repair.
3. Once recovery/storage/control continuity permit, activate EX/ChatGPT pending Windows updates serially; revalidate mailbox delivery, RPC mitigation, monitoring and administration access.
4. Confirm Exchange SE and vSphere 8+ upgrade entitlements/official media. Previously stated licenses were Exchange 2019 and vSphere 7 Enterprise Plus; do not infer current additional rights. November Exchange patch branch is SE-only.
5. Establish exact ESXi target hardware/driver/firmware certification and licensed backup compatibility; upgrade through the supported path without hardware overrides.
6. Address internal legacy TLS with dependency compatibility tests and rollback. Resolve .NET 8 lifecycle (ended 10 November), Veeam 12 support planning (ends February 2027), Pro ESM and vendor-no-fix cases.
7. Expand/verify missing vulnerability coverage, refresh inventory and reassess remaining rows. Repeat service validation after actual changes; never substitute missing coverage for a clean scan.
8. Remove temporary recovery account/share/grants when verified copies complete. Keep the active goal/report in progress until the full objective is proven complete.

## Installer provenance and retained checksums

Official-source/signature/hash checks preceded installation. Key recorded SHA256 values:
- Tools 12.5.5: 7b75c6bb26347828674f60988db75fa81cd12170ea847e03b2491d455384bc19.
- EnterpriseDB 15.20-1 (406,806,952 bytes): 105ccd558c9b7ae633f76910a32ba2c68e10a0f6a150a246c27122564db91c66.
- EX cloudflared: a92404494335ff48feaadd7ef89a7144465d9bd8e3c5316f0df722fe86b7d93e.
- Pelican archive: 7017c8ee2a91ed687994e2b94ce51b29487bfcae70d92861d7afcc0e0caf65af.
- Wings: 36d62d41d6112e9cc855e0f75fd6cd07c3e541363c5ddb74df48c297a1af8bf4.
- Miner 2.6.0 image digest: 47dac0948845d436dacc843a7f2eeffb14cedb2eb69e54bdf648a2be19513f99.
- Guacamole client digest: f344085e618bb05e22b964b0208dbd06d3468275bac70206f93805245e067b40.
- Guacd digest: 8974eaa9ba32f713daf311e7cc8cd7e4cdfba1edea39eed75524e78ef4b08f4f.
- Authelia digest: bd97cff4fcbf715b5ff1f9ae286afbe6033afce385302520b0368122d43a6f54.

## Vendor references

[Wazuh upgrade](https://documentation.wazuh.com/current/upgrade-guide/upgrading-central-components.html), [Exchange November updates](https://techcommunity.microsoft.com/blog/Exchange/released-november-2026-exchange-server-security-updates/4570368), [Exchange builds](https://learn.microsoft.com/en-us/exchange/new-features/build-numbers-and-release-dates), [ESXi builds](https://knowledge.broadcom.com/external/article?articleNumber=316595), [Veeam builds](https://www.veeam.com/kb4696), [Veeam PostgreSQL procedure](https://www.veeam.com/kb4386), [Veeam KB4771](https://www.veeam.com/kb4771), [Veeam KB4830](https://www.veeam.com/kb4830), [Nextcloud upgrade](https://docs.nextcloud.com/server/latest/admin_manual/maintenance/upgrade.html), [Gitea upgrade](https://docs.gitea.com/installation/upgrade-from-gitea/), [Smallstep CA](https://github.com/smallstep/certificates/releases/tag/v0.30.2), [Smallstep CLI](https://github.com/smallstep/cli/releases/tag/v0.31.0).

## Exact Linux package changes

[Refreshed machine-readable evidence](evidence/2026-11-23-linux-package-changes.json) contains exact host observation times, running kernels, before/after versions, removals and audit state. Five lab hosts observed around 14:14 UTC; EDGE evidence observed 06:03 UTC. Installation, activation, automatic cleanup and vulnerability closure are distinct.

### skygrid-app01

Observed 2026-11-23T14:13:57Z; running 7.0.0-44-generic; 26 package differences; package audit clean; no failed units listed.

| Package | Before | After |
|---|---|---|
| bpftool | 7.7.0+7.0.0-43.43 | 7.7.0+7.0.0-44.44 |
| distro-info | 1.15 | 1.15ubuntu0.1 |
| fwupd | 2.1.1-1ubuntu3.1 | 2.1.6-3ubuntu4~26.04.1 |
| libfwupd3 | 2.1.1-1ubuntu3.1 | 2.1.6-3ubuntu4~26.04.1 |
| linux-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-headers-7.0.0-44 | new | 7.0.0-44.44 |
| linux-headers-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-headers-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-headers-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-image-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-image-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-image-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-libc-dev | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-main-modules-v4l2loopback-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-main-modules-zfs-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-modules-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-perf | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-tools-7.0.0-44 | new | 7.0.0-44.44 |
| linux-tools-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-tools-common | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| python3-distro-info | 1.15 | 1.15ubuntu0.1 |
| python3-software-properties | 0.120.1 | 0.120.2 |
| snapd | 2.77.1+ubuntu26.04.2 | 2.78+ubuntu26.04 |
| software-properties-common | 0.120.1 | 0.120.2 |
| wazuh-agent | 4.14.9-1 | 4.14.10-1 |

Removed by existing unattended-upgrades: linux-headers-7.0.0-42, linux-headers-7.0.0-42-generic, linux-tools-7.0.0-42, linux-tools-7.0.0-42-generic.

### skygrid-game01

Observed 2026-11-23T14:13:57Z; running 7.0.0-44-generic; 27 package differences; package audit clean; no failed units listed.

| Package | Before | After |
|---|---|---|
| acl | new | 2.3.2-2 |
| bpftool | 7.7.0+7.0.0-43.43 | 7.7.0+7.0.0-44.44 |
| distro-info | 1.15 | 1.15ubuntu0.1 |
| fwupd | 2.1.1-1ubuntu3.1 | 2.1.6-3ubuntu4~26.04.1 |
| libfwupd3 | 2.1.1-1ubuntu3.1 | 2.1.6-3ubuntu4~26.04.1 |
| linux-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-headers-7.0.0-44 | new | 7.0.0-44.44 |
| linux-headers-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-headers-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-headers-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-image-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-image-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-image-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-libc-dev | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-main-modules-v4l2loopback-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-main-modules-zfs-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-modules-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-perf | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-tools-7.0.0-44 | new | 7.0.0-44.44 |
| linux-tools-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-tools-common | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| python3-distro-info | 1.15 | 1.15ubuntu0.1 |
| python3-software-properties | 0.120.1 | 0.120.2 |
| snapd | 2.77.1+ubuntu26.04.2 | 2.78+ubuntu26.04 |
| software-properties-common | 0.120.1 | 0.120.2 |
| wazuh-agent | 4.14.9-1 | 4.14.10-1 |

Removed by existing unattended-upgrades: linux-headers-7.0.0-42, linux-headers-7.0.0-42-generic, linux-tools-7.0.0-42, linux-tools-7.0.0-42-generic.

### twitch01

Observed 2026-11-23T14:13:57Z; running 7.0.0-44-generic; 15 package differences; package audit clean; no failed units listed.

| Package | Before | After |
|---|---|---|
| linux-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-headers-7.0.0-44 | new | 7.0.0-44.44 |
| linux-headers-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-headers-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-headers-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-image-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-image-generic | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-image-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| linux-main-modules-v4l2loopback-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-main-modules-zfs-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-modules-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-tools-7.0.0-44 | new | 7.0.0-44.44 |
| linux-tools-7.0.0-44-generic | new | 7.0.0-44.44 |
| linux-virtual | 7.0.0-43.43 | 7.0.0-44.44 |
| wazuh-agent | 4.14.9-1 | 4.14.10-1 |

Removed by existing unattended-upgrades: linux-headers-7.0.0-42, linux-headers-7.0.0-42-generic, linux-tools-7.0.0-42, linux-tools-7.0.0-42-generic.

### skygrid-ca01

Observed 2026-11-23T14:13:57Z; running 6.8.0-151-generic; 26 package differences; package audit clean; no failed units listed.

| Package | Before | After |
|---|---|---|
| distro-info | 1.7build1 | 1.7ubuntu0.1 |
| libnss-systemd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libpam-systemd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libsystemd-shared | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libsystemd0 | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libudev1 | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| linux-headers-6.8.0-151 | new | 6.8.0-151.151 |
| linux-headers-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-headers-generic | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-headers-virtual | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-image-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-image-virtual | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-libc-dev | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-modules-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-tools-6.8.0-151 | new | 6.8.0-151.151 |
| linux-tools-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-tools-common | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-virtual | 6.8.0-149.149 | 6.8.0-151.151 |
| python3-distro-info | 1.7build1 | 1.7ubuntu0.1 |
| snapd | 2.77.1+ubuntu24.04 | 2.78+ubuntu24.04 |
| systemd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-dev | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-resolved | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-sysv | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-timesyncd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| udev | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |

Removed by existing unattended-upgrades: linux-headers-6.8.0-147, linux-headers-6.8.0-147-generic, linux-tools-6.8.0-147, linux-tools-6.8.0-147-generic.

### skygrid-sec01

Observed 2026-11-23T14:14:02Z; running 6.8.0-151-generic; 29 package differences; package audit clean; no failed units listed.

| Package | Before | After |
|---|---|---|
| distro-info | 1.7build1 | 1.7ubuntu0.1 |
| libnss-systemd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libpam-systemd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libsystemd-shared | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libsystemd0 | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libudev1 | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| linux-generic | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-headers-6.8.0-151 | new | 6.8.0-151.151 |
| linux-headers-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-headers-generic | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-image-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-image-generic | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-libc-dev | 6.8.0-149.149 | 6.8.0-151.151 |
| linux-modules-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-modules-extra-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-tools-6.8.0-151 | new | 6.8.0-151.151 |
| linux-tools-6.8.0-151-generic | new | 6.8.0-151.151 |
| linux-tools-common | 6.8.0-149.149 | 6.8.0-151.151 |
| python3-distro-info | 1.7build1 | 1.7ubuntu0.1 |
| snapd | 2.77.1+ubuntu24.04 | 2.78+ubuntu24.04 |
| systemd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-dev | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-resolved | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-sysv | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-timesyncd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| udev | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| wazuh-dashboard | 4.14.9-1 | 4.14.10-1 |
| wazuh-indexer | 4.14.9-1 | 4.14.10-1 |
| wazuh-manager | 4.14.9-1 | 4.14.10-1 |

Removed by existing unattended-upgrades: linux-headers-6.8.0-147, linux-headers-6.8.0-147-generic, linux-tools-6.8.0-147, linux-tools-6.8.0-147-generic.

### skygrid-edge01

Observed 2026-11-23T06:03:56Z; running 7.0.0-1016-oracle; 36 package differences; package audit clean; no failed units listed.

| Package | Before | After |
|---|---|---|
| apparmor | 4.0.1really4.0.1-0ubuntu0.24.04.7 | 4.0.1really4.0.1-0ubuntu0.24.04.9 |
| caddy | 2.6.2-6ubuntu0.24.04.3 | 2.11.9 |
| cloud-init | 26.1-0ubuntu1~24.04.1 | 26.2-0ubuntu1~24.04.2 |
| distro-info | 1.7build1 | 1.7ubuntu0.1 |
| gir1.2-glib-2.0 | 2.80.0-6ubuntu3.9 | 2.80.0-6ubuntu3.10 |
| libapparmor1 | 4.0.1really4.0.1-0ubuntu0.24.04.7 | 4.0.1really4.0.1-0ubuntu0.24.04.9 |
| libaudit-common | 1:3.1.2-2.1build1.1 | 1:3.1.2-2.1ubuntu0.1 |
| libaudit1 | 1:3.1.2-2.1build1.1 | 1:3.1.2-2.1ubuntu0.1 |
| libglib2.0-0t64 | 2.80.0-6ubuntu3.9 | 2.80.0-6ubuntu3.10 |
| libgssapi-krb5-2 | 1.20.1-6ubuntu2.8 | 1.20.1-6ubuntu2.10 |
| libk5crypto3 | 1.20.1-6ubuntu2.8 | 1.20.1-6ubuntu2.10 |
| libkrb5-3 | 1.20.1-6ubuntu2.8 | 1.20.1-6ubuntu2.10 |
| libkrb5support0 | 1.20.1-6ubuntu2.8 | 1.20.1-6ubuntu2.10 |
| libnetplan1 | 1.1.2-8ubuntu1~24.04.2 | 1.1.2-8ubuntu1~24.04.3 |
| libnuma1 | 2.0.18-1build1 | 2.0.18-1ubuntu0.24.04.1 |
| libopeniscsiusr | 2.1.9-3ubuntu5.4 | 2.1.9-3ubuntu5.5 |
| libpam-systemd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libsqlite3-0 | 3.45.1-1ubuntu2.8 | 3.45.1-1ubuntu2.9 |
| libsystemd-shared | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libsystemd0 | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| libtraceevent1 | 1:1.8.2-1ubuntu2 | 1:1.8.2-1ubuntu2.1 |
| libudev1 | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| linux-tools-common | 6.8.0-149.149 | 6.8.0-151.151 |
| netplan-generator | 1.1.2-8ubuntu1~24.04.2 | 1.1.2-8ubuntu1~24.04.3 |
| netplan.io | 1.1.2-8ubuntu1~24.04.2 | 1.1.2-8ubuntu1~24.04.3 |
| open-iscsi | 2.1.9-3ubuntu5.4 | 2.1.9-3ubuntu5.5 |
| python3-distro-info | 1.7build1 | 1.7ubuntu0.1 |
| python3-netplan | 1.1.2-8ubuntu1~24.04.2 | 1.1.2-8ubuntu1~24.04.3 |
| snapd | 2.76.3+ubuntu24.04 | 2.78+ubuntu24.04 |
| systemd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-dev | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-resolved | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-sysv | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| systemd-timesyncd | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |
| ubuntu-pro-client | 37.2ubuntu~24.04.1 | 38ubuntu0~24.04 |
| udev | 255.4-1ubuntu8.18 | 255.4-1ubuntu8.19 |

No removals in this host's recorded difference.


## 2026-11-23 15:16 UTC — isolated Ansible compatibility preview

A separate private venv at `/var/lib/skygrid-security/staging/ansible-core-2.21.6-20261123` completed installation from ten PyPI SHA256/size-verified wheels using offline hash-pinned installation. pip dependency checks passed. Both existing security playbooks passed syntax checks. A read-only `/usr/bin/uname -r` probe using the existing inventory and SSH trust succeeded on SEC01 (Python 3.12; kernel 6.8.0-151), APP01, GAME01 and TWITCH01 (Python 3.14; kernel 7.0.0-44). The command module displayed CHANGED as its default status; the executed command only read the kernel release. Interpreter-discovery warnings remain advisory.

This is a staged core compatibility test, not a production migration or CVE closure. System Ansible packages, production executables, services and schedules remain unchanged; no update playbook ran. Core 2.21.6 supports the current controller Python; the newest core branch requires a newer controller runtime. Full production migration and rollback review remain outstanding.

Recovery workers A PID20556 and B PID17156 remain live with their original creation times. At 15:16 UTC Exchange base had received 16,429,088,768/25,461,567,488 bytes; SEC01 final increment 1,547,698,176/17,901,907,968 bytes, with two earlier SEC01 files verified. No seven-VM chain is complete yet. ESXi/Exchange disruptive maintenance remains on hold pending independent recovery and storage reassessment. Overall remediation remains incomplete.


## 2026-11-23 15:20 UTC — Veeam component and severity reconciliation

Authenticated live checks on UTIL01 found Backup, Mount and Transport service executables running at 12.3.2.4934, each with a valid publisher signature. These exceed the fixed-build thresholds for all six indexed Veeam CVEs (4165 or 4465); the indexed base-MSI inventory remains 12.3.2.3617. This supports an inventory/version mismatch for those observed components, without claiming every DLL, remote repository/proxy or agent was examined. No inventory falsification or suppression was performed.

Vendor severity also differs from the indexed labels: CVE-2025-48984, CVE-2026-21666 and CVE-2026-21667 are Critical in Veeam's advisories although indexed High. Preserve both labels rather than reducing risk by relying on the scanner label alone. Sources: [KB4771](https://www.veeam.com/kb4771), [KB4830](https://www.veeam.com/kb4830). [Per-CVE/component evidence](evidence/2026-11-23-veeam-component-review.json). This reconciliation does not close remaining Exchange, ESXi, Linux no-fix/ESM, recovery or lifecycle work.


## 2026-11-23 15:22 UTC — additional Veeam helper-appliance advisory

**Additional unresolved vendor finding outside the six indexed Veeam rows:** [Veeam KB4966](https://www.veeam.com/kb4966), updated18November, covers CVE-2026-98432 in Linux helper kernels. Windows VBR12.3.2.4934 alone does not prove this fixed: the vendor supplies `VeeamBackup&Replication_12.3.2.4934_20261106_PrivateFix.exe`, SHA256 `411259ed41be5f0258452c3e6b5cd5fec5511473ee2068ec558aceb6eaa65bcb`.

Read-only Veeam inventory at15:22UTC found no configured Virtual Labs and only UTIL01/ESXI01 managed servers. Three installed LiveCD ISOs have March2025 timestamps; no filename matching the private fix was found under the maintenance directory. Timestamps/filename absence do not prove patch absence; helper-kernel patch state is **unverified and requires remediation verification**. Do not deploy an unverified helper appliance for a Linux restore test. The earlier six-CVE component reconciliation remains limited to those six CVEs.

The official download redirects to Veeam SSO; no fix was downloaded or installed. Obtain the authenticated official payload, verify the published SHA256 and valid publisher signature, review its documented installation/rollback/service interruption requirements, and install in a protected maintenance window after recovery/storage review. No Virtual Lab or cloud appliance was redeployed. Existing backup copying continues; no service interruption was introduced.


## Recovery observation — 23 November 2026, 23:55 UTC

V28CM02's Desktop Commander agent reports offline (last seen about four hours earlier); its prior status call expired without a retained result. This is loss of destination observability, not evidence that the machine or copy workers stopped. Authenticated UTIL01 SMB inventory still shows its 192.168.2.3 session with two open files and four seconds idle: Exchange final increment `SKYGRID-EX01.4D2026-11-22T190004_AD6C.vib` and TWITCH base `TWITCH01.1D2026-11-21T021840_B21B.vbk`. Source handles have advanced beyond the earlier EX base/SEC increment, but destination SHA256 ledgers and full-chain completion cannot currently be verified. Do not declare chains complete or restart workers on this evidence.

All five monitoring groups report healthy at23:55:05UTC; Veeam Backup/Mount are running and no installer process was returned. ESXi failed-command/read/write counters remain87/50/35, failed blocks read7752; other drive failure counters unchanged. Historical storage fault and disruptive-maintenance hold remain unresolved. Reopen Desktop Commander on V28CM02 and leave the existing VPN/copies running to restore destination verification. No production changes, new worker, reboot, or scanner suppression were performed. Existing Veeam authenticated-download and ESXi/Exchange entitlement/certification prerequisites remain open.



## Independent recovery milestone — 25 November 2026, 00:04 UTC

V28CM02's Desktop Commander agent is reachable again. Original workers20556/17156 and keep-awake15456 remain live with their original start times; no duplicate was started. The independent manifest audit now matches **15of21whole-file SHA256 verification records: complete three-file sets for EX01, DC01, DC02, SEC01 and TWITCH01**. APP01 base is17,536,385,024/47,484,878,848bytes; ChatGPT01 base39,715,864,576/45,399,420,928bytes. These two chains remain incomplete. Destination free119,753,695,232bytes. [Dated evidence](evidence/2026-11-25-0004-independent-recovery.json).

This matches worker SHA256 ledgers to the immutable independent manifest plus current destination size/mtime; it is not a new full-file rehash, native chain validation, VM restore or boot test. Full-host protection/restore requirements remain incomplete. ESXi counters remain87failed commands/50reads/35writes,7752failed blocks read; historical storage fault unresolved. All five monitoring groups healthy at00:04:18UTC, Veeam Backup/Mount running, no installer process returned. Continue remaining copies and keep disruptive maintenance on hold. No production software, service, network or credential change.



## Recovery completion and targeted resume — 25 November 2026, 12:04 UTC

Independent destination audit at12:01:32UTC matches **20of21** frozen-manifest files to worker SHA256 records/current destination metadata. Six complete three-file sets: EX01, DC01, DC02, SEC01, TWITCH01 and now ChatGPT01. APP01 base and first increment are verified; only `SKYGRID-APP01.8D2026-11-22T190004_CA74.vib` (4,043,493,376bytes) remains. This remains file-set verification, not full VM restoration.

Both original copy workers are terminal. B wrote its nine-file complete marker09:14:55UTC, followed by an SMB-disconnect cleanup error; the destination audit confirms its data completed. A stopped11:59:10UTC with a missing UNC-path error. Authenticated source inspection confirms the exact final APP file still exists with expected size; it was not deleted. A shared SMB connection teardown is a possible explanation, not established root cause.

Resumed **only that missing APP increment** under workerPID24724, started12:03:20UTC, with a single-run lock, process-scoped keep-awake, unchanged frozen-manifest verification, encrypted SMB, final whole-file SHA256 and30GiBreserve checks. Prior A error retained as `stream-A.error.before-resume-20261125.json`. At12:04:06UTC20,971,520bytes copied; no current A error returned. Do not restart original workers or B; inspect PID24724 and its markers next. Free destination space71,246,184,448bytes before this4GiBcopy.

All five monitoring groups healthy at12:01:44UTC; Veeam Backup/Mount running, no installer returned. No production package/service/network change. Storage/recovery hold, full restore testing, Veeam authenticated helper-fix download and ESXi/Exchange licensing/certification requirements remain open.



## Approved test-disk cleanup and Exchange refresh — 25 November 2026, 16:50 UTC

User explicitly approved removal of only the temporary24GiBTWITCH01restore-test disk. Verified exact path/25,769,803,776bytes and powered-off test UUID, detached the disk, removed only that flat file and closed its test media registration without deleting descriptors/configuration. Original21VBK/VIBfiles and private test screenshots/results remain. Free space after cleanup67,237,285,888bytes. The successful isolated boot evidence remains valid; the test VM stays off with its disk detached.

Prepared a new, separate immutable Exchange refresh manifest after checking no Veeam backup session was active. It covers23/24/25November increments plus a snapshot ZIP of current Exchange VBM metadata:4files/13,260,009,845bytes, manifestSHA256`6b524d377f95237db23929c2ef7f035c07aec1dfb8a7481cd571e63cbd060c72`. Original21-file manifest is unchanged. All source files matched size/mtime around whole-file hashing.

Physical V28 copy worker**PID20204**, started16:50:22UTC (marker16:50:26), is live. It uses encrypted existing SMB, CMS credentials only in memory, independent manifest verification, resumable partials, final whole-file SHA256 and30GiBreserve checks, plus process-scoped keep-awake. At16:50:41UTC first3,408,293,888byteincrement had received4,194,304bytes; no error returned. This is **in progress**, not yet an independently verified current Exchange point. Inspect `Veeam\EX-refresh-20261125\started/progress/verified/complete/error` and PID20204 before any restart. No production package, service, job schedule or network change.

The new copies improve mail recovery freshness before further maintenance. Existing storage fault, supported ESXi/Exchange hardware/licensing paths, authenticated Veeam helper fix and other residual findings remain open.

