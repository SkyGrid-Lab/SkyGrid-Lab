# SkyGrid patch report — 29 December 2026

The scheduled backup completed successfully for all ten enrolled VMs. One additional media VM has a separate encrypted configuration backup. A full restore of that VM remains untested.

## Verified changes

| Area | Result |
| --- | --- |
| Windows | Updated Defender security intelligence on five systems. The four Windows servers reported no further software updates offered by Windows Update and no pending restart. |
| Ubuntu | Updated system logging on four guests. Installed the media VM's kernel update and restarted it. All six guests reported no remaining package upgrades in their configured repositories. |
| Virtualization | The running ESXi build matched the supplied update depot. The dry run proposed no changes. All eleven active VMs reported running guest tools. |
| File services | Backed up the Nextcloud database and configuration, then upgraded Nextcloud to 34.0.7. The status endpoint confirmed normal operation with no pending database migration. Background jobs resumed. |
| Game services | Corrected the weekly maintenance check after a server retirement. The rerun succeeded and Minecraft responded without a restart. |
| Media services | Verified shared storage, six HTTPS interfaces and separate download traffic routing after the restart. |
| Twitch services | Updated both containers to 2.9.1. Both dashboards responded. One worker reported catalog errors on both the previous and current releases. |
| Git service | Backed up the data and upgraded Gitea to 28.5.0. The repository count matched before and after the change. Database and cache checks passed. |

## Additional verification

- Installed the x86 and x64 Visual C++ v14 runtimes on all five Windows systems, Node.js on two systems and GitHub CLI on the management workstation. The file server restarted after the runtime update. Verified shares, monitoring, the backup service and the next scheduled run.
- Updated the Cloudflare connector. Local and public webmail health checks returned HTTP 200.
- Matched both active domain controllers to the backup job, confirmed 14-cycle retention and checked consistency flags for the latest ten restore points. These checks did not include a full restore.
- Verified directory roles, domain controller services and replication with no reported replication failures.
- Scheduled weekly media maintenance for Saturdays at 11:15 UTC. The first run verified the encrypted configuration archive, mounted storage, web applications and separate VPN routing. No newer images were found. Network-sensitive image changes remain staged for supervised installation.
- A separate read-only inventory check passed with the current VM names. The legacy recovery task remains unchanged pending review of its recovery instructions.

## Afternoon maintenance

- Restored restricted administrative access to the cloud gateway, verified a configuration backup, installed 18 upgrades and six new packages, and restarted into the updated kernel. Removed the retired game port from live and saved firewall rules. Confirmed the active game port remained reachable, web and mail health checks passed, and the mail queue was empty.
- Applied 30 security package updates across six Ubuntu guests, covering SQLite and cryptsetup. All six reported no remaining package upgrades or required restarts.
- Rechecked five Windows systems. Windows Update offered no further software updates. Both domain controllers replicated without errors. The host build matched the supplied ESXi patch depot and all 11 running VMs reported VMware Tools running.

## Follow-up

- Check the second account’s campaign access. Memory pressure subsided, but the catalog check still failed.
- The Exchange Subscription Edition CU1 image matched Microsoft’s checksum. Confirm licensing and plan the directory and mail server upgrade. Exchange itself remains unchanged.
- The running backup service, console and core library exceed the fix levels in [KB4771](https://www.veeam.com/kb4771) and [KB4830](https://www.veeam.com/kb4830). Retain the evidence for the stale installer metadata and keep scanning.
- Review the remaining security findings by package and kernel version. The refreshed inventory added kernel findings on both active and fallback kernels. It contains repeated entries and does not cover every system.

Private operational records retain host-specific evidence and recovery details.

