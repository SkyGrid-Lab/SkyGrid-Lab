# Completed changes through 18 October 2026

## 18 October 2026

- Consolidated the SkyGrid lab onto the Dell Precision 5820 ESXi host and restored the domain service VMs.
- Retired SKYGRID-EX02 from the active mail topology and monitoring expectations; SKYGRID-EX01 is now the sole Exchange server.
- Removed Colibri AI from the active environment and retired the public AI service entry.
- Restored APP01 application reporting after making the collector tolerate the retired vCenter endpoint.
- Restored all three Govee shelf temperature and humidity feeds. The operations payload limit was raised to accommodate retained sensor history.
- Removed obsolete EX02 and static backup alerts from the monitoring service. Directory, mail, storage, Git, and game services were verified healthy after the changes.
- Redesigned and published the SkyGrid portal while preserving the established logo, colors, and theme. Operations wording now distinguishes unavailable virtualization reporting from configured service failures and clearly states that independent VM backups are not configured.
- Updated Gitea from 28.0.0 to 28.1.0. A rollback archive was created before the container rebuild, and database and cache health checks passed afterward.
- Repaired the EDGE01-to-EX01 SMTP handoff by removing a malformed Windows port-forward entry, deleting the retired EX02 route, and restoring the active 10.90.0.2:2526 to SKYGRID-EX01:25 bridge. EX01 returned a valid SMTP banner after repair.

## Earlier completed work

- Portal v26 clarified live backup status, actionable alerts, and deferred storage limitations.
- Portal v25 added separate Domain Admin protected links for both Twitch miner instances.
- Portal v24 expanded the searchable Services directory with public and administrator-only groups, current service descriptions, same-tab navigation, and updated support categories.
- Portal v23 added the Colibri link under Administration; Colibri was later retired on 18 October 2026.
- Twitch remote HTTPS access and portal links were added while keeping the miner services private.
- Direct VCSA UI replaced the shared-desktop workaround. Supported PNID migration, encrypted native backup, VMCA trust, custom certificates, and dependent certificate pins were completed.
- Pelican Java and Bedrock deployment and protocol checks were completed.
- Existing monitoring, Govee, mail, AD account tooling, Files/Git, and recovery validation were retained through the migration.

This document records outcomes, not commands to replay. See the operations guide for maintenance procedures and the service directory for current limitations. Credentials, private keys, tokens, and recovery secrets must never be committed to this repository.
