# Domain patch sweep and Pelican update — 9 November 2026

Verified 14:55–15:22 UTC. Scope: SkyGrid-managed systems, including the standalone virtualization host. This is a completed inventory and routine patch batch with explicit remaining work, not a declaration that every vulnerability is resolved.

## Installed and validated

| Target | Change | Verification |
| --- | --- | --- |
| GAME01 Pelican | 1.0.0-rc.1 → **1.0.0-rc.2** | Version, SQLite migration, queue/nginx/Wings, HTTPS302, unchanged plugin hashes and environment hash; Minecraft status passes |
| APP01 | 12 routine Ubuntu userspace packages | Clean dpkg audit, no failed units; eight containers preserved |
| GAME01 | 12 routine Ubuntu userspace packages | Clean dpkg audit, no failed units; Minecraft process preserved |
| CA01 | 11 routine Ubuntu userspace packages | Clean dpkg audit; skygrid-step-ca active; verified CA-root HTTPS health returns status=ok |
| SEC01 | 11 routine Ubuntu userspace packages | Targeted initramfs recovery completed; clean dpkg audit, valid boot archive, all three Wazuh components active |
| DC01, DC02, EX01, UTIL01, ChatGPT01 | Defender KB2267602 definitions → **1.463.210.0** | Antivirus/realtime protection enabled; no reboot required |
| EX01 | UCMA4 x64 **KB3175339** | WUA result2, HRESULT0, reboot_required=false; MAPI succeeds and transport queue empty |
| EX01 | Cloudflared **2026.10.5 → 2026.10.7** | Official digest and valid Cloudflare Authenticode verified; MSI exit0; service running, service command preserved; mail/autodiscover routes pass |
| ChatGPT01 | Python **3.15.1 → 3.15.2** | Valid Python Software Foundation Authenticode, original installation copied, installer exit0/no restart; fresh ssl/socket/sqlite3/venv/json imports pass |

There were **46 Linux package upgrades** across four machines. APP01/GAME01 include base-files14ubuntu6.3, vim2:9.1.2141-1ubuntu4.10, containerd2.2.2-0ubuntu1.2 and matching43 tools/headers for userspace development. CA01/SEC01 include GLib2.80.0-6ubuntu3.10, SQLite3.45.1-1ubuntu2.9, cloud-init26.2 and Ubuntu Pro38. SEC01 also received AMD graphics firmware; CA01 tmux3.4-1ubuntu0.2.

APP01/GAME01 containerd services were restarted only after verifying KillMode=process. All eight APP01 and the single GAME01 container PIDs/restart counts stayed unchanged; running containerd executable hashes match the new installed binary. No VM or ESXi reboot, autoremove, forced power-off or credential/DNS/mail-flow change occurred.

## Pelican rollback and preserved settings

GAME01 retains a root-only recovery directory at `/var/backups/skygrid/pelican-update-20261109`: full pre-update panel archive69,631,712bytes, consistent SQLite backup1,044,480bytes with integrity_check=ok, before hashes, reviewed updater and update log. The upstream updater also retained its own backup.

Used the [official updater](https://pelican.dev/update-panel.sh) and [update instructions](https://pelican.dev/docs/panel/update/), with a narrow pre-queue activation hook to preserve the custom SMTP required-TLS option. Verified release SHA256 for panel.tar.gz: `d87f24c19b2511dd4a686cee0a9ad8e99e227792101f651ec7a8102d8a20ae0e`. See [rc.2 release](https://github.com/pelican/panel/releases/tag/v1.0.0-rc.2).

Server3 retains startup `bash run.sh nogui`, six total backups, both locked recovery points, daily03:00 America/New_York online-only schedule, save-all flush then20seconds before backup, and manual/scheduled result notifications. Next run10Nov08:00UTC. Required SMTP STARTTLS and certificate validation remain enabled. Plugin files and .env hashes are unchanged. Wings1.0.0-rc.1 already matches its current upstream release. Earlier real backup/email delivery evidence remains in [the automation report](2026-11-09-pelican-backups-email.md); this update did not create another notification test message.

## Full sweep inventory and remaining work

Fresh trusted-repository apt refreshes and online Microsoft Update scans were performed. All five Linux machines now simulate **0 routine userspace upgrades**; kernel metapackages remain kept back. Windows scans offered definitions and EX01 UCMA only, **no additional OS cumulative update** today. This does not establish a supported Exchange application lifecycle.

| Component | Live/current evidence | Remaining action |
| --- | --- | --- |
| APP01/GAME01/TWITCH01 | Ubuntu26.04, kernel7.0.0-42; open-vm-tools13.0.10; Wazuh agents4.14.9 | Kernel7.0.0-43 not installed/activated; six kernel metapackages each kept back |
| TWITCH01 | Both miner containers running/healthy; application2.3.0 | Upstream2.5.0 available; preserve both account profiles/sessions and review image/config compatibility before recreation |
| CA01/SEC01 | Ubuntu24.04, kernel6.8.0-147; open-vm-tools13.0.10 | Kernel6.8.0-149 not installed/activated; four CA and three SEC kernel metapackages kept back |
| CA01 application | step-ca0.30.2 matches upstream; step CLI0.31.0; private issuing endpoint healthy | ROOTCA01 remains intentionally offline |
| Nextcloud | **34.0.4**, maintenance=false, no database upgrade needed; app channel explicitly offers**34.0.5** | Consistent SQL/application/config recovery copy, pinned custom-image rebuild retaining SMB/LDAP/trust additions, coordinated migration/rollback; do not follow older generic GitHub-latest or downgrade |
| Gitea | **28.1.0** | Upstream**28.3.0**; consistent DB/repository/config recovery and custom CA image rebuild before migration |
| Authelia / Guacamole | **4.39.28 / 1.6.0**, matching current releases | Preserve pinned images and custom trust |
| APP01 PostgreSQL | **16.15**, current supported16 minor | No major upgrade attempted |
| APP01 Redis | **7.4.11** | **7.4.12** security release available; coordinated cache persistence/rollback and image refresh pending. Release fix concerns cluster-mode message propagation; cluster-mode applicability was not tested |
| Wazuh | Manager/indexer/dashboard and seven agents **4.14.9**; all active | **4.14.10** confirmed upstream. SEC configured repositories offer only installed4.14.9, and Linux agent holds are intentional. Back up central config/index/data, review supported upgrade order, then central components before agents; no silent repository or hold override |
| DC01/DC02/UTIL01 Tools | **12.5.4.24964629** | Current reviewed Windows Tools patch |
| EX01 / ChatGPT01 Tools | **12.5.1.24649672** | 12.5.4 available; driver activation can interrupt networking and requires planned graceful reboot with recovery readiness |
| EX01 Exchange | Exchange2019 sole active server; RPC cap65536 staged previously | Permanent RPC activation still needs reboot. Supported Exchange security/lifecycle path and ESU/SE entitlement unresolved; only2019 license authorized; no SE install |
| UTIL01 runtimes | Python3.15.2, .NET8.0.33, PostgreSQL15.19-5 | .NET8 support ends10Nov2026: application-compatible runtime migration needed; do not remove dependencies blindly |
| UTIL01 Veeam | Service binary12.3.2.4934, MSI records12.3.2.3617 | Actual binary matches latest reviewed12.3.2 patch; component/MSI scanner discrepancy requires supported component verification, not registry edits. Fresh independent backup/restore remains unverified |
| ESXI01 | **7.0.3 build24784741**, connected; ten VMs on, ROOTCA01 off | ESXi7 general support ended2Oct2025. Plan supported host/hardware migration after independent workload protection; no blind host upgrade/reboot |
| EDGE | Existing public service routes answer | OS/package patch coverage unavailable: approved administrative SSH credential/path not present in available vault |
| V28CM02 / VCSA | V28CM02 DNS resolves.108 but SMB445 unavailable at.108 and historical.2.236; agent previously offline. VCSA not registered in current11-VM inventory | Restore independent destination/access. Do not infer these machines are patched |

## Storage event and recovery limits

Affected SSD ...1EH counters were **64 failed commands/31 failed reads/31 failed writes** at14:55UTC and remained64/31/31 at15:12 and15:20:19UTC. This exceeds the5Nov27/24/1 baseline; when the intervening failures occurred is unknown. Local panel/package backups share the faulty ESXi datastore and are not independent protection.

SEC01's initial userspace batch configured the new firmware and triggered the existing kernel's initramfs rebuild, which reported a Remote I/O error from sync. Wazuh stayed running and root stayed writable. Both new and pre-trigger boot archives passed lsinitramfs (2,003entries); direct fsync on both archives and a new file succeeded, with no matching sda/ext4 kernel errors or increasing host counters observed. Preserved pre-trigger archive separately and retried **only dpkg --configure initramfs-tools once**. Retry completed normally; package audit is empty and boot archive again lists correctly. This does not prove the underlying disk/path fault is repaired. Do not reboot SEC01 as a diagnostic.

APP01/GAME01 also logged fd0 floppy probe errors during routine package inspection; these are not sda failures. No new sda/ext4 storage errors were observed in the checked interval. New kernels and database/application migrations remain separate from the completed userspace batch.

## Final health and monitoring

AD replication: DC01/DC02 zero failures in all five naming contexts. Exchange MAPI succeeds; queue0; Store/Transport/Cloudflared running. Minecraft1.21.1 protocol767 responds,0/20players. All seven Wazuh remote agents Active.

Normal certificate validation used throughout production checks: games/drive/security302, git/auth200, mail OWA302/autodiscover401, both protected Twitch routes401. Portal200 with ordinary browser User-Agent; default Python agent403 is an edge policy response.

UTIL monitoring route is **/status**, not /api/status. Its8091 certificate currently identifies **files.skygridlab.com**, so a request to skygrid-util01.ad.skygridlab.com fails hostname validation. Verified `https://files.skygridlab.com:8091/status` using curl --resolve to192.168.1.154, retaining normal TLS chain/name validation. observedUtc15:22:04UTC reports directory2/2, mail1/1, storage1/1, git1/1, games1/1 healthy. Do not disable TLS checks or call the wrong hostname healthy. Permanent certificate/hostname alignment is separate follow-up.

Wazuh's current indexed findings: **15,937 total,536 Critical,4,584 High**, including7,236 unclassified severity entries. Inventory/feed refresh, unsupported-version mapping and duplicates affect this count; do not attribute its difference from earlier reports solely to this patch batch or claim all findings are applicable/exploitable.

## Evidence, rollback and next order

Linux package inventories, original /etc archives, plans, install/repair logs and after audits remain root-only under `/var/backups/skygrid/patch-sweep-20261109`. Windows scripts, before/after records, signed installers and logs remain under `C:\ProgramData\SkyGrid\Maintenance\PatchSweep-20261109`; Python's prior installation and Cloudflared's prior executable are retained. No secret-bearing runtime backups were committed. Native updater/installer rollback must preserve current databases/config; do not blindly overwrite them while services are running.

1. Restore V28CM02 or another healthy independent destination; make and validate fresh workload/SQL/config recovery copies.
2. Resolve the physical SSD/SATA/controller path and prepare protected graceful reboot windows for kernels, Tools and EX01 RPC mitigation; do not remove a datastore extent.
3. Apply coordinated Wazuh4.14.10, custom Nextcloud34.0.5/Gitea28.3.0, Redis7.4.12 and Twitch2.5.0 updates with verified rollback.
4. Resolve .NET8 dependency lifecycle, supported Exchange entitlement/path, ESXi platform migration, EDGE admin access and monitoring hostname alignment.
5. Refresh inventory and triage remaining Wazuh findings against actual installed binaries and supported release branches.

Primary references: [Pelican release](https://github.com/pelican/panel/releases/tag/v1.0.0-rc.2), [Cloudflared release](https://github.com/cloudflare/cloudflared/releases/tag/2026.10.7), [Nextcloud release schedule](https://github.com/nextcloud/server/wiki/Maintenance-and-Release-Schedule), [Gitea28.3.0](https://github.com/go-gitea/gitea/releases/tag/v28.3.0), [Wazuh4.14.10](https://documentation.wazuh.com/current/release-notes/release-4-14-10.html), [Wazuh upgrade guide](https://documentation.wazuh.com/current/upgrade-guide/index.html), [Redis7.4.12](https://github.com/redis/redis/releases/tag/7.4.12), [Twitch2.5.0](https://github.com/rangermix/TwitchDropsMiner/releases/tag/v2.5.0), [PostgreSQL version policy](https://www.postgresql.org/support/versioning/), [Veeam12.3 release information](https://www.veeam.com/kb4696), [.NET support policy](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core).
