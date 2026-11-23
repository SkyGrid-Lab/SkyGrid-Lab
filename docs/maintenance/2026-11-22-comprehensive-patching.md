# Comprehensive SkyGrid patching — 22 November 2026

**Status: IN PROGRESS.** This is a live execution checkpoint, not a declaration that the network is fully patched. User authorized supported updates across all SkyGrid-managed systems, including ESXI01, and requested a comprehensive GitHub report. Update this report as each batch finishes.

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
