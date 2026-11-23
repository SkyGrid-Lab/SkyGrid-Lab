# Comprehensive SkyGrid patching — 22–23 November 2026

**Status: IN PROGRESS.** Supported updates, recovery and verification continue across all SkyGrid-managed systems, including ESXI01. This report is a live checkpoint, not final completion.

## First independently verified VM backup file — 23 November 2026, 14:11 UTC

V28 workerB completed and verified **SKYGRID-SEC01.15D2026-11-21T023844_C774.vbk**,13,726,748,672bytes, SHA256 **5c0515e13c0e077cea27b20ece8113fb467e4c939e1c112d004c1989cf599450**, verified14:11:28UTC. This is the first independently hash-verified full VM backup file in the resumed transfer. SEC's remaining chain files, all other chains and isolated VM restore validation remain incomplete. Existing workers17156/20556 retain their original creation times and continue; no duplicates started. Old progress JSON may retain its last copying label while hashing; use the verified ledger and live worker state, not preallocated length or a stale label, to assess completion.

Host firmware review: all four Intel SSDs report Dell OEM firmwareDL5C for exact modelSSDSC2KG019T7R. [Dell packageV141M](https://www.dell.com/support/home/en-us/drivers/driversdetails?driverid=v141m) explicitly lists that model/version. Installed firmware therefore matches the checked OEM package; a newer applicable package was not established. No retail firmware substitution, reflash, counter reset or erase performed; this does not resolve physical I/O errors. Samsung boot-drive inquiry reports only1B6Q; complete ATA firmware applicability remains unverified. BIOS latest-version validation remains open: public Dell CatalogPC.cab downloaded from the official HTTPS endpoint yielded manifest26.06.12 dated12June2026, older than the installed BIOS release, so it was not accepted as current BIOS evidence. No firmware action is authorized by stale metadata.

Continue independent chain transfer and storage investigation before disruptive maintenance. Previous patch/coverage/licensing findings remain open; no zero-vulnerability or completed host-upgrade claim.

## Recovery file tests and CA validation — 23 November 2026, 14:04 UTC

Selected files from **both independent Minecraft archives** were restored on physical V28CM02 into separate protected test directories: BRC13:59:07UTC and ATM14:03:32UTC. Each archive SHA256 was rechecked before extraction; five selected files restored (world/level.dat,server.properties,ops.json,whitelist.json,eula.txt). Both level.dat files passed bounded full gzip/NBT parsing (BRC36nodes,ATM230486nodes); both JSON files parsed, archived EULA acceptance and server-port property present. Test directory ACL permits SYSTEM/Administrators. No live server, world, route or EULA changed. **This is selected-file restore validation, not a complete world/server boot or VM restore test.**

CA01 runs step-ca0.30.2 and CLI0.31.0, matching the publisher's latest release metadata checked this continuation ([CA](https://github.com/smallstep/certificates/releases/tag/v0.30.2),[CLI](https://github.com/smallstep/cli/releases/tag/v0.31.0)); no unnecessary reinstall. Native step ca health with configured root returnedok; issuer/nginx active. CA01 has no Wazuh agent, so its software/service checks do not establish vulnerability-scanner coverage. Offline ROOTCA coverage remains separate.

Automatic private management-certificate renewal is verified operational: UTIL/DCs have newly issued22November leaves expiring22DecemberUTC; EX renewed23November and expires23December. Three scheduled tasks last result0; EX renewal service Running. Allfour live WinRM5986 endpoints passed hostname/chain validation **with revocation checking explicitly enabled**, negotiatingTLS1.3. [Live TLS evidence](evidence/2026-11-23-management-tls-renewal.json). CA's own native9443API certificate separately produced Schannel CRYPT_E_NO_REVOCATION_CHECK; native step health passes with configured root. Do not conflate that revocation-availability limitation with the four successfully verified enrolled Windows leaves; no TLS bypass or certificate/routing change applied.

ESXi all-disk failure counters unchanged this continuation (affectedSSD87/50/35); fault remains unresolved. Existing VM copy workers20556/17156 remain live; SEC base copy13,627,293,696of13,726,748,672bytes at14:04UTC, no complete verified VM chain yet. Keep recovery priority and existing disruptive-maintenance hold. No additional production package installation/reboot in this continuation.

## ESXi upgrade compatibility evidence — 23 November 2026, 13:56 UTC

Read-only live inventory confirms Precision5820 Tower, XeonW-2235, BIOS2.50.2 (firmware release31July2026), ESXi7.0.3/build24784741. Networking: Intel Ethernet Connection(5)I219-LM, PCI8086:15e3/subsystem1028:0738, ne1000 0.9.0, firmware0.1-4. Storage: Intel Union Point-H AHCI8086:a282 usingvmw_ahci; IntelVMD8086:201d usingiavmd. [Sanitized hardware evidence](evidence/2026-11-23-esxi-upgrade-hardware.json).

[Dell's model-specific supported OS list](https://www.dell.com/support/home/en-us/drivers/supportedos/precision-5820-workstation) does not list ESXi. Exact target-release Broadcom system/controller/NIC certification has not been established; an I219-LM listing for a different PCI variant is not proof. [Broadcom's upgrade compatibility procedure](https://knowledge.broadcom.com/external/article/381824/checking-vmware-esxi-host-compatibility.html) requires system and I/O checks. Do not infer support from driver presence or force an upgrade past hardware checks. BIOS latest-release applicability is still unverified: Dell's accessible fixed driver page was an older2.47.0 release, so it was not treated as the current BIOS or used for a downgrade. No firmware, driver, hypervisor, boot setting or power change performed.

VM copy workers remained live at13:56UTC; SEC base copy13,358,858,240of13,726,748,672bytes, still incomplete. This continuation is a verified wait plus improved host readiness evidence, not patch completion. Existing storage/recovery/license gates remain in effect.

## Refreshed vulnerability review — 23 November 2026, 13:54 UTC

Fresh Wazuh inventory: **4,298 total findings:59Critical,1,226High,1,841Medium,304Low,868unrated**. Seven enrolled guest versions remain4.14.10. Feed/inventory changes reduced counts without suppression, registry edits or new patch installations in this continuation; this is not a complete-network clean result.

[Current Critical reconciliation](evidence/2026-11-23-1351-critical-reconciliation.json):39Exchange component rows still require supported product/entitlement action;2Veeam base-installer rows remain despite verified12.3.2.4934 service binaries;4retained-kernel rows below known fixes;4kernel rows meet vendor fixed thresholds;2CVE-2021-3773 rows have no upstream fix. **8new CVE-2026-99287 rows** require separate assessment: [Canonical](https://ubuntu.com/security/CVE-2026-99287) still records vulnerable packages; [Xen XSA-532](https://xenbits.xen.org/xsa/advisory-532.html) describes a Xen network-backend path. At13:52UTC APP/GAME/TWITCH/SEC all report VMware, /proc/xen absent and no Xen module loaded (backend compiled as module). Current exploit prerequisites were not observed; this is a runtime applicability inference, not a patched-package claim. Findings remain visible.

[All-severity aggregation](evidence/2026-11-23-1351-all-severity-summary.json) identifies972High kernel rows,247Exchange component rows,4Veeam inventory rows and3SEC tool rows. SEC enabled repositories currently offer the already installed ansible-core2.16.3-0ubuntu2,python3-pip24.0+dfsg-1ubuntu1.3,python3-wheel0.42.0-2; package audit clean and all3Wazuh services active. No unsupported system-pip replacement or untested Ansible major upgrade performed. [Canonical Ansible assessment](https://ubuntu.com/security/CVE-2026-11332) remains Needs evaluation; malicious Galaxy role/dependency installation is the relevant trigger. Pip/wheel fixes are listed through Ubuntu Pro ESM ([pip](https://ubuntu.com/security/CVE-2025-66418),[wheel](https://ubuntu.com/security/CVE-2026-24049)); SEC is not attached. Asked whether an account is available, with tokens kept out of chat/Git. Entitlement remains pending.

Existing V28 workers20556/17156 are live with original creation times. At13:50UTC EX copy13,241,417,728bytes and SEC13,157,531,648bytes; neither VM chain verified complete yet. ATM/BRC/config independent verification and GAME temporary-ACL cleanup remain complete. Veeam job read-only review13:53UTC: schedule enabled, no running session, RetainCycles14, RetentionType0, synthetic-full settings enabled; no retention/schedule changes. Recheck source manifest/file identity and completion hashes before claiming immutable-chain recovery, especially across scheduled backup/retention runs. Continue recovery before disruptive maintenance; storage, Exchange/ESXi entitlement/lifecycle, pending activation and legacy TLS remain open.

## Recovery milestone — 23 November 2026, 11:09 UTC

**ATM10 world backup50 is now independently copied and SHA256 verified on physical V28CM02.** Completed10:39:44UTC:7,275,533,228bytes, SHA25678ffa6ea46a8c7a6a397688e789d8120b5d8c1277be5c46a3b37dbf859ec1b7e. BRC backup51 and GAME configuration archive remain independently verified. This is targeted artifact recovery, not a full GAME VM backup or isolated restore test.

At11:08:50UTC restored original GAME artifact/parent ACLs from the saved baseline, verified exact getfacl equality across12paths, and stopped the temporary24-hour rollback timer. No application restart or new login key. Existing read-only VM copy workers20556/17156 remain active with original creation times: EX stream7,553,941,504bytes, SEC stream7,486,832,640bytes at11:07UTC; no complete verified VM chain yet. V28 free space269,708,058,624bytes. No duplicate workers started.

Live ESXi disk counters at11:09UTC remain87/50/35 on the affectedSSD; all other disk failure counters unchanged from05:52. Stable counters do not resolve the physical/storage-path fault. All five monitoring groups healthy at11:07:58UTC; Veeam Backup/Mount and IP Helper running, no setup/msiexec process returned. Further disruptive maintenance remains held for recovery/storage assessment; Exchange/ESXi licensing and supported lifecycle paths remain unresolved. Earlier incomplete-world labels below are historical.

## Recovery continuation — 23 November 2026, 07:05 UTC

Read-only checks confirmed existing V28 workers remain alive with original creation times; no duplicate workers or installers started. Stream A (EX01) and B (SEC01) each reached 1,648,361,472 bytes at07:04UTC, with zero completed verified files so far. ATM world copy reached2,047,304,432 of7,275,533,228bytes at07:03UTC. These are incomplete copies, not restore validation. All five monitoring groups reported healthy at07:05:32UTC from UTIL01; Veeam Backup/Mount and IP Helper services running. The administration workstation's direct monitoring attempt timed out, while the same validated HTTPS probe on UTIL01 succeeded; no monitoring outage inferred. New storage failures recorded in the06:02 report remain unresolved; hold disruptive maintenance and prioritize recovery. No new package installation or reboot during this check.

## Current verified state — 2026-11-23 06:02:38 UTC

**Work remains in progress. This section supersedes pending labels in the historical snapshots below. No zero-vulnerability or completed ESXi-upgrade claim is made.**

### Newly completed Windows and service work

- All five Windows guests now have **VMware Tools12.5.5 build25704436**, verified official Broadcom signature and SHA2567b75c6bb26347828674f60988db75fa81cd12170ea847e03b2491d455384bc19. DC01/DC02 remain healthy with zero replication failures. EX01 and ChatGPT01 still need their pending Windows activation; UTIL01 has now rebooted.
- **UTIL01 PostgreSQL15.19→15.20 completed.** Independent V28 recovery ZIP134,892,817bytes, SHA25650821296872b768c0ea9c2d6b2a47ec64a1a02242e950a1bbf57ec032ef48fa5, checked including its11required members and contained stopped-cluster archive SHA25628bd7def8ae8405c29b8d5996da0cc1845f5c43b7b41b654e1e7c4b9e7ac10fa. Logical dump TOC10,038entries. This is verified targeted rollback material, not a full VM restore test.
- Official EnterpriseDB15.20-1 installer:406,806,952bytes, valid EnterpriseDB Authenticode, SHA256105ccd558c9b7ae633f76910a32ba2c68e10a0f6a150a246c27122564db91c66. Same-major upgrade follows [Veeam KB4386](https://www.veeam.com/kb4386).
- One GIN index rebuilt while Veeam services were stopped. The first command lost quoted identifier characters through Windows PowerShell native argument handling; it failed without rebuilding the index. Protection was restored, then a targeted SQL-file retry passed. **Installer was not repeated.** The earlier recovery-preparation service restart also required reconnecting Veeam PowerShell before restoring job state; that recovery passed.
- Postboot verification at05:37:33UTC: **Windows Server2025 build26100.33822**, boot05:35:28UTC, actual SQL15.20, all17original Veeam services running, nightly job enabled, encrypted configuration-backup schedule restored, and a fresh encrypted configuration backup Success. Maintenance startup/install controllers disabled after success to prevent future unintended schedule overrides.
- Existing SMTP portproxy10.90.0.2:2526→192.168.1.152:25 required IP Helper refresh after boot. SMTP220 greeting verified. Added and live-tested **SkyGrid SMTP Bridge Startup Check**: waits for existing WireGuard address, validates the exact existing rule, refreshes IP Helper only if listener absent, verifies220; does not rewrite routing. Its future startup trigger has not been tested with an additional reboot.
- All five Windows Defender instances now **1.463.426.0 / Normal**. UTIL postboot online Windows Update scan at05:43:48UTC returned only that definition update, **no OS security update and no pending reboot**.
- Fresh Exchange mailbox test at05:28UTC: MAPI Success, queue empty, Store/Transport running. A prior WinRM-based attempt failed its AD credential delegation; GuestOps local execution passed. It was not treated as a new mailbox outage.

### Applications and current validation

APP/GAME/TWITCH run kernel7.0.0-44; CA/SEC run6.8.0-151. Fresh APP/GAME/TWITCH/CA package audits are clean with no failed units. Exact Linux evidence refreshed; GAME includes one additional **acl2.3.2-2** recovery-helper package, not a security-remediation claim.

Previously completed and retained: Nextcloud34.0.6, Gitea28.4.0, PostgreSQL container16.16, Redis7.4.12, Pelicanrc.4, Wingsrc.3, both miners2.6.0, Wazuh central/all7agents4.14.10, EDGE kernel7.0.0-1016/Caddy2.11.9, Node24.22.3, UTIL .NET8.0.34, EX cloudflared2026.11.1. .NET8 lifecycle remains an application migration issue.

Guacamole client/server1.6.0 and Authelia4.39.28 image digests match current publisher registry manifests; no newer image deployed needlessly. Live Minecraft runtimes: Temurin21.0.13+9 and25.0.5+8. Both public game ports respond (about118–120ms from administration location), LAN about2–8ms; zero players during probe. Five monitoring groups returned healthy after UTIL reboot. Public mail/Git TLS probes reject TLS1.0/1.1 and accept1.2; internal DC LDAPS still negotiates1.0/1.1 and remains a hardening item.

### Recovery copies: verified scope and active work

- V28 remains the independent physical destination; user declined additional storage and approved continuing critical copies. Seven frozen VM chains through successful22November evening backup comprise **21files /218,525,913,088bytes (~203.5GiB)**. GAME full VM chain remains excluded for capacity; targeted Minecraft/config recovery is additional.
- Both outer and contained PostgreSQL archive hashes independently verified on V28 at05:25UTC. BRC backup51 (233,268,784bytes) and current GAME system/Panel configuration archive (1,866,211bytes) also have independent matching SHA256. ATM backup50 source is complete, gzip/tar checked and includes world/level.dat, but its7,275,533,228byte destination copy is **not yet complete**.
- Original bulk SMB copy terminated02:21UTC (network path unavailable); modded-world HTTPS transfer stopped02:20UTC. V28 agent stayed online but its SkyGrid WireGuard tunnel was absent. User reconnected it; reachability to ESXi443 and UTIL445 verified at05:44UTC.
- Replacement **stream workers A/B** are confirmed live and advancing, using encrypted SMB, a frozen source-manifest hash, 30GiB free-space reserve, sequential partial files and final whole-file SHA256. Existing completed files are hashed before reuse; incomplete earlier Robocopy files are retained under.failed-prior-copy. No VM backup is counted verified merely because its destination length was preallocated.
- Active V28 PIDs at launch: groupA20556 (EX→DC01→DC02→APP), groupB17156 (SEC→TWITCH→ChatGPT), modded-world HTTPS4764. Check PID creation and current progress before any restart; do not rely on markers alone. A temporary process15456 inhibits automatic sleep only while those exact workers remain alive, without changing the power plan.
- VMware HTTPS read links are short-lived, recipient-CMS encrypted, with server certificate pinned from an already validated TLS source. Endpoint ignored byte-range requests; modded-world incomplete download restarted, not falsely described as byte-resumed. No new network port or login key was added.
- GAME temporary named-user read/traverse grants cover the three recovery artifacts only, with original ACLs saved and24-hour automatic restoration timer. Restore them early once transfer completes. Transfer account SGRecovery22 is read-only, secret in approved vault RECOVERYTRANSFER22, now expires30November; remove share/read grant and disable account when all copies validate.
- Do not reboot/upgrade ESXi or perform high-impact Exchange maintenance based on these incomplete VM copies.

### New storage incident: higher priority than further disruptive patching

At05:52:48UTC affected SSD/path PHYM816201EH1P9DGN reported **87failed commands /50failed reads /35failed writes**, up from64/31/31 at23:00UTC. Failed blocks read7752. Authenticated current vmkernel tail contains23:28UTC device quiescing and failed WRITE10 commands with host status0x8 on that same device; another SSD had transient latency warnings. A controlled SMART-query sample left these counters unchanged, so this increase was not reproduced as a collector side effect.

SMART still reports HealthOK and normalized media-wear100; these do not clear observed I/O failures or establish remaining life. NAND, controller, cabling/power and driver causes are not distinguished yet. **Recovery/physical repair planning takes priority; no further disruptive maintenance started after discovering this increase.** No counter reset, disk “clean,” forced power operation or host upgrade.

### Current vulnerability evidence

At05:28:23UTC Wazuh reported **9,312 findings:115Critical,2,559High,2,883Medium,469Low,3,286unrated**, all7agents active and central services active. The temporary566Critical count fell as feed/inventory refreshed; no suppression or package-inventory edits were applied.

| Current Critical rows | Assessment |
|---:|---|
|59|Retained older kernels below Canonical fixed versions; not running|
|3|CVE-2021-3773, Canonical no-upstream-fix; one running and two retained kernel rows|
|12|Running kernels meet individually checked Canonical fixed-version thresholds; scanner mismatch remains visible|
|39|Exchange component rows across3CVEs; supported SE upgrade/entitlement unresolved|
|2|Veeam installer inventory3617; **actual backup and mount services both12.3.2.4934**, above vendor fixed builds ([KB4771](https://www.veeam.com/kb4771),[KB4830](https://www.veeam.com/kb4830)); no registry falsification|

[Current row reconciliation](evidence/2026-11-23-critical-reconciliation.json) preserves the distinction between scanner rows and verified runtime applicability. ESXi/EDGE/ChatGPT are outside Wazuh agent coverage; counts are not a complete network vulnerability assessment.

### Remaining ordered work

1. Protect workloads and finish/verify independent copies; investigate the new storage events and arrange healthy replacement/repair.
2. Reassess Exchange/ChatGPT pending activation against recovery and control continuity; no forced operations. Exchange SE and vSphere8+ entitlements remain unconfirmed.
3. ESXI01 remains7.0U3w24784741, latest7build checked in this window but unsupported lifecycle; supported upgrade needs recovery, hardware/driver compatibility and license path. Do not force unsupported hardware flags or replace existing backup-capable licensing with a restricted edition.
4. Internal legacy TLS, lower severity/package applicability, unsupported-product lifecycle and remaining software coverage require follow-up. Do not claim zero vulnerabilities.
5. Four-hour continuation remains active. Inspect live workers/controllers and newest evidence before actions.

## Earlier execution snapshots — historical

## Verified continuation at 00:03 UTC, 23 November (19:03 EST, 22 November)

- EDGE reboot completed on Oracle kernel **7.0.0-1016-oracle**. Caddy, WireGuard and Postfix active, no failed units. Boot validation exposed Oracle netfilter-persistent restoring legacy INPUT/FORWARD blanket rejections after SkyGrid nftables. Added seven precise service/transit allowances to live and persistent legacy rules; retained both SkyGrid default-drop chains, legacy default rejections and Oracle InstanceServices metadata restrictions. Both public Minecraft handshakes now pass (123/111 ms from administration location); LAN 13/4 ms. Public Git/auth200, games/drive/security302, mail OWA302/autodiscover401, miner401. Portal response varies by client/Cloudflare policy (PowerShell200, Python403); do not label a universal200.
- Independent protected EDGE configuration archive copied to UTIL01 and SHA256 matched (693,747 bytes; 3c5e4cf668760ceb55ca4d4f6d6e62b16e2452227ebc651fee1ea4bea28e92a5). This is configuration recovery, not a cloud VM restore test.
- Exchange MAPI test remains Success; queue empty; Store/Transport running after cloudflared patch.
- UTIL01 **.NET Core, ASP.NET Core and Windows Desktop8.0.33→8.0.34** installed from official Microsoft metadata with SHA512 and publisher checks, all exit0. Final runtime list contains only8.0.34 for those three components. [.NET8 itself reached end of support10November](https://github.com/dotnet/core/blob/main/release-notes/8.0/README.md); dependent application migration to supported runtime remains a lifecycle item.
- ChatGPT01 SYSTEM Windows query now succeeded: downloaded KB5132061 targets26300.9974, pending reboot. Initial task exited1 before producing results; ran the same reviewed inventory as an encoded SYSTEM command, without changing execution policy. No workstation reboot yet.
- V28CM02 online at user-reported10.165.80.253 through existing VPN. Direct source-to-destination SMB not reachable; destination can reach UTIL01. V28 SSD reports Healthy/OK, 4,887 power-on hours, wear1, temperature37°C, zero total read errors (other counters unavailable). Free293,602,492,416 bytes (~273GiB). Wear is a device-reported counter, not a guaranteed life forecast.
- Established temporary **read-only, SMB3.1.1 encrypted** backup share on UTIL01. Random transfer credential stored as DPAPI PSCredential in approved vault (RECOVERYTRANSFER22); only CMS-encrypted envelope sent to V28, whose existing recovery private key never left it. Account SGRecovery22 expires after2days; disable and remove share/read grant after verified copies. No new public port opened.
- Current latest eight Veeam chains total approximately333GiB and exceed V28 available273GiB. Prioritized seven chains excluding GAME01 total approximately170GiB. Source hashing and destination copy/verification workers running; Exchange first. V28 path C:\ProgramData\SkyGrid\Recovery\PatchSweep-20261122\Veeam. Preserve worker markers, progress/error JSON and verified.ndjson; do not start duplicate transfer. The baseline copy alone is through22November morning; fresh delta and VBM metadata must be added after the current job.
- Started an additional run of existing SkyGrid Nightly VM Backup (session4fa89228-ee04-4d48-97dc-f0eca5476920) after service checks. Do not patch Tools or reboot an actively backed-up VM until its task/snapshot session is finished.
- Official **VMware Tools12.5.5 build25704436**, released19November, remediates CVE-2026-123894 on installed12.x branch. Staging on Windows guests; no claim installed yet. [Advisory](https://support.broadcom.com/web/ecx/support-content-notification/-/external/content/securityadvisories/0/39495), [official installer directory](https://packages.vmware.com/tools/releases/12.5.5/windows/x64/).

### Complete Critical-kernel vendor reconciliation

Checked **135 distinct CVEs** against Canonical source-package linux tables, covering all **525 Critical kernel-package rows**, including retained kernels. [Vendor status evidence](evidence/2026-11-22-kernel-critical-vendor-status.json) retains URLs and release statuses.

| Classification | Package finding rows |
|---|---:|
| Installed version meets Canonical fixed version |459|
| Canonical release marked not affected |4|
| Retained older kernel below vendor fixed version |59|
| CVE-2021-3773, Canonical says no upstream fix |3|

The running new kernels account for459fixed-version mismatches,4not-affected rows and1no-fix row. The other61rows are retained old kernels (59below fix +2no-fix), not currently running. This reconciles the apparent464Critical increase without suppressing or deleting inventory. **41 nonkernel Critical rows remain** (39Exchange component rows across3CVEs;2Veeam inventory rows), plus lower severity findings, coverage gaps and lifecycle items. “No upstream fix” is not remediation. Raw scanner count remains566until feed/inventory changes.

## Verified continuation at 23:42 UTC

This section supersedes pending statuses in the earlier 23:19 execution ledger.

- APP01 and GAME01 gracefully rebooted and now run signed kernel 7.0.0-44. TWITCH01 runs the same; CA01 and SEC01 run 6.8.0-151. Linux package audits are clean. GAME01's transient grub2-common boot failure cleared after a targeted retry against its valid saved environment; no bootloader reinstall or fallback removal.
- APP rollout completed: Nextcloud 34.0.6.2 (maintenance off, no database upgrade needed), Gitea 28.4.0, PostgreSQL 16.16, Redis 7.4.12. All eight containers running after reboot. LDAP configuration test, database readiness and Redis PONG passed. Authenticated Gitea user API succeeded; anonymous version API remains intentionally restricted. Custom SMB and LDAP trust were preserved. Consistent stopped application archive and PostgreSQL dump completed before migration.
- Pelican rc.4 and Wings rc.3 remain healthy. New native backups ATM48 (7,276,044,773 bytes) and BRC49 (233,269,650 bytes) completed successfully before the graceful GAME01 restart. Both servers saved and stopped with exit 0, no OOM, then restarted successfully. LAN and public ports 25565/25566 respond. ATM measured 20 TPS and 2.303 ms/tick while idle at 23:30 UTC, retaining its 12 GiB heap.
- Both miners remain healthy on 2.6.0 after reboot. Account1 still requires login (pre-existing); account2 is logged in and idle.
- All seven enrolled remote Wazuh agents upgraded 4.14.9 to 4.14.10. Agent identity/configuration hashes preserved; original Linux package holds restored. Windows MSI hash and Wazuh publisher signature verified. Central cluster remains green with all agents active.
- EDGE Ubuntu package upgrade completed without removals; Oracle kernel 7.0.0-1016 installed, activation pending. Caddy upgraded 2.6.2 to 2.11.9 from verified official ARM64 package; unchanged configuration validated with new binary before install, service active and public portal/game connectivity retained.
- Node.js 24.22.1 to 24.22.3 installed on UTIL01 and ChatGPT01 using verified official MSI and publisher signature; both exit 0. A non-admin local installation attempt failed with 1603/admin-required; existing approved GuestOps administration succeeded. UTIL01's existing maintenance reconnect task restored its Desktop Commander processes on the new runtime.
- EX01 cloudflared upgraded 2026.10.7 to 2026.11.1 (official MSI SHA256 a92404494335ff48feaadd7ef89a7144465d9bd8e3c5316f0df722fe86b7d93e; valid Cloudflare signature). Installer exit 0, service running, existing service command preserved exactly. No tunnel credential exposed.
- Latest Veeam job's eight per-VM tasks (DC01, DC02, EX01, APP01, GAME01, TWITCH01, ChatGPT01, SEC01) report Success. This is not an independent restore test.
- User reported V28CM02 online at approximately 23:41 UTC. DNS still resolves .108, SMB remains unreachable and remote agent reports offline. Current IP/agent status requested; recovery copies have not yet been made.

### Scanner reconciliation: do not infer a vulnerability regression from counts alone

At approximately 23:35 UTC, refreshed Wazuh inventory reported **18,437 findings: 566 Critical, 5,437 High, 4,035 Medium, 718 Low, 7,681 unrated**. The additional 464 Critical rows are on newly inventoried kernel packages (121 each APP/GAME/TWITCH kernel44; 101 SEC kernel151). The earlier 102 Critical rows remain. Raw package findings are not distinct exploitable vulnerabilities.

Two sampled new-kernel findings are demonstrably inconsistent with vendor fixed-version records: [CVE-2026-97413](https://ubuntu.com/security/CVE-2026-97413) and [CVE-2026-80561](https://ubuntu.com/security/CVE-2026-80561) are marked fixed by Canonical in 7.0.0-42.42 and 6.8.0-149.149. Installed running versions44/151 are newer, while Wazuh uses “Package default status.” These two examples support scanner/feed reconciliation; they do not prove that all 464 new rows are false positives. Findings remain visible, no suppression or vulnerable-kernel rollback performed. Complete per-CVE reconciliation remains required.

Remaining work includes verified independent recovery; pending Windows/EDGE kernel activation; supported Exchange/ESXi lifecycle upgrade entitlement and hardware assessment; other runtime/component inventory; residual CVE applicability and public TLS follow-up. No claim of zero vulnerabilities or completed host upgrade.

## Starting vulnerability evidence

At22:57UTC Wazuh reported **7,497 package findings:102Critical,2,063High,2,283Medium,379Low,2,670unrated**. All seven remote agents and local SEC01 were active. Package inventories ranged20–22November. Protected semantic baseline/current comparison is /var/lib/skygrid-security/reports/vulnerability-comparison-20261122.json on SEC01.

The original31October baseline had1,313Critical package findings on APP/GAME/TWITCH/EX/UTIL; matched current scope62, with40additional SEC01Critical findings from expanded coverage. Of original package/CVE/version keys,41 remain and1,272 are absent; this does not establish1,272distinct vulnerabilities fixed. Counts include retained kernels and duplicate Exchange component inventory. ESXi/EDGE/ChatGPT01 are outside Wazuh agent coverage.

## Execution ledger at23:19UTC

| Target/component | Before | Completed or current status |
|---|---|---|
| CA01 OS/kernel | running6.8.0-147; installed149 | 26package changes including signed6.8.0-151.151; graceful reboot verified151, CA health ok, tools active, no failed units |
| SEC01 OS/kernel | running147; installed149 | 26OS package changes plus3Wazuh packages; graceful reboot verified6.8.0-151, audit clean/no failed units |
| Wazuh central | manager/indexer/dashboard4.14.9 | 4.14.10-1 installed in indexer→manager→dashboard order; consistent cold indexer/manager recovery retained; all services active/cluster green; original disabled repo and hold policy restored |
| TWITCH01 OS/kernel | running7.0.0-42; installed43 | 14kernel/meta/module changes to44.44; graceful reboot verified7.0.0-44, audit clean/no failed units |
| Both Twitch miners |2.5.0|2.6.0 recreated sequentially with clean stopped volume archives, unchanged mounts/settings; account1still requires login, account2Logged in at update verification; postboot recheck pending |
| APP01 OS |7.0.0-43|25package changes including44.44kernel plus fwupd/snapd/tools; installed/audit clean; kernel activation pending |
| GAME01 OS |7.0.0-43|25package changes including44.44kernel plus fwupd/snapd/tools; installed/audit clean; kernel activation pending |
| Pelican Panel |1.0.0-rc.3|rc.4 installed after isolated Composer/bootstrap/migration preview; environment/plugin hashes, server/node budgets and12GiB ATM heap preserved; SMTP required verifiedTLS and authenticated Wings APIs pass |
| Wings |1.0.0-rc.2|rc.3 running; both Minecraft container IDs/start times preserved during panel/daemon updates |
| Nextcloud |34.0.4|34.0.6 custom SMB/LDAP-trust image built; controlled rollout in progress |
| Gitea |28.1.0|28.4.0 custom LDAP-trust image built; controlled rollout in progress |
| PostgreSQL container |16.15|16.16 pulled; controlled rollout in progress |
| Redis container |7.4.11|7.4.12 pulled; controlled rollout in progress |
| Authelia |4.39.28|Official latest4.39.28; unchanged |
| DC01/DC02 Windows |20348.5870|SYSTEM online update scans succeeded; only Defender offered; no pending reboot reported; Defender1.463.422.0 verified |
| EX01 |20348.5761, October boot|November OS update staged/pending activation; WUA/Task Scheduler errors persist; Defender1.463.422.0 verified; product SU/license path pending |
| EX01 mailbox health |pre-existingec1142 failure,5queued|Health Manager-only restart restored MAPI Success; Store/Transport stayed running; queue/delivery follow-up pending |
| UTIL01 |26100, pending reboot|Online scan found stagedKB5131080/26100.33822 and Defender; Defender1.463.422.0 verified; controlled activation/runtime updates pending |
| ChatGPT01 |Windows11Pro26300, October boot|Background Windows scan pending; local session/administration continuity must be protected before reboot |
| ESXI01 |ESXi7.0U3w build24784741; Enterprise Plus7|Latest listed7.0build already installed;8+hardware/license/recovery assessment pending; no host change yet |
| EDGE01 |not yet inventoried this batch|Existing restricted SSH path available through UTIL01; OS/application checks and updates pending |
| ROOTCA01 |offline|Remains offline; no blind power-on |

## Recovery, safeguards and current blockers

- At23:00UTC physical SSD counters matched the14November checkpoint:...1EH64failed commands/31reads/31writes;...00CQ5/2/1;...006C3/0/1;...00E62/0/0;bootSamsung2/0/0. The physical storage fault remains unresolved. Linux kernel logs showed no new matching I/O/ext4 errors in the examined21–22November interval.
- V28CM02 (.108) and alternate .2.236 were unreachable onSMB. User said it can be brought online in approximately30minutes. Verify and create fresh independent recovery before high-impact Exchange/host maintenance.
- Recent Veeam nightly incremental/synthetic-full sessions reportSuccess, but repository shares affected ESXi storage. Verify per-VM tasks and independent copies; a successful job alone is not a restore test.
- Root-private Linux manifests/config archives: /var/backups/skygrid/patch-sweep-20261122. CA has an additional service-stopped consistent PKI archive. No autoremove, package removals or forced VM power operations.
- Wazuh cold recovery: .../patch-sweep-20261122/wazuh/indexer-data plus configuration-and-manager-state.tgz and original versions. Preserve private keys/agent credentials inside these protected artifacts.
- Miner rollback: /var/backups/skygrid/twitch-update-20261122; old image tagged skygrid/tdm-rollback:20261122. New2.6.0 image digest47dac0948845d436dacc843a7f2eeffb14cedb2eb69e54bdf648a2be19513f99.
- Pelican rollback: /var/backups/skygrid/pelican-update-20261122; matching application+SQLite copies. Panel SHA2567017c8ee2a91ed687994e2b94ce51b29487bfcae70d92861d7afcc0e0caf65af; Wings SHA25636d62d41d6112e9cc855e0f75fd6cd07c3e541363c5ddb74df48c297a1af8bf4.
- APP image/config recovery: /var/backups/skygrid/app-update-20261122; application-cold.before.tgz and postgres.before.sql must be complete before schema/container rollout. Preserve original custom trust and SMB extensions; do not deploy bare upstream images.
- A miner mount check initially rejected nondeterministic Docker mount order; actual source/destination/write-access sets and all16settings were verified equal. Corrected comparison; account1was already healthy and did not need another recreation.
- Initial Windows scans under guest interactive credentials failed on DCs with marked-for-deletion registry-hive errors; SYSTEM scans passed. EX01 additionally rejects a new scheduled task with element-not-found. These remain diagnosed platform symptoms, not permission to reset Windows Update broadly.
- Existing Exchange2019 license was previously the only stated entitlement. November2026Exchange SU is SE-only. User was asked whether ExchangeSE and vSphere8+entitlements now exist; do not install a different product branch without a supported licensed path.

## Ordered continuation

1. Check ongoing APP rollout and finish service/data/LDAP/TLS validation; preserve original app recovery on any error.
2. Validate postboot miners; finish GAME panel/native backup test and controlled game save/stop/reboot/start; verify kernel44, heap, TPS/public routes and backups.
3. Upgrade enrolled Wazuh agents coherently to4.14.10 while retaining identities/configuration and prior hold policy; refresh inventory before comparing findings.
4. Finish Windows/runtime/cloudflared/Tools checks, stage supported signed updates, activate pending reboots sequentially with recovery and dependency validation.
5. Recheck V28CM02 after the user's stated availability; verify independent recovery before Exchange activation and host upgrade. Validate mail delivery and existing RPC mitigation after the required Windows update/reboot.
6. Include EDGE OS/Caddy/mail security components. Assess ESXi8+compatibility/licensing and obtain official media; do not force hardware warnings or make simultaneous DC/host outages.
7. Refresh scanner inventories, verify residual per-CVE vendor applicability/no-fix/lifecycle/coverage issues, update this report and current handoff. Never suppress detections or claim zero from missing coverage.

A user-requested **four-hour thread heartbeat** named Continue SkyGrid patch remediation is active (id continue-skygrid-patch-remediation). It checks current installers/handoff before resuming, avoids concurrent maintenance, and retries on a later scheduled opportunity if execution is unavailable. It must be disabled when the task is fulfilled or the user stops it.

## Official references

- [Wazuh central upgrade](https://documentation.wazuh.com/current/upgrade-guide/upgrading-central-components.html)
- [November Exchange security update and Windows guidance](https://techcommunity.microsoft.com/blog/Exchange/released-november-2026-exchange-server-security-updates/4570368)
- [Exchange build/support register](https://learn.microsoft.com/en-us/exchange/new-features/build-numbers-and-release-dates)
- [ESXi build register](https://knowledge.broadcom.com/external/article?articleNumber=316595)
- [Veeam12.3 release/build information](https://www.veeam.com/kb4696)
- [Nextcloud upgrade requirements](https://docs.nextcloud.com/server/latest/admin_manual/maintenance/upgrade.html)
- [Gitea upgrade/rollback requirements](https://docs.gitea.com/installation/upgrade-from-gitea/)

## Exact Linux package changes at this checkpoint

The [machine-readable evidence](evidence/2026-11-22-linux-package-changes.json) contains host timestamps, running kernels, exact before/after versions and audit state. Kernel installation and activation are separate.


### skygrid-app01

| Package | Before | After |
| --- | --- | --- |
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

### skygrid-game01

| Package | Before | After |
| --- | --- | --- |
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

### twitch01

| Package | Before | After |
| --- | --- | --- |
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

### skygrid-ca01

| Package | Before | After |
| --- | --- | --- |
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

### skygrid-sec01

| Package | Before | After |
| --- | --- | --- |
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
