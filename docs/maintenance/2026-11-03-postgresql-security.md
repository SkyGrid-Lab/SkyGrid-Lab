# PostgreSQL security maintenance — 3 November 2026

## In progress — rollback verified, installer launched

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

## Completion checks pending

Installer exit and actual SQL version, graceful boot, Veeam original services/job schedules, database/extensions, backup inventory, SMTP bridge, monitoring/public routes, Wazuh active/fresh inventory and exact findings comparison. No finding closure claimed yet. If installation/database validation fails, inspect the saved result/error before any retry; retain archive and old installer. Restore original enabled jobs/configuration only after database/Veeam health is established.
