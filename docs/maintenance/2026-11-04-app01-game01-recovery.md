# APP01 and GAME01 recovery — 4 November 2026

## Result

APP01 application service restored on kernel **7.0.0-42-generic**; GAME01 already runs the same patched kernel and passes service/game checks. **The storage hardware incident is unresolved.** This is service restoration, not a durable storage repair or blanket vulnerability closure.

User requested continuation of the previous patch order, confirmed physical V28CM02 online, and said the external drive is no longer available. Existing service patches (UTIL01 Python/.NET/PostgreSQL and DC02/DC01/UTIL01 Tools) were checked in their completed records rather than repeated.

## APP01

ESXi initially reported PoweredOff, matching the prior incident. Powered on once through the validated ESXi API. Before the latest canonical incident narrative was recovered, the preserved preboot backup/manifest had been checked; future sessions must start with the canonical handoff before a recovery action.

Boot-time **fsck -a** ran before root became writable, recovered the journal and forced a check because errors were present. The log at /run/initramfs/fsck.log records exit **1 (errors corrected)**, 01:37:58–01:38:00 UTC. Root subsequently mounted read/write; tune2fs reported clean. No mounted fsck or forced writable remount was performed.

This boot also logged another **Hardware Error / Internal target failure**, READ(10), sda sector4196360. ESXi SSD PHYM816201EH1P9DGN increased from25/22/1 to **26 failed commands /23 failed reads /one failed write**. A final sample at 02:00 UTC remained26/23/1. No new ext4 abort was present in the subsequent samples, but a clean filesystem check and working HTTP routes do not clear the hardware fault. ESXi exposes only the original four-extent DATASTORE; no separate healthy datastore was found. Do not remove an extent in place or repeatedly boot the original disk.

Six containers restarted with the host. Explicitly started the previously stopped Nextcloud/cron containers and disabled Nextcloud maintenance after the database answered pg_isready. All eight containers run; configured Authelia, guacd and PostgreSQL health checks passed after startup. Nextcloud34.0.4 reports installed=true, maintenance=false, needsDbUpgrade=false; LDAP configuration test passed. Docker/Wazuh/WireGuard and scoped Wazuh/Twitch transit services active, zero failed systemd units, clean dpkg audit. Running42 and retained38 fallback kernel/initrd files remain.

Verified public HTTPS: Git200; drive/games/security/Twitch/mail302. UTIL01 monitoring at01:59:42 UTC reports all expected directory/mail/storage/Git/games reporters healthy. Its aggregate storage label does **not** override the independently observed physical disk errors.

## GAME01

Running 7.0.0-42, no reboot-required marker, clean dpkg audit, zero failed services. Wings/nginx/PHP8.3/PHP8.4/Pelican queue/Docker/Wazuh active; Minecraft container running24hours. Public panel302 and unauthenticated Wings401. Direct Java status protocol on192.168.1.157:25565 returned **Minecraft1.21.1/protocol767**, 0/20 players. This is a status handshake, not a player login/gameplay test. No GAME01 restart, package install or world modification was needed. Retained38 fallback.

## Recovery protection

At **02:12:54 UTC**, physical **V28CM02** verified all six encrypted recovery files at **C:\ProgramData\SkyGrid\Recovery\APP01-20261104**. Encrypted and decrypted SHA256 checks passed for each file; required archive paths (/etc, /opt/skygrid, /opt/skygrid-access, /opt/skygrid-remote) were present. The original archive is 770,159,432 bytes and SQL dump 7,921,779 bytes, matching the preboot hashes. Persistent Nextcloud and Gitea mounts were independently confirmed under /opt/skygrid. This is the preserved preboot state, not a new post-recovery application snapshot.

Encrypted with AES256 CMS to the existing V28CM02 recovery certificate (thumbprint 11DA895CBA15E4C30B0C2367FB73F477760772CE). Windows' whole-file CMS decoder hit a size limit; a streaming verifier used the existing Windows RSA private-key operation and AES decryption in memory without exporting the private key. Decrypted verification files were removed; encrypted files, public hash manifest and verification.json remain in the restricted directory. Helpers remain under V28CM02's C:\Users\admin\Documents\Codex (CmsStreamDecrypt-20261104.cs and Verify-APP01Recovery-Stream-20261104.ps1).

Transfer used the existing authenticated files share, with encrypted-only staging restricted to SYSTEM/local Administrators/SKYGRID\hunter.adams.da. A temporary LAN encrypted-only HTTP transfer attempt was abandoned; its listener and exact temporary firewall rule were removed and independently verified absent. No public DNS, persistent access account or plaintext recovery share was created.

This supplies a targeted recovery copy outside ESXi's storage failure domain. It does **not** establish a full VM backup or an isolated application/VM restoration test. Preserve V28CM02's recovery certificate/private key and existing separate recovery-key procedure.

## Previous patch order and remaining work

- Completed/verified earlier: Node24.22.1; TWITCH01/GAME01 kernel42; UTIL01 Python3.15.2/.NET8.0.33/PostgreSQL15.19; DC02/DC01/UTIL01 Tools12.5.4. No reinstall of completed batches in this session.
- APP01 activation/application restoration now verified, with active storage risk above. Independent archive verification is targeted recovery evidence, not a full VM restore test. Preserve/clone original APP01 disk and move/restore to healthy replacement storage before claiming a durable repair. No alternative healthy ESXi datastore is available.
- APP01 python3-pip-whl installed/candidate **25.1.1+dfsg-1ubuntu2**; targeted apt simulation offers no upgrade with configured metadata. No unsupported pip replacement or blanket autoremove. Latest successful repository refresh was in the preceding maintenance session; no new refresh/install here.
- Preserve running42 and known-working38; do not remove fallbacks to reduce scanner counts.
- Veeam component inventory remains disputed; no inventory falsification. Exchange2019-only licensing/support boundary remains; no SE/product migration or unrelated EX01 restart was introduced.
- Continue vendor-fix review, supported Exchange path, coverage work and storage replacement/migration planning in the prior ledger order.

## Refreshed scanner evidence

Certificate-validated local indexer query at **01:52:01 UTC**: **23,952 total /884 Critical /7,011 High /4,262 Medium /834 Low /10,961 unrated**. No shard failures/timeouts; totals unchanged from the preceding checkpoint. APP01 has6,775 findings/246 Critical; GAME01 has6,774/246. Seven remote agents Active; Wazuh manager/indexer/dashboard active. No suppression or finding-closure claim from boot/service restoration.
