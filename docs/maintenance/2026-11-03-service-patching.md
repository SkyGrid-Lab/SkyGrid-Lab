# Service patching readiness — 3 November 2026

## Latest completed batch — 3 November 2026, 23:57 UTC

UTIL01 PostgreSQL 15.18 →15.19-5 installed, actual SQL/new boot verified. Original Veeam services/schedules restored; fresh encrypted configuration backup and inventory rescan succeed. Logical/config backups and stopped-cluster archive hash-verified on UTIL01/ChatGPT01 (same ESXi domain). All seven agents Active; mail/bridge/monitoring/public checks pass. Wazuh: 26 more findings cleared (17 High /6 Medium /3 Low); total23,952, Critical884 /High7,011. Evening cumulative54 cleared, zero added. Fresh Ubuntu metadata offers no newer configured kernel; APP01 remains38 with42 installed pending activation. [PostgreSQL evidence and Linux follow-up](2026-11-03-postgresql-security.md).

## Completed service batch — 3 November 2026, 23:25 UTC

Installed UTIL01 Python 3.15.2/.NET 8.0.33 and Tools 12.5.4 on DC02/DC01/UTIL01 serially; graceful restarts verified. Refreshed Wazuh: 23,978 total, 884 Critical /7,028 High; 28 findings cleared (18 High /9 Medium /1 Low), Critical unchanged. All seven agents Active; directory diagnostics/replication, monitoring, public routes, Exchange MAPI/queues and Veeam rescan pass. Existing SMTP listener restored after boot by refreshing IP Helper once WireGuard was ready; no routing changes. Wazuh slow stop recovered with normal start. Same-domain targeted rollback copies retained. Next: Veeam/PostgreSQL configuration/database backup and applicability batch, separate EX01/Exchange licensed path, Linux vendor-fix/pending activation and coverage work. User's SSD exception supersedes older blanket holds. [Evidence and next batches](2026-11-03-service-patches-deployed.md).
## Coverage follow-up — 19:22 UTC

SEC01 manager self-scan is now enabled and repeatedly returns **3,145 findings, including 103 Critical**. Expanded global totals are **884 Critical /7,046 High /24,006 findings**. The 14:46 tables below preserve the earlier scope, not the latest total. The manager's running kernel accounts for 3,136 new detections; nine application detections add Ansible/pip/wheel work. Agent 000 IT Hygiene package indexing remains unresolved. No package installation/host reboot in this continuation; the storage/recovery and Exchange licensing gates remain. [Self-scan evidence and rollback](2026-11-03-sec01-self-scan.md).

## Result

Resumed the service remediation work under the user's authorization. **No new package installation or reboot was performed:** the shared-storage protection/recovery gate remains open. Fixed Veeam's ESXi connection failure, refreshed the vulnerability baseline, validated runtime dependencies, and staged verified upgrade/rollback installers. The [week's execution order](#execution-order-for-3-8-november) is conditional on each batch passing its prerequisites.

## Fresh indexed baseline — 14:46 UTC

| Severity | Package findings |
| --- | ---: |
| Critical | 781 |
| High | 6,173 |
| Medium | 3,517 |
| Low | 700 |
| Unrated | 9,720 |
| Total | 20,891 |

These are indexed package findings, not unique vulnerabilities or proof of exploitability. Critical export: SEC01 /var/lib/skygrid-security/reports/vulnerability-week-20261103T144631Z.json, protected by umask 077. Export and aggregate queries rejected shard failures/timeouts; Critical export verified exact hit count.

| Host | Critical | All severities |
| --- | ---: | ---: |
| APP01 | 246 | 6,785 |
| GAME01 | 246 | 6,784 |
| TWITCH01 | 246 | 6,784 |
| EX01 | 39 | 472 |
| UTIL01 | 4 | 58 |
| DC01 | 0 indexed | 4 |
| DC02 | 0 indexed | 4 |

Kernel images account for **20,352 findings (97.4%)**, including 738 Critical. Each Linux host has 123 Critical detections on each of the retained 7.0.0-38 and 7.0.0-42 images. The 539 non-kernel findings include 468 Exchange component detections, 16 VMware Tools, 14 Python, 26 PostgreSQL, 12 Veeam, two ASP.NET component records and one pip-wheel finding. Repeated language packs/framework records overlap CVEs.

Earlier totals (1,313 Critical initially, 1,381 at the storage-stop checkpoint) are historical. The latest decrease is **not attributed to new patches in this session**. Inventory/feed changes and earlier maintenance must be reconciled before assigning closure credit. Missing SEC01/EDGE01/ESXi/ChatGPT01 results remain coverage gaps.

## Veeam connection repaired

Latest nightly retry failed before processing any VM: ESXi hierarchy unavailable. Broker logs explicitly reported **certificate check failed, thumbprint mismatch**. This is separate from the underlying storage fault.

1. On UTIL01, validated the live ESXi FQDN certificate with normal TLS 1.2 chain/name verification and revocation checking, and matched the known certificate **147CAE5C524CCC429C93D9F344086FFBAEF45FC2**.
2. Recorded host identity/before-state and saved the verified public certificate under restricted C:\ProgramData\SkyGrid\Maintenance\VeeamESXiPin-20261103. The legacy FindCertificateThumbprint method returned null and TryGetCertificate was unavailable; these methods do not establish the new saved pin. No old private certificate/key or credential was exported.
3. With no active VM backup session, used the documented Set-VBRESXi command to save the same host/port 443, retaining credentials and other omitted settings. Force suppressed the wizard warning **after independent exact-certificate verification**, not as a blanket certificate bypass.
4. A fresh PowerShell session retrieved the host hierarchy successfully; Rescan-VBREntity -Wait passed. Inventory listed **12 entities: one host and 11 VMs** at 14:53 UTC. Last sampled mismatch records preceded the refresh; no new post-refresh mismatch was observed in that sample.

[Veeam command reference](https://helpcenter.veeam.com/docs/vbr/powershell/set-vbresxi.html).

This restores inventory connectivity; **a new successful VM backup, independent copy and restore test are not established**. No bulk backup was launched on the faulted datastore just to obtain a green job result. Existing job schedule was retained. For connection recovery if validation regresses, retain the same host/credentials and revalidate its independently known certificate through the supported connection wizard; do not restore a stale pin or disable TLS checking.

## Live package/dependency checks

- APP01 runs 7.0.0-38 with 7.0.0-42 installed/restart pending. GAME01 and TWITCH01 run 7.0.0-42. Linux dpkg audits were clean, root/boot space adequate, Wazuh and guest tools active, and no failed services were returned in the readiness sample.
- Cached signed Ubuntu metadata offers 7.0.0-42.42 as the kernel candidate. Metadata was not refreshed in this session; this is not proof of the latest repository state. Read-only candidate checks do not install packages.
- Canonical still lists sampled [CVE-2026-74475](https://ubuntu.com/security/CVE-2026-74475) as vulnerable/work in progress for Resolute 7.0.0-42.42. Do not claim all 123 CVEs lack fixes based on that sample. Refresh trusted metadata and validate each target advisory before the next kernel batch.
- Preserved running/known-working fallback kernels. dpkg-query wildcard output includes residual config/uninstalled entries; it is not a removal list. No broad autoremove/purge.
- SEC01 patch service was inactive during the timer check. Long-lived unattended-upgr processes were observed on Linux hosts; inspect actual package locks/current activity immediately before any change. Never kill a package manager or overlap upgrades.
- UTIL01: Python at C:\Python315, version 3.15.0. No running Python process, directly launched Python scheduled task/service, or loaded shared-dotnet modules was found in the sampled checks. This does not prove no intermittent/script/embedded dependency exists.
- Installed .NET shared frameworks: Microsoft.AspNetCore.App, Microsoft.NETCore.App and Microsoft.WindowsDesktop.App **8.0.27**.
- Veeam Service, Manager and Console Shell binaries all **12.3.2.4934**, while server/console uninstall inventory says **12.3.2.3617**. Vendor fixes for the indexed Critical CVEs start at [12.3.2.4165](https://www.veeam.com/kb4771) and [12.3.2.4465](https://www.veeam.com/kb4830). Treat the four Critical detections as **disputed pending full component/inventory reconciliation**, not four verified missing binary patches. Do not edit uninstall metadata or suppress detections to lower counts.
- PostgreSQL 15.18-1 binaries are running from C:\Program Files\PostgreSQL\15. The 26 findings point to 15.19; [PostgreSQL's security matrix](https://www.postgresql.org/support/security/15/) and [release notes](https://www.postgresql.org/docs/release/15.19/) support this same-major maintenance target. Establish the owning configuration databases/backup and Veeam-12 compatibility before installation. Use [Veeam KB4386](https://www.veeam.com/kb4386), not a blind database major upgrade; Windows PostgreSQL patching is a separate engine maintenance operation.
- Mail remains recovered: repeated MAPI Success, queues empty, original four deliveries still confirmed. RPC cap is staged; the vendor-prescribed EX01 restart remains pending. See [mail incident](../incidents/2026-11-03-mailbox-connectivity.md).

## Verified staged installers

Restricted staging location on ChatGPT01: C:\ProgramData\SkyGrid\Maintenance\ServicePatches-20261103\Installers. Public checksums/signature evidence: [manifest](../../config/security/service-patch-manifest-20261103.json).

| Component | Upgrade | Prior-version installer retained |
| --- | --- | --- |
| Python x64 | 3.15.2 | 3.15.0 |
| ASP.NET Core x64 | 8.0.33 | 8.0.27 |
| Windows Desktop/.NET Core x64 | 8.0.33 | 8.0.27 |

All Authenticode signatures passed publisher checks. Python 3.15.2 SHA256 matched [python.org](https://www.python.org/downloads/release/python-3152/); .NET SHA512 matched Microsoft's release metadata for each artifact. Python rollback hash is recorded with its valid publisher signature. [Microsoft runtime downloads](https://dotnet.microsoft.com/en-us/download/dotnet/8.0).

Staging is **not installation or finding closure**. Prior installers are not an application/data backup. Before applying: capture current Python packages/venvs, runtime configuration, installers/product IDs and any .NET roll-forward settings; encrypt/copy recovery outside ESXi and verify decryption/contents. Recheck no active installer/backup, independent access and live storage guard. Stop the batch on failed prerequisites or unexpected restart requirements.

## Execution order for 3–8 November

These are target maintenance days/order, not unconditional completion promises or newly created unattended jobs. Carry unfinished work forward after the relevant gate clears; existing weekly patch schedules remain coordinated.

| Target day | Batch | Exit evidence / gate |
| --- | --- | --- |
| Tue 3 | Restore backup connectivity, stage patches, protect storage/recovery | Connection rescan done; installers verified. Independent current recovery and storage protection remain required before installs. |
| Wed 4 | VMware Tools security pilot on DC02, then DC01, EX01, UTIL01 serially; runtime batch on UTIL01 separately | Select official compatible release at least 12.5.4 for current findings and verify installer; fresh off-host recovery; AD replication before/after each DC; networking, guest tools, mail and administration checks. No simultaneous reboot. Python 3.15.2 and .NET 8.0.33 staged; verify loaded/runtime versions and refreshed Wazuh records after installation. |
| Thu 5 | Veeam inventory reconciliation and PostgreSQL 15.19 maintenance | Full component evidence before classifying Veeam detections. For PostgreSQL: valid config/database backup, supported same-major installer, no jobs/restores, graceful dependent-service stop, vendor procedure/restart, restore original schedules, backup/restore verification. |
| Fri 6 | APP01 pending kernel activation; fresh kernel/CVE review and application/container exposure inventory | Storage/recovery gate cleared; APP01 application state preserved; planned graceful reboot; check files/Git/LDAP, Wazuh transit, agents/tools. Take only available vendor-supported fixes. Keep valid fallback; no removal to manufacture a lower counter. |
| Sat–Sun 7–8 | Finish eligible residual service patches, coverage and refreshed comparison | Coordinate Saturday Windows and Sunday Linux tasks; check locks each batch. Validate SEC01 local-manager vulnerability coverage, EDGE/ESXi/ChatGPT01 coverage and container/bundled packages. Publish removed/new/remaining findings with running-version evidence; classify no-fix and disputed items explicitly. |

Tools has 16 raw findings across four hosts; Python/.NET have 16 and PostgreSQL 26. Those **58 service findings are a triage workload, not guaranteed closures**. The 12 Veeam findings require reconciliation; Exchange and kernel findings dominate the remaining totals. A large percentage reduction cannot be promised while fixes/licensing or recovery gates remain unavailable.

## Exchange support/licensing boundary

User confirmed **Exchange 2019 licensing only**, with no SE/Software Assurance entitlement established. Existing observed ExSetup build is 15.02.1748.039; scanner base-product records say 15.2.1748.10. [Microsoft's build table](https://learn.microsoft.com/en-us/exchange/new-features/build-numbers-and-release-dates) identifies 1748.039 as Oct25SU and the Oct26 CU15 SU as 1748.055; SE's 2562 branch is a different product line. Do not install an SE package merely because a scanner threshold contains 2562.

Microsoft's [ESU end notice](https://techcommunity.microsoft.com/blog/exchange/reminder-exchange-2016-and-2019-esu-program-ends-in-october-2026/4539033) states the 2019 ESU program ends in October 2026. Establish SE licensing and a supported migration/update path, or a separately approved supported mail-platform migration. Existing 2019 licensing alone does not establish entitlement to SE or past ESU downloads. Keep mailbox recovery and sole-server/retired-EX02 constraints. No Exchange package update or licensing purchase was attempted.

## Concrete blockers and required action

- V28CM02 is offline in Desktop Commander; external G: is unavailable. The user was asked to bring V28 online for encrypted targeted recovery copies. Its existing CA recovery package does not protect application/VM state.
- SSD ...1EH remains **23/20/1** failed commands/reads/writes; ...06C is **3/0/1**, ...0CQ **4/2/0**, ...0E6 **2/0/0**. No increase versus the earlier check, but this does not clear the hardware fault. The sampled vmkernel tail still includes the prior internal-target write error, other-extent write failures and TXN FULL entries. Exact root cause/data-loss implications are not established.
- DATASTORE is a **four-extent spanned VMFS** volume, 7,153 GiB capacity / about 5,650.6 GiB free (about 1,502.4 GiB allocated). UTIL01's 2 TiB D: backup repository resides on this same datastore. High free space does not erase prior write/transaction errors.
- Storage protection/migration/replacement planning and a verified independent recovery path remain necessary before package/reboot batches. Do not remove an extent from a live spanned datastore or count its local Veeam repository as independent protection.
- Exchange needs a supported licensed path as above.

No finding suppression, credential rotation, public DNS/mail-routing change, forced VM power operation or package-manager kill occurred.
