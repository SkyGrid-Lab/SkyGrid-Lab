# Service patches deployed — 3 November 2026

## Final verified batch result — 23:25 UTC

Installed Python 3.15.2/.NET 8.0.33 on UTIL01 and VMware Tools 12.5.4 build 24964629 on DC02, DC01 and UTIL01, one host at a time. Tools hosts restarted gracefully; no simultaneous reboots or forced power operations. Wazuh package inventory explicitly shows the new runtime and all three Tools versions. Exact refreshed findings: **23,978 total; 884 Critical /7,028 High /4,268 Medium /837 Low /10,961 unrated**. Compared with the exact 24,006 baseline, **28 package findings cleared: 18 High /9 Medium /1 Low**, no new findings or Critical reduction attributed to this batch. Final protected export: /var/lib/skygrid-security/reports/service-patch-after-20261103T232225Z.json.

The user explicitly authorized continued patching despite the SSD incident. This supersedes the earlier blanket storage hold for this maintenance. Hardware is not repaired; targeted recovery copies on UTIL01 and ChatGPT01 share the ESXi failure domain.

## UTIL01 runtimes — verified

- Python upgraded **3.15.0 → 3.15.2** in C:\Python315. Official vendor SHA-256 and publisher signature verified. Installer exit 0, no reboot.
- ASP.NET Core, .NET Core and Windows Desktop runtimes upgraded **8.0.27 → 8.0.33**. Official release SHA-512 and publisher signatures verified. Both installers exit 0, no reboot; all three shared frameworks enumerate 8.0.33.
- Python stdlib imports, SQLite query, enabled default TLS verification and pip dependency check passed. An initial validation-command quoting error was corrected using a Python file; the installer itself succeeded.
- VeeamBackupSvc, WazuhSvc and IP Helper run. Normal verified TLS monitoring /status returns HTTP 200 and directory, mail, storage, Git and games all healthy. Exchange MAPI test passed again.
- Wazuh agent restarted gracefully for fresh inventory. Exact index export after refresh: **23,990 findings; 884 Critical /7,037 High /4,271 Medium /837 Low /10,961 unrated**. Before: 24,006. All **16 Python/ASP.NET package findings disappeared** (9 High, 6 Medium, 1 Low); no Critical reduction claimed.
- Protected baseline: /var/lib/skygrid-security/reports/service-patch-before-20261103T230033Z.json. After: service-patch-after-20261103T230954Z.json in the same directory.

## Rollback and coordination

UTIL01 protected C:\ProgramData\SkyGrid\Maintenance\UTIL01-Runtimes-20261103 contains prior complete Python/dotnet file archives, registry exports, product/package inventory and retained verified prior installers. Seven backup files, 141,223,933 bytes, were copied and hash-verified on ChatGPT01 under Maintenance\UTIL01-RuntimeRecovery-20261103. These are targeted rollback resources, not an independent VM backup or demonstrated restore.

No package transactions overlapped. The Windows Installer service remained running after Python, but its InProgress registry key was absent and execution mutex unheld; process existence alone was corrected as an overly broad concurrency guard. No installer process was killed.

## Initial next-batch checkpoint (superseded by verified results below)

DC02 VMware Tools 12.5.4 security pilot is prepared with configuration/registry/driver/network inventory, retained 12.5.1 installer and a ChatGPT01 backup copy. AD replication has zero failures; ESXi certificate validation remains Fail and authenticated guest operations work. A guest-local one-time task couples installation with a graceful reboot to handle possible VMXNET3 network interruption. Verify its completed result, running version, services, replication and fresh findings before any further host.

Exchange product upgrade remains separate: user has Exchange 2019 licensing only; SE entitlement is not established. Veeam component/inventory discrepancy and PostgreSQL service maintenance require their own applicability/backup checks.

## DC02 Tools pilot — verified 23:12 UTC

Installed VMware Tools **12.5.1 build 24649672 → 12.5.4 build 24964629**, signed/hash-verified official maintenance security release. Installer exit 0; guest-local task requested a graceful restart (no force option). Boot changed to 23:10:56 UTC. Normal WinRM TLS and authenticated ESXi guest operations work after restart. NTDS, DNS, Netlogon, Tools and Wazuh run; dcdiag Replications/Services/Advertising/SysVolCheck passes and repadmin reports zero failures for both DCs. One-time task removed after validation.

Wazuh refresh at 23:12:50 UTC shows four additional findings gone: total **23,986**, High **7,034**, Medium **4,270**, Critical still **884**. This brings observed closure to **20** package findings (12 High /7 Medium /1 Low). DC01 is next, serially.

Vendor installation/restart guidance: [Broadcom KB376237](https://knowledge.broadcom.com/external/article/376237/installing-vmware-tools-on-a-vmware-vsph.html); [VMXNET3 interruption/restart guidance KB446180](https://knowledge.broadcom.com/external/article/446180/virtual-machine-experiences-immediate-ne.html). The task couples suppressed installer reboot with a local graceful reboot in the same execution block. Retained installer/configuration/registry/network/driver rollback material is protected under DC02-Tools-20261103 on DC02 and DC02-ToolsRecovery-20261103 on ChatGPT01; same storage failure domain.

## DC01 Tools — verified 23:15 UTC

Installed the same verified Tools 12.5.4 build 24964629, installer exit 0, graceful reboot to 23:14:34 UTC. WinRM TLS and ESXi guest operations work. Required services and dcdiag checks pass; replication zero failures in both directions. One-time task removed; Wazuh refreshed. Protected targeted rollback resources retained on DC01 and ChatGPT01 under corresponding DC01-Tools directories. UTIL01 is next only after confirming no active Veeam/patch transaction.

## UTIL01 Tools and dependent-service acceptance

Installer exit 0; graceful reboot to **23:18:27 UTC**, running Tools **12.5.4.52726 (build-24964629)**. Retained verified rollback installers and protected configuration/registry/network/driver copies on UTIL01/ChatGPT01. No active Veeam job or scheduled patch transaction at preflight; authenticated ESXi guest recovery independently tested before restart.

Veeam's delayed-start Backup/Broker services were initially stopped after boot. PostgreSQL ran; Backup service was started normally and reached Running. Fresh Veeam hierarchy/rescan at 23:22 UTC succeeds with one host +11 VMs. The log's two fingerprint errors printed by the verifier were old 09:51 entries, not new rescan failures. This still does not establish a new successful backup/restore.

The existing SMTP bridge startup-order problem reproduced: WireGuard address 10.90.0.2 was present and IP Helper ran, but TCP2526 listener was absent. Restarting IP Helper alone restored the existing listener; SMTP220 greeting through to Exchange passed. No mail routing/configuration changed. Monitoring HTTPS /status returned 200 with all five groups healthy. Public normal TLS: security302, Git200, mail OWA302, drive302, games302. Exchange MAPI Success, queues empty and original four messages still DELIVER-confirmed.

An optional Wazuh refresh encountered a slow graceful stop exceeding the service-control wait; the service subsequently stopped, was explicitly started normally and manager reports **all seven remote agents Active** again. No process kill or force stop. Fresh inventory already shows Python/.NET and all patched Tools versions. One-time Tools tasks removed after validation.

## Remaining work in execution order

1. **Veeam/PostgreSQL:** preserve an actual current configuration/database backup and prior database installer/configuration; confirm compatible same-major PostgreSQL15 maintenance target, then disable/re-enable only the existing scheduled jobs around the vendor service-stop/update/restart procedure. [Vendor KB4386](https://www.veeam.com/kb4386). PostgreSQL still has 26 findings. Veeam binaries previously verified 12.3.2.4934 versus MSI inventory12.3.2.3617; six CVEs repeat across console/server (12 records, four Critical). Thresholds are 12.3.2.4165/4465; preserve disputed state until every affected component/vendor applicability is reconciled. No inventory edits/suppression to clear counts.
2. **EX01 separate maintenance:** remaining Tools update and controlled reboot/RPC mitigation activation require the mailbox/configuration recovery precheck and mail-flow acceptance. Exchange product patch/migration needs a supported licensed path: only Exchange2019 licensing is established; no SE upgrade authorized by entitlement. No blind Exchange/Veeam product update.
3. **Linux:** revalidate current vendor-fixed kernel/package candidates, resume APP01's pending kernel activation serially with existing fallback, and handle SEC01's running-kernel/Ansible/pip/wheel backlog. Do not remove running/fallback kernels to lower counts. Many Critical kernel detections have no confirmed vendor fix; retain WIP/needs-validation states.
4. **Coverage and reliability:** SEC01 IT Hygiene package-index gap, EDGE01/ESXi/ChatGPT01 coverage, automatic SMTP-listener readiness and Wazuh slow-stop diagnosis remain follow-ups. No blanket SSD stop is reintroduced; hardware/recovery limitations remain accurately documented.
