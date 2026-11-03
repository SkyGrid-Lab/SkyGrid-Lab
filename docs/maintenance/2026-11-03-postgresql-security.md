# PostgreSQL security maintenance — 3 November 2026

## Verified result — 23:57 UTC

Authorized continuation of planned service patching under the user's existing SSD-risk exception. Exact target: UTIL01 PostgreSQL **15.18 → 15.19-5**, same major branch; Veeam product remains 12.3.2.4934. Do not overlap installers or run another maintenance controller.

Veeam12 supports PostgreSQL15.x ([archived requirements](https://helpcenter.veeam.com/archive/backup/120/vsphere/system_requirements.html)). Follow [Veeam KB4386](https://www.veeam.com/kb4386): idle jobs, configuration backup, stop/disable jobs and Veeam services, update database engine, restart server, restore job settings. [PostgreSQL15.19 migration notes](https://www.postgresql.org/docs/release/15.19/) reviewed. Existing extensions: plpgsql, uuid-ossp, citext, unaccent, pg_trgm, pg_stat_statements; no logical slots. No pgcrypto/btree_gist/ltree-specific migration identified.

## Verified preconditions and recovery

- Veeam, PostgreSQL, Wazuh and IP Helper running; no active VM backup. Baseline index 23:43:32 UTC: **23,978 total /884 Critical /7,028 High**; PostgreSQL has 26 package findings.
- Current **encrypted Veeam configuration backup Success**: D:\VeeamBackups\VeeamConfigBackup\SKYGRID-UTIL01\SKYGRID-UTIL01_2026-11-03_18-41-03.bco, 418,004 bytes.
- Database size about79MB; pg_dump custom archive validates with10,038 TOC entries. Globals, database/configuration/registry and encrypted BCO protected and hash-verified on ChatGPT01.
- Protected UTIL01 path: C:\ProgramData\SkyGrid\Maintenance\PostgresSecurity-20261103. ChatGPT01 recovery: C:\ProgramData\SkyGrid\Maintenance\PostgresRecovery-20261103.
- Full stopped-cluster/binary archive and ACL backup completed; ChatGPT01 copy hash-verified before installation. pg_controldata confirmed cluster state shut down. Archive131,027,410 bytes, SHA256 1A4AE0FF5FE59BEB2132DAC5EF28EDA7B335F7E705B967FADE862E37690C574F. Saved jobs/config-backup enabled state and running service list define exact restoration.
- Copies share the ESXi storage failure domain. No independent VM restore is claimed; hardware incident does not reintroduce a blanket patch hold.

## Installer verification

Official get.enterprisedb.com PostgreSQL downloads, valid EnterpriseDB Corporation Authenticode signatures:
- postgresql-15.19-5-windows-x64.exe SHA256 **7A4D8D7E041ABDBD05AAAA068E41AE248BF2CCAA93E8EA5701A30FB970DCB55B**.
- rollback postgresql-15.18-1-windows-x64.exe SHA256 **8D1AC971810B819D861AC6BC47CEAA87A23251C9194F66255EC4AC208D15D688**.

A slow initial PowerShell download was canceled; a bounded curl download succeeded. No package installer was canceled. Installer arguments follow the vendor's unattended procedure, excluding pgAdmin and Stack Builder.

## Completion checks passed

Installer exit **0**. Actual SQL reports PostgreSQL **15.19**, and refreshed package inventory reports **15.19-5**. Graceful reboot completed at **23:51:24 UTC**. Original Veeam running services, nightly job enabled state and encrypted configuration-backup schedule restored; one-time installer task removed. Veeam hierarchy/rescan passes (host +11 VMs), and a **new encrypted configuration backup after the update succeeded**: SKYGRID-UTIL01_2026-11-03_18-56-57.bco, 421,732 bytes.

Existing SMTP listener startup issue recurred after reboot: WireGuard ready, IP Helper running, listener absent. Refreshing IP Helper restored the existing bridge and SMTP220 greeting; no routing change. All five monitoring groups healthy, public security/mail/drive/games302 and Git200, Exchange MAPI Success and queues empty, all seven Wazuh agents Active. No optional Wazuh restart or forced service/process stop.

Initial reboot validation compared UTC-deserialized JSON with local wall-clock DateTime and falsely rejected the new boot. Both operands are now normalized to UTC; no second reboot occurred. Postcheck exit0 at23:54:18 UTC.

Fresh Wazuh export **/var/lib/skygrid-security/reports/service-patch-after-20261103T235341Z.json**: **23,952 total; 884 Critical /7,011 High /4,262 Medium /834 Low /10,961 unrated**. All **26 PostgreSQL findings cleared (17 High /6 Medium /3 Low)**. Cumulative across this evening's runtime/Tools/PostgreSQL work: **54 closed, zero added**, 35 High /15 Medium /4 Low. Critical count remains884; no suppression or inventory edits.

## Linux follow-up

Successfully refreshed official Ubuntu metadata serially on SEC01 and APP01/GAME01/TWITCH01. No newer configured kernel candidate: SEC01 installed/running6.8.0-147; other three installed7.0.0-42.42, with GAME/TWITCH running42 and APP still38 pending activation. SEC01 ansible-core/python3-pip/python3-wheel candidates equal installed versions. No available kernel upgrade claimed for unresolved Critical detections; retain running/fallback images.

## Historical completion checklist (now passed)

Installer exit and actual SQL version, graceful boot, Veeam original services/job schedules, database/extensions, backup inventory, SMTP bridge, monitoring/public routes, Wazuh active/fresh inventory and exact findings comparison. Closure now confirmed by the version/inventory evidence above. If installation/database validation fails, inspect the saved result/error before any retry; retain archive and old installer. Restore original enabled jobs/configuration only after database/Veeam health is established.
