# SEC01 vulnerability self-scan — 3 November 2026

## Result

Enabled vulnerability scanning of the Wazuh manager itself (agent 000) on SEC01. A complete protected report now contains **3,145 findings, including 103 Critical**; repeated index queries retained these records after the final configuration change. This closes the missing **vulnerability-finding** coverage for SEC01, not every inventory/coverage gap.

No package installation or host reboot occurred. Storage/recovery preconditions still block the pending service-update batches.

## Implementation and verification

- Installed central components are Wazuh **4.14.9-1**. Syscollector was already enabled (hourly, scan on startup, packages enabled); vulnerability detection and index-status were enabled.
- The shipped setting was vulnerability-detection.disable_scan_manager=1; the local override did not contain that option.
- Added vulnerability-detection.disable_scan_manager=0 to /var/ossec/etc/local_internal_options.conf, preserving ownership/mode and retaining an upgrade-persistent override.
- Initially, the manager rescan logged a policy change and briefly produced findings, but later queries returned zero. Applied the vendor-documented setting directly in /var/ossec/etc/internal_options.conf as well, so **both files now specify 0**. Do not claim a proven software root cause for the initial transient behavior.
- Each change had a restricted configuration backup, wazuh-modulesd -t validation, a graceful Wazuh-manager service restart and service-state checks. Indexer/dashboard and the VM were not restarted. No index or inventory database was deleted/reset.
- After the final change at 19:21 UTC, complete findings export at 19:21:46, aggregate/count checks at 19:22:53 and a later independent query all showed the same 3,145 SEC01 findings.
- All seven remote agents remained Active; manager Active/Local. Manager/indexer/dashboard services active, indexer cluster green with no unassigned shards, public security HTTPS returned 302 to login. About 85 GiB disk and 5 GiB available RAM remained.
- SEC01 runs Ubuntu 24.04.5 LTS and kernel **6.8.0-147-generic**. Its local sys_programs database contains 789 package records.

Vendor references: [manager self-scan configuration](https://documentation.wazuh.com/current/user-manual/capabilities/vulnerability-detection/configuring-scans.html), [local internal overrides](https://documentation.wazuh.com/current/user-manual/reference/internal-options.html).

**Remaining inventory limitation:** agent 000 still returned zero records in wazuh-states-inventory-packages-* despite the local package database and persistent vulnerability findings. Do not present the manager's IT Hygiene package index as repaired. Other unmonitored hosts/container coverage also remains separate work.

## Expanded baseline — 19:22 UTC

| Severity | Findings |
| --- | ---: |
| Critical | 884 |
| High | 7,046 |
| Medium | 4,277 |
| Low | 838 |
| Unrated | 10,961 |
| Total | 24,006 |

SEC01 adds 103 Critical /891 High /772 Medium /138 Low /1,241 unrated. Its running kernel accounts for **3,136** detections; application packages account for nine. This is expanded visibility, **not new vulnerabilities introduced by the change** and not patch closure. The comparable remote-only scope had 20,861 findings during this check; its difference from the earlier 20,891 includes feed/inventory movement, not patches installed in this session.

Protected exact export: /var/lib/skygrid-security/reports/sec01-self-scan-20261103T192146Z.json (umask 077). Export rejected shard/time-out/partial-hit results. Keep full runtime inventory outside Git.

## Added service backlog

| Package | Observed version | Findings / next action |
| --- | --- | --- |
| ansible-core | runtime inventory 2.16.3; dpkg 2.16.3-0ubuntu2 | Four findings including High CVE-2026-11332; verify distro backports/vendor applicability and a supported maintenance branch before changing the shared patch engine. Do not install a release candidate because a scanner condition names one. |
| ansible | inventory 9.2.0; dpkg 9.2.0+dfsg-0ubuntu5 | Medium CVE-2025-14010; review affected collections and playbook compatibility. |
| python3-pip | 24.0+dfsg-1ubuntu1.3 | Three findings; scanner conditions point to ESM variants. Verify Canonical package/bundled dependency applicability and entitlement. |
| python3-wheel | 0.42.0-2 | High CVE-2026-24049; Canonical [USN-8221-1](https://ubuntu.com/security/notices/USN-8221-1) identifies the Noble ESM Apps fix. |

Only cached package metadata was inspected; it offered the installed versions. No repository refresh, Ubuntu Pro attachment, PPA, pip-based system replacement or Ansible major upgrade was performed. [Canonical's pip regression notice](https://lists.ubuntu.com/archives/ubuntu-security-announce/2026-May/010656.html) also documents an ESM maintenance package; select the applicable latest supported fix, not an arbitrary upstream version.

For Ansible, test existing audit/playbook behavior and preserve a working engine/inventory before a reviewed replacement. Keep package locks, serial rollout and scheduled-job coordination. No claim that the nine scanner findings are all confirmed exploitable or patchable without further validation.

## Backup and rollback

Restricted backups:
- /var/backups/skygrid/sec01-self-scan-20261103T190638Z — original local/internal options and ossec.conf.
- /var/backups/skygrid/sec01-self-scan-20261103T192105Z — state immediately before direct internal-setting alignment.

The first backup contains both pre-change option files. To revert, restore their contents while retaining their original ownership/mode, validate with wazuh-modulesd -t, then gracefully restart wazuh-manager and recheck remote-agent/service/public-route health. Reverting disables manager vulnerability coverage; it is not a database restore. The second backup's evidence file describes the internal file change even though its generic field is labeled "override".

Local rollback copies are not independent full-system recovery. No private keys/credentials or raw configuration backup were committed to Git.

## Other preconditions rechecked

- Mail: MAPI Success, queues empty, original four messages still DELIVER-confirmed; no EX01 reboot. RPC mitigation activation remains pending.
- Veeam: fresh ESXi hierarchy and host rescan still pass (host +11 VMs); last sampled certificate mismatches predate the earlier repair. Latest listed backup retries remain failed; no newer successful independent recovery/restore is established.
- SSD counters remain ...1EH=23/20/1, ...06C=3/0/1, ...0CQ=4/2/0, ...0E6=2/0/0. Stable counters do not clear the recorded hardware/transaction errors.
- V28CM02 remains offline; G: unavailable. Pending runtime/Tools/database/kernel installations stay gated by workload protection and a verified independent recovery path. Staged installers and the [service week plan](2026-11-03-service-patching.md) remain available.
