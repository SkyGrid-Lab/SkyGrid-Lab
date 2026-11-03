# Completed changes through 3 November 2026

## 3 November 2026

- Under the user's explicit SSD-risk exception, installed UTIL01 Python 3.15.2 and .NET 8.0.33; validation/dependent monitoring passed, no reboot. Fresh Wazuh confirms 16 findings cleared (9 High, 6 Medium, 1 Low). Protected targeted rollback copies hash-verified on UTIL01/ChatGPT01, sharing ESXi storage. [Deployment evidence](maintenance/2026-11-03-service-patches-deployed.md).

- Enabled SEC01/Wazuh-manager vulnerability self-scanning and verified 3,145 persistent findings (103 Critical), expanding totals to 884 Critical /7,046 High /24,006 findings. Backed up configuration, validated it and gracefully restarted manager service only; remote agents, indexer/dashboard and public route remain healthy. Agent 000 IT Hygiene package indexing is still unresolved. No package installation/host reboot or scanner suppression; [coverage evidence and rollback](maintenance/2026-11-03-sec01-self-scan.md). Storage/independent-recovery gates remain open.

- Resumed service-remediation readiness: live index 781 Critical /6,173 High /20,891 total findings; 97.4% of total are kernel-image detections. Fixed Veeam's verified ESXi certificate mismatch with the supported same-host connection refresh; fresh inventory/host rescan passed. Staged signature/hash-verified Python 3.15.2 and .NET 8.0.33 upgrade/rollback media. No new packages/reboots; storage and independent-recovery gates remain. User confirmed Exchange 2019 licensing only. Published [3–8 November execution order, evidence and blockers](maintenance/2026-11-03-service-patching.md) and public installer manifest; no scanner suppression or inventory falsification.

- Restored Exchange mailbox access and delivered all four original queued messages (DELIVER records, zero queues, MAPI and Test-Mailflow Success). EX01 matches Microsoft's KB5126655/RPC issue. Backed up the RPC setting, staged DWORD EpmapSavedContextCap=65536, and gracefully restarted Health Manager only; Store/Transport stayed running. No reboot/database repair. The vendor-required reboot and long-term mitigation validation remain pending storage/recovery readiness; [evidence, rollback and remaining activation](incidents/2026-11-03-mailbox-connectivity.md).

- Post-certificate checks found a separate mailbox-delivery incident: four queued messages, production database Mounted=true but MAPI connectivity failing, required services/worker running. Public/transport certificate identity remains unchanged. No database or Exchange recovery mutation was attempted; [incident and recovery boundary](incidents/2026-11-03-mailbox-connectivity.md) records the unresolved state.

- Completed the authorized domain TLS rollout begun on 1 November: private-CA RDP/WinRM certificates and tested automatic renewal on UTIL01/DC01/DC02/EX01, plus DC LDAP/GC TLS. Published domain trust/internal CA DNS and updated application/container LDAP trust without weakening verification. Authenticated Gitea API access for an LDAP-linked account and Nextcloud LDAP tests passed; public site certificates and Exchange bindings were retained. EX01 uses a native-CSR renewal service after PFX-import/new-task errors; its real renewal passed. No server reboot or package update. See [deployment, evidence and rollback](maintenance/2026-11-03-domain-certificates.md).
- Saved a consistent updated encrypted issuer snapshot on V28CM02; hash, decryption and required archive contents passed there. Root-key recovery/public-key matching passed previously; full isolated CA restore/portable recovery remain open. SSD counters stayed 23/20/1 and the patch/reboot hold remains.

## 1 November 2026

- Classified the new SSD write failure from the current vmkernel log: 1 November 19:19:33 UTC, command 0x2a, sense 0x4/0x44/0x0 (Hardware Error / Internal Target Failure). Root component and permanent data loss remain unestablished. Also found an older read error on the SSD ending 00CQ; all four extent counters are recorded in the [rollout evidence](maintenance/2026-11-01-kernel-rollout.md). ESXi SSH stayed off. Workload protection and shared-storage diagnosis/replacement now take priority over further patching.

- Continued GAME01/APP01 kernel maintenance under the user's explicit off-host-backup exception. GAME01 booted 7.0.0-42.42 and passed game/service checks (pre-stop save completion unconfirmed). APP01 installed the kernel but its reboot guard stopped on SSD serial PHYM816201EH1P9DGN increasing from 22/20/0 to **23 failed commands /20 failed reads /one failed write operation**. APP01 applications were restored and verified on kernel 7.0.0-38; Git/drive/Wazuh/mail routes responded. Further patching and kernel cleanup stopped for storage investigation/protection/replacement planning. Wazuh refreshed to 1,381 Critical package findings with installed/retained kernel detections; no blanket closure claimed. No forced VM shutdown or simultaneous reboot. See [rollout and shutdown limitations](maintenance/2026-11-01-kernel-rollout.md).

- Resumed authorized patching on 1 November afternoon: UTIL01 Node 24.22.0 → 24.22.1 installed and fresh administration processes verified, with its Wazuh Node finding closed. TWITCH01 installed/booted 7.0.0-42; both miners, agents/tools and HTTP checks passed. Removed only obsolete linux-image-6.8.0-147-generic after boot validation; kept running 7.0.0-42 and known-working 7.0.0-38 fallback. Refreshed Critical package findings: 1,313 → 1,135 (301 baseline entries closed, 123 new-kernel entries added). Canonical examples confirm residual kernel CVEs still vulnerable/work in progress; no blanket kernel-CVE resolution claimed. Encrypted targeted Node/TWITCH01 backups passed off-host decryption/content checks on V28CM02. GAME01/APP01 require usable off-host recovery: Veeam repository shares DATASTORE across the four SSDs and external G: is unavailable. Exchange/Veeam package changes remain separate validated batches. SSD counters unchanged at 22/20, dependent routes and mail bridge healthy. See [resumed maintenance evidence](maintenance/2026-11-01-vulnerability-resume.md).

- Built the open-source private CA as a restricted pilot: offline ROOTCA01 off/disconnected, CA01 on .176, ACME issuance/renewal and corrected database name policy verified, revoked certificates rejected, and Windows online-revocation chain test passed with temporary trust removed afterward. User confirmed the router DHCP reservation. Domain DNS/GPO and production certificate enrollment are not activated. External G: backup is unavailable; encrypted archive and root PEM are now saved in V28CM02's desktop SkyGrid-CA-Recovery folder with a matching archive SHA256 and restricted ACLs. Passphrase remains separate in the protected vault; portable passphrase backup and an offline restoration test are still pending. Public certificates and [private CA runbook](private-ca.md) are in GitHub; encrypted keys/passphrases remain protected outside Git.

- Replaced ESXI01's old User-PC.localdomain TLS certificate with an explicitly authorized, correctly named standalone self-signed certificate (FQDN/short name/IP SANs), and installed exact public-certificate trust on UTIL01 and ChatGPT01. Fresh HTTPS by IP/FQDN passes on both; PowerCLI connects with certificate action Fail and all nine VMs remain powered on. Host-local certificate/key rollback copies retained, host config persisted, SSH stopped/TCP22 closed, no host/VM reboot. Management certificate blocker resolved; no security packages patched in this change. See [certificate trust and rollback](certificate-trust.md).

- Scheduled maintenance ran 1 November: verified and repaired Linux patch selection (SEC01 wrongly entered the remote-agent playbook), with backups and syntax/service/public-route checks. Node security MSI staged and verified but not installed. Package batches deferred: active backup job, unverified independent UTIL01 recovery and ESXi TLS trust failure preventing current SSD/console checks. Wazuh Critical count remains 1,313. No package installations or restarts occurred. Full evidence: [maintenance result](maintenance/2026-11-01-vulnerability-remediation.md). One-time Codex heartbeat removed; existing server patch timers unchanged.

## 31 October 2026

- Planned the full indexed vulnerability backlog (29,273 package findings across all severities) and created an active one-time Codex maintenance start approximately four hours after user authorization, around 02:06 EST / 07:06 UTC on 1 November. Added docs/vulnerability-maintenance-plan.md with ordered batches, preconditions, timer coordination, rollback and verification. No production packages or services were changed during scheduling/planning.

- Began Wazuh-driven vulnerability remediation with a read-only live baseline: 1,313 Critical package findings / 306 distinct CVE IDs. Added a read-only exporter and [remediation runbook](vulnerability-remediation.md). Verified Linux running kernels/cached update candidates and simulated targeted kernel updates; verified UTIL01 Node 24.22.0 and Veeam binary/inventory version discrepancy. Protected baseline saved on SEC01 with mode 0600. No patches, reboots, kernel removals or service restarts occurred. Coverage and scheduled-report freshness gaps remain documented.

- Published Wazuh at https://security.skygridlab.com after explicit user approval. Public Cloudflare DNS and the internal AD-integrated skygridlab.com zone point the hostname to EDGE01 (129.213.59.247). DC02 received the ForestDnsZones partition successfully and its DNS service was refreshed from AD; both domain controllers resolve the record.
- Activated the validated persistent Caddy route on EDGE01 with a graceful reload. Path: public HTTPS -> EDGE Caddy -> WireGuard/APP01's scoped source-NAT/forwarding -> SEC01 192.168.1.158:443. Caddy trusts /etc/caddy/trust/wazuh-root-ca.pem and validates the origin certificate's 127.0.0.1 IP SAN; TLS verification remains enabled. Wazuh's own login is retained; no indexer, manager API, or agent ports were published.
- Caddy obtained a public certificate. Verified root HTTP302 to login, login HTTP200, protected /app/wazuh HTTP302 to login, and the actual browser login page. Git returned 200; drive/games/Twitch/mail returned their expected 302 redirects and Autodiscover returned unauthenticated 401. No server reboot occurred.
- Rollback: restore /var/backups/skygrid/security-route-20261031T211337Z/Caddyfile.before and reload Caddy, remove only the security DNS A records (public/internal), and stop/disable APP01's skygrid-wazuh-transit.service if the private transit must also be removed. Its ExecStop deletes only the tagged Wazuh rules; pre-change firewall backup is /var/backups/skygrid/wazuh-transit-20261031T205429Z/iptables-before.rules.
- The renewed temporary Bastion session was deleted and subsequent authentication was rejected. Both temporary key pairs and their SSH client configuration were removed from UTIL01. The Bastion plugin is restored to Disabled; the temporary Bastion resource is verified Deleted. No active temporary administrator session remains.

- Wazuh publication follow-up: user created the temporary managed SSH session, which became Active at 21:10:53 UTC. EDGE administration as ubuntu with pinned host trust/passwordless sudo succeeded. EDGE verified Wazuh origin TLS and HTTP302 to `/app/login?`; `/etc/caddy/trust/wazuh-root-ca.pem` and a validated candidate were prepared. Original/candidate: `/var/backups/skygrid/security-route-20261031T211337Z/Caddyfile.before` and `Caddyfile.candidate`. The live Caddyfile was not changed. After explicit publication approval, the DNS A record was saved, but SSH activation failed because the one-hour Bastion session had expired while approval was pending. Removed only that new DNS record, restoring the unpublished state; the Cloudflare table confirms no security record. Oracle website authentication also expired. Sign-in/session renewal is pending; publication approval remains valid. A fresh, not-yet-enrolled key is protected on UTIL01 at `C:\ProgramData\SkyGrid\Credentials\EDGE01_bastion_20261031_renew1_ed25519`. No restart occurred, and APP01's working scoped transit remains active.

- With explicit user approval, enabled Oracle's Bastion plugin on EDGE01 and verified it Running. Created `SkyGridEdgeAdminTemp20261031` in SKYGRID-VCN/SKYGRID-PUBLIC-SUBNET, allowlisted only `47.132.201.121/32`, maximum session TTL 60 minutes, FQDN/SOCKS5 disabled. Bastion OCID: `ocid1.bastion.oc1.iad.amaaaaaa767yckiagfa2gik5xiosooixhuekwoqaivdnfwz6gdhbcuja4tpa`. A dedicated temporary private key is restricted on UTIL01 at `C:\ProgramData\SkyGrid\Credentials\EDGE01_bastion_20261031_ed25519`. The managed session form targets existing user `ubuntu`, private IP `10.0.0.242`, port 22; its public-key entry/submission is pending user handoff. No managed SSH session, reboot, Wazuh public route or DNS change has occurred. Remove the temporary session/Bastion after work and review restoring the plugin's prior disabled state.

- Installed APP01's dedicated `skygrid-wazuh-transit.service` after confirming its existing key-based `skygrid` account has passwordless sudo. The root-owned helper adds only tagged forwarding/source-NAT rules from EDGE `10.90.0.1` to SEC01 `192.168.1.158:443`, with established TCP443 return traffic. Firewall state was backed up at `/var/backups/skygrid/wazuh-transit-20261031T205429Z`; the unit is enabled/active and its `ExecStop` removes only its own rules. Oracle Run Command then confirmed EDGE-to-SEC01 TCP443 reachable. Git returned 200; files, games, Twitch and mail returned expected 302 redirects after the change.
- Independently verified EDGE01 ED25519 fingerprint through Oracle Run Command: `SHA256:0KVpaXGp5ZGBmqXmUAFiLZQUeDanK7+0XQAeAqyPHww`, matching the prior network observation. Trust-store/register enrollment is still pending.
- `security.skygridlab.com` is not published: the EX01 Cloudflare proposal was never saved, and no Wazuh Caddy/DNS route has been added. EDGE's `ocarun` command account requires a sudo password, and Caddy starts from protected `/etc/caddy/Caddyfile`. Existing EDGE administrator SSH access has not been recovered. The APP01 access limitation stated during investigation was disproved by the live sudo check; it must not be treated as a blocker.

- Verified SEC01's changed ED25519 host fingerprint directly through its ESXi VM 15 recovery console after an authorized graceful restart. The recovery filesystem stayed read-only; no passwords, SSH authorized keys, or sshd settings were changed. Normal startup was resumed and all three Wazuh services were active on an authenticated ChatGPT01 SSH check.
- Reconciled the verified SEC01 key on UTIL01 and installed a shared four-host ED25519 trust baseline on UTIL01 and ChatGPT01, with pre-change backups and IP/hostname aliases. APP01, GAME01, and TWITCH01 matched existing trust; SEC01's automation connected to all three with strict checking and confirmed their local fingerprints.
- Added `docs/ssh-host-fingerprints.md` and `config/ssh_known_hosts.verified` as the durable public-key baseline and handover procedure. EDGE01 remains independently unverified and was not trusted; ESXI01 SSH was disabled/refused, so no SSH key was enrolled there. Windows/TLS certificate fingerprints are outside this SSH check.
- UTIL01's Windows ssh-keyscan reported an unsupported KEX method. Used an isolated Paramiko diagnostic runtime for observations without disabling host verification. UTIL01-to-SEC01 SSH later timed out while ChatGPT01-to-SEC01 worked; this client-specific issue remains unresolved.

## 27 October 2026

- Updated the MSI-managed Cloudflare Tunnel connector on SKYGRID-EX01 from `2026.9.3` to `2026.10.5` using the official Windows amd64 MSI after validating its published SHA256 (`13de1bd2d40f0d896fc7875d663f9180c1bace50981349cd323f50711643d01d`).
- Preserved the existing Cloudflared service command and tunnel credentials. The installer exited `0`, the service restarted successfully, and no reboot was requested. A copy of the previous executable remains under `C:\ProgramData\SkyGrid\CloudflaredUpdate\20261027-153211` on EX01.
- Verified the Cloudflare dashboard reports `skygrid-exchange` Healthy with one SKYGRID-EX01 Windows amd64 replica on `2026.10.5`. Public OWA returned HTTP 302 and Autodiscover returned the expected unauthenticated HTTP 401 after the update. The two published routes were unchanged. No administrative passwords or tunnel tokens were saved in this repository.

## 26 October 2026

- Investigated two deferred EDGE01 messages and confirmed SMTP timeouts through UTIL01. EDGE01 Postfix and WireGuard were active, the configured relay was `10.90.0.2:2526`, and EX01 answered on `192.168.1.152:25`; UTIL01 had no SMTP bridge listener despite running IP Helper and WireGuard services.
- Restarted only UTIL01's IP Helper service after checking dependencies. The existing `10.90.0.2:2526` listener returned and supplied SKYGRID-EX01's valid SMTP greeting. No port-forward configuration, firewall rules, credentials, or retired EX02 routes were changed.
- Verified from EDGE01 at 21:48 EDT that the restored bridge returned EX01's SMTP greeting; `postqueue -f` succeeded and the subsequent queue query reported zero messages with no errors at approximately 21:49 EDT. This confirms the two previously observed messages are no longer deferred on EDGE01; final mailbox delivery was not independently checked.
- The missing listener has recurred after earlier bridge repairs. Review boot/service ordering and listener health monitoring separately; a running IP Helper service alone is not proof that the SMTP listener exists.

## 24 October 2026

- Added a sanitized, repository-native control handoff for ChatGPT01, including root `AGENTS.md` operating rules, a current-state record, a takeover and acceptance checklist, and reusable administration prompts. Credentials and other secret material remain excluded.
- Created a restricted, DPAPI-protected credential vault on ChatGPT01. Verified locally decryptable records for APP01, GAME01, TWITCH01, ESXI01, Gitea, and Cloudflare; transferred the SEC01 SSH key through a temporary certificate-encrypted envelope; and removed the transfer certificate and envelope afterward. No secret values were added to Git.
- Designated GitHub as the canonical durable knowledge source while retaining the internal Gitea repository as a fallback mirror.
- Verified the first controlled Windows security-patching cycle completed successfully on DC02, DC01, EX01, and UTIL01 with healthy postchecks and no required reboot.
- Completed and verified the independent emergency Veeam-chain copy: 38 files totaling 254,072,838,297 bytes, with backup metadata and chain files present, zero reported copy failures, restricted destination permissions, and no temporary drive mapping left behind. A restore test remains outstanding.

## 23 October 2026

- Completed a successful full Veeam backup of the SkyGrid VM set and started an independent emergency copy to removable local storage. The copy is resumable and is being verified by file count, total bytes, metadata, and backup-chain file types before it is accepted.
- Enabled staged weekly security patching: Windows servers install approved security and critical updates on Saturday in dependency-aware windows, while SEC01 updates Linux hosts sequentially on Sunday. Automatic reboots remain disabled and post-update service validation is required.
- Enrolled APP01, GAME01, TWITCH01, and SEC01 in the Linux patch workflow and verified Ansible connectivity to every managed Linux target.
- Investigated ESXi storage errors affecting SSD serial `PHYM816201EH1P9DGN`. The device recorded 22 failed commands and 20 failed reads during the incident; the counters have not increased and no later matching vmkernel errors have appeared since 22 October at 20:37 EDT.
- Kept the affected SSD under observation and preserved independent backups. A stable counter does not clear the hardware fault; replacement remains appropriate if errors recur.

## 21 October 2026

- Joined ESXI01 to `ad.skygridlab.com`, replaced public/router DNS with both SkyGrid domain controllers, registered `ESXI01.ad.skygridlab.com` in internal DNS, and verified domain login through the automatically authorized `ESX Admins` security group. The temporary join credential was removed after verification.

## 20 October 2026

- Added a reusable UTIL01 installer that starts Desktop Commander Remote automatically at administrator logon, detects the command-line based agent without spawning duplicates, records a local startup log, and falls back to the per-user Startup folder when scheduled-task creation is unavailable.
- Repaired the live graceful-shutdown worker deployment so Windows PowerShell loads the DPAPI assembly before decrypting the machine-scoped ESXi credential. The failed request remained fail-closed and did not power off any VM.
- Restored the UTIL01 SMTP port-forward listener after an IP Helper service restart, verified the live EX01 route, and hardened the bridge recovery script so it removes the retired EX02 fallback and exposes only `10.90.0.2:2526` to the WireGuard edge peer.
- Routed the portal shutdown control through the existing authenticated monitoring gateway allowlist and added readable handling for non-JSON gateway errors.
- Added a protected, audited graceful-domain-shutdown workflow for the portal. It requires Domain Admin authentication and typed confirmation, refuses unknown powered-on VMs, never force-powers off a guest, and queues ESXI01 maintenance mode before UTIL01 shuts down last.
- Audited and simplified the repository. Current service, architecture, and operations documents now distinguish live verified services from retired or historical components.
- Removed active-service claims for retired Colibri and EX02, corrected the portal generation reference, marked old VCSA/Veeam/multi-host material as historical, and documented ESXI01 `.137` as the verified management endpoint.
- Added an explicit current-state rule to the README so old provisioning and migration scripts are not mistaken for replayable runbooks.
- Completed an additional Windows-domain and Linux-host hardening pass without interrupting authentication, mail, or public services.
- Enforced NTLMv2-only authentication, mandatory SMB signing, WDigest credential protection, anonymous-enumeration restrictions, expanded security auditing, and larger Windows event logs on DC01, DC02, EX01, and UTIL01.
- Enabled Defender cloud/PUA protection and disabled the Print Spooler on both domain controllers.
- Verified APP01, GAME01, and TWITCH01 use key-only SSH with root login denied; tightened SSH session limits and applied kernel/network hardening compatible with the private WireGuard routes.
- Installed and enabled Fail2ban on TWITCH01. UFW and unattended updates remain active.
- Revalidated Active Directory replication with zero failures. Monitoring, the public portal, Git, Pelican, both Twitch miner endpoints, and Exchange remained healthy after the changes.
- Stored per-host Windows pre-change snapshots under `C:\ProgramData\SkyGrid\Security\hardening-before-*.json`. Existing recovery databases and EX02 audit evidence remain preserved.
- Removed the temporary LAN-only SSH-key bootstrap service and firewall rule immediately after TWITCH01 enrollment.
- Deferred LDAP signing/channel-binding enforcement, legacy TLS removal, and the remaining EX02 server-object cleanup until compatibility or supported Exchange removal work can be scheduled.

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
