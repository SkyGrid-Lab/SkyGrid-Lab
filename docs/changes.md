# SkyGrid change log

**2 January 2027 | 07:42 UTC | Scheduled backup finished**

Veeam session 9fb8db10-10cd-418c-ad2d-09403b4af8d6 ended successfully at 07:42:14 UTC. All ten VM tasks succeeded. The session window contains ten distinct VM restore points with zero catalog corruption flags. UTIL01 F: had 820 GiB free. The December 27 full also retained ten points. Prior native Validator coverage extends through the first incremental only. No January 2 byte validation, boot test or Exchange application consistency is established.

UTIL01 recorded ten Disk 4 surprise removals (157) since 07:00 UTC. Their cause remains unverified. No events 7, 11, 51, 129 or 153 appeared in that query. Keep the read-only hold for storage review, independent protection and outstanding VM coverage. All ten AD replication rows reported zero failures. From ChatGPT01, TWITCH01 TCP 8080 and 8090 connected. TWITCH01 8081 and UTIL01 8091 did not. Evidence is in the controller's 7012-vbr.txt and 7012-repl.csv.

**2 January 2027 | 07:18 UTC | Scheduled backup in progress**

Session 9fb8db10-10cd-418c-ad2d-09403b4af8d6 was Working with five successful tasks, SEC01 in progress and CA01, DC01, DC02 and UTIL01 pending. F: free space fell from 1,302.3 GiB before the run to 1,057.2 GiB. DataStore had 3,473.7 GiB free. Recheck capacity and all ten points after completion. Jellyfin and Checkmk remain outside this session.

The December 27 full still showed ten successful tasks and ten distinct points with no catalog corruption flags. Prior native validation covers the full and first incremental only. Independent protection and physical disk review remain open.


**2 January 2027 | 01:16 UTC | Read-only service checks**

UTIL01's existing SMTP bridge still maps 10.90.0.2:2526 to 192.168.1.214:25. UTIL01 listens on TCP 8091 locally, while the ChatGPT01 connection did not complete. TWITCH01 had no local listener on 8081. Miner 1 returned HTTP 200 on 8080 and maintenance returned HTTP 401 on its LAN address. Both DCs showed zero replication failures. Both still resolve the separate ex01.skygridlab.com record to .152 and mail and autodiscover to .214.

The December 27 full and January 1 nightly again showed ten successful tasks and ten distinct points each with zero catalog corruption flags. Native Validator results cover the full and first incremental. The same-array repository, physical SSD incident and Disk 4 event 157 review still block disruptive recovery. No production changes.


**1 January 2027 | 09:46 UTC | Nightly scope review**

ESXi showed 12 powered-on VMs. The January 1 nightly session covered 10. SKYGRID-Checkmk01 and SKYGRID-JELLYFIN01 were running but absent from its tasks. Confirm protection requirements separately before expanding the job. ROOTCA01 and both retired DCs were off.

The December 27 full and January 1 nightly each had 10 successful tasks and 10 distinct restore points with zero catalog corruption flags. F: had 1,302.3 GiB free. Prior native validation covers only the full and first incremental. Separate hardware protection, physical SSD assessment and Disk 4 event 157 review remain open. No production changes.

**1 January 2027 | 07:19 UTC | Nightly backup completed**

Veeam session a435de92-3ac8-412b-8d0b-fc795ee9e037 ended successfully at 07:18:18 UTC. All ten VM tasks succeeded. The catalog showed one new point for each expected VM and zero corruption flags after completion. The temporary flag on the unfinished UTIL01 point cleared. F: had 1,302.3 GiB free. UTIL01 logged ten Disk 4 surprise removals (event 157) at 07:01-07:05 UTC. Cause unconfirmed. Disks 0-3 were online with F: on Disk 3.

Native Validator coverage remains limited to the December 27 full and first incremental. No boot or Exchange consistency test. Independent protection and physical SSD assessment remain open. Continue read-only. Both DCs reported successful replication and still returned .152 for ex01.skygridlab.com. TWITCH01 port 8081 remained unreachable from both hosts. UTIL01 listened on 8091 but the remote status request timed out. No production changes. GitHub only, mirror unverified.

**1 January 2027 | 06:47 UTC | TWITCH01 second miner unreachable**

ChatGPT01 and UTIL01 received HTTP 200 on 192.168.1.35 port 8080 but no response on 8081. ChatGPT01 repeatedly timed out connecting to 8081, including a 12-second attempt, after a 06:16 UTC pass. Maintenance returned 401 on 8090. Check the second miner and listener before any repair. Cause unknown. No restart or network change.

Read-only hold continues. The December 31 Veeam session remains the latest before the 07:00 UTC schedule. Ten successful tasks and ten points with no catalog corruption flags. Validator coverage remains limited to the full and first incremental. Independent protection and physical SSD assessment remain open.

**31 December 2026 | 19:16 UTC | UTIL01 backup catalog available again**

Service Control Manager recorded Veeam Backup Service running at 19:01:31 UTC. PostgreSQL and Veeam are running, with listeners on 9392 and 8091. The installed Veeam module requires PowerShell 7.6 or later. A local PowerShell 7 query on SKYGRID-UTIL01 confirmed ten successful tasks for full b0344245-f0a2-4123-9ffe-23aa3719917e and ten for the latest session af0f3df4-4ad8-4c02-9d52-e6ba88f48674, which ended at 07:20:54 UTC before maintenance. All ten expected latest points were present with zero corruption flags. F: had 1,369.5 GiB free. Verify the next scheduled run. Maintenance completion and later incremental file integrity remain unconfirmed. The 27 December Validator results cover only the full and first incremental. No boot or Exchange consistency test. Same-array storage and physical SSD health remain open. Read-only hold continues.

**31 December 2026 | 18:48 UTC | UTIL01 backup verification interrupted**

UTIL01 booted at 18:36 UTC. Service Control Manager recorded Veeam Backup Service running at 18:37:03 and stopped at 18:44:09 UTC. It remained stopped at recheck. TCP 9392 refused the Veeam session query. Windows Installer recorded Veeam Backup Update Service installation activity. Maintenance scope and outcome are unconfirmed. PostgreSQL was running, monitoring listened on 8091 and F: had 1,369.5 GiB free. Preserve the earlier successful incremental evidence. Recheck maintenance status, service, session history and restore points before relying on the next schedule. No restart or backup initiated. Read-only hold continues.

**31 December 2026 | Internal DNS discrepancy under review**

Both DCs directly list ex01.skygridlab.com at 192.168.1.152 in the internal skygridlab.com zone. Both resolve SKYGRID-EX01.ad.skygridlab.com, mail.skygridlab.com and autodiscover.skygridlab.com to 192.168.1.214 and SKYGRID-CA01.ad.skygridlab.com to 192.168.1.219. Replication returned zero errors. Confirm the purpose and consumers of the separate .152 record before any change. No DNS or mail changes made. Automatic recovery remains read-only. GitHub only, mirror unverified.

**31 December 2026 | Nightly incremental verified at 07:21 UTC**

Veeam session af0f3df4-4ad8-4c02-9d52-e6ba88f48674 finished successfully. All ten tasks succeeded. Ten distinct restore point object IDs matched the ten included objects. The unfinished UTIL01 point was flagged during processing and cleared at finalization. No final flags or failed task log entries remained. F: had 1,369.5 GiB free. JELLYFIN01 and ROOTCA01 remain outside this scope.

The logical RAID device still showed five failed commands and zero failed reads or writes. Independent protection and physical SSD health remain unresolved. December 27 Validator results do not cover this incremental. Boot recovery and Exchange application consistency remain untested. Keep automatic recovery read-only. GitHub only, mirror unverified.

**30 December 2026 | Nightly backup coverage verified**

Kerberos to SKYGRID-UTIL01.ad.skygridlab.com succeeded after both DCs and VMware Tools agreed on 192.168.1.154. Use SKYGRID-UTIL01 for the guest name check. The stock controller probe still stops on old inventory names. A separate strict TLS check verified RAID identity, privileged CA01 access and all 13 previously recorded VM identities.

Veeam session de87aa98-a3c3-4c06-8d55-797f752832a1 ended successfully at 07:20:21 UTC. All ten tasks succeeded. Ten restore points matched included job object IDs and each job BIOS UUID matched its live ESXi VM. DC01 and DC02 map to active MoRefs 33 and 34, excluding retired 20 and 21. No point was flagged corrupt. F: had 1,386.5 GiB free. JELLYFIN01 and ROOTCA01 are outside this job.

December 27 Validator results do not validate the December 30 points. No boot restore or Exchange application consistency test was performed. Independent protection and physical SSD health remain unresolved. No production changes. Local evidence includes live1545.json, util1546.json and map1547.txt in the controller evidence folder. GitHub only, mirror unverified.


**29 December 2026 | Patch and service verification**

[Patch report](maintenance/2026-12-29-patch-sweep.md) covering Windows runtimes and Defender, Ubuntu, Nextcloud, media automation, the mail connector and post-restart checks. Directory replication passed. One application account still needs verification.

**28 December 2026, 16:45 UTC | Live ESXi object mapping**

Active SKYGRID-DC01 and SKYGRID-DC02 are MoRefs 33 and 34 with VMX paths under the respective (2025) folders. Retired DC01 and DC02 are powered off at 20 and 21 in the unsuffixed folders. Check current Veeam job objects and restore points against 33 and 34 before relying on DC coverage. AD roles and replication remain unverified.

SKYGRID-ChatGPT01 (32) matches the recovery VMX path and local MAC. SKYGRID-TWITCH01 (29) matches the repaired MAC. Strict TLS and RAID identity passed. The unchanged probe requires unprefixed names and stopped before CA guest access. No production changes. Local UUID inventory is in evidence/identity-blocker-20261228T164539Z.json. GitHub only, mirror unverified.

**28 December 2026, 00:15 UTC | DC inventory changed, controller check still blocked**

Strict ESXi TLS and RAID identity passed. ESXi now lists SKYGRID-DC01 and SKYGRID-DC02 powered on with Tools running, and DC01 (retired) and DC02 (Retired) powered off. The prior (2025) labels are absent. Names alone cannot establish continuity, AD roles, replication or Veeam coverage. Reconcile VM UUIDs and managed object references with the job before relying on the December 27 validated chains. The probe still expects ChatGPT01 and TWITCH01 where inventory shows SKYGRID-ChatGPT01 and SKYGRID-TWITCH01. It exited before CA01 guest access. No production changes.

**27 December 2026, 23:44 UTC | Controller inventory check blocked**

ESXi reported both SKYGRID-DC01 and SKYGRID-DC02 powered off and both corresponding (2025) VMs powered on with Tools running. AD roles and replication remain unverified. The probe expected ChatGPT01 and TWITCH01 but found SKYGRID-ChatGPT01 and SKYGRID-TWITCH01. Strict TLS and RAID identity passed. The probe stopped before CA01 guest access. Reconcile VM identities and Veeam object references before relying on current coverage. The 08:17 validation applies only to the earlier ten chains. No production changes by this run.

**27 December 2026, 08:17 UTC | Backup verification complete for the ten running VMs**

Both the full session `b0344245-f0a2-4123-9ffe-23aa3719917e` and scheduled incremental `f8d100a7-c1c2-4cdc-8834-55ade84e4cfb` succeeded on all ten VMs. The temporary UTIL01 flag cleared. All 20 restore points were unflagged. Native Veeam Validator 12.3 finished sequentially against each VBM. All ten per-VM XML reports show Success with one VBK and one VIB each, zero incomplete and zero failed files. All ten exit codes were zero. The earlier selection errors are superseded. Reports remain on UTIL01 in `C:\ProgramData\SkyGrid\Recovery\NightlyBackup-20261226\Validator-20261227T0747Z`.

This verifies native chain integrity within Validator's scope. No boot restore or Exchange application-aware recovery was tested. ROOTCA01 remains outside the job. The repository shares the physical RAID and the SSD incident remains unresolved. Future controller checks are read-only. Do not repeat this completed validation or launch another backup automatically.

**27 December 2026, 07:48 UTC | Nightly backup verification**

The scheduled incremental `f8d100a7-c1c2-4cdc-8834-55ade84e4cfb` finished successfully at 07:20:11 UTC. All ten VM tasks succeeded in both sessions. At 07:46 UTC all ten full and ten incremental points were unflagged, including UTIL01. F: had 1,798,228,410,368 bytes free.

Native Validator 12.3 could not select the last point by job ID and accepts one VBM per invocation. Sequential validation of the ten VM metadata files began on UTIL01. ChatGPT01 reached 7% at 07:48. Before any further validation, check worker PID 7404, Validator and `C:\ProgramData\SkyGrid\Recovery\NightlyBackup-20261226\Validator-20261227T0747Z` on UTIL01. Inspect per-VM XML, errors and status.txt for coverage and failures. Avoid duplicate runs. Integrity remains pending. No boot test or Exchange application consistency verified. F: shares the physical RAID and the physical SSD incident remains open.

**27 December 2026, 07:17 UTC ? Backup verification** ? Full session `b0344245-f0a2-4123-9ffe-23aa3719917e` finished at 02:40:22 UTC. All ten VM tasks succeeded. The F: repository lists one full point for each expected VM with no corruption flags. The scheduled incremental `f8d100a7-c1c2-4cdc-8834-55ade84e4cfb` was still working. Its unfinished UTIL01 point had IsCorrupted=true at 10% progress with zero failed task log entries and 1.798 TB free. Recheck after finalization before running native Validator. A persistent flag or new I/O error requires investigation. No boot test or Exchange application consistency verified. The repository shares the physical RAID and the SSD incident remains open.

## 27 December 2026 UTC

Refreshed the repository homepage, service directory, network diagram, operations guide, security notes and administrator handoff after the RAID migration. The [storage report](maintenance/2026-12-26-util-share-disk-and-nightly-backups.md) records the share verification, Veeam catalog repair and recovery limits.

At 02:16 UTC on 27 December, the full session was still working at 25% with 189.2 GB transferred and 2.02 TB free on F:. DC01, DC02, EX01 and APP01 tasks succeeded. GAME01 was at 51%. TWITCH01, ChatGPT01, SEC01, CA01 and UTIL01 were pending. The full run, ten restore points and backup integrity still need verification. The daily schedule is enabled for 2 AM Eastern.

## Backup recovery resumed ? 27 December 2026 02:00 UTC

The configuration-only duplicate-record repair completed26December22:50:59UTC, removed only stale record a6dda4c5-e1ec-4181-a681-42b20b33ad7d, preserved disk files and independent recovery copies, and re-enabled the production schedule. A new full backup session b0344245-f0a2-4123-9ffe-23aa3719917e started27December01:59:36UTC and passed the prior failure point: Working,10currentVMs, DC01 processing, others queued under the one-task repository limit, UTIL last. No successful full backup or integrity validation is yet claimed. Destination remains the separate UTIL F: BACKUP disk; E: share verified119files/116,457,169,076bytes and accessible at the original UNC. ROOTCA remains intentionally offline with cold recovery retained. Monitor this exact active session; do not start a duplicate. After completion verify all task results/restore points and run native backup integrity validation. Preserve same-host backup limitations and the unresolved physical SSD incident.

## Read-only controller verification ? 26 December 2026, 22:15?22:19 UTC

Both DCs returned successful replication results. Their authoritative internal A records agree. SKYGRID-EX01.ad.skygridlab.com, mail.skygridlab.com and autodiscover.skygridlab.com point to 192.168.1.214. **Two additional internal A records still point to 192.168.1.152** ? ex01.skygridlab.com and skygrid-ex01.skygridlab.com. Confirm intended use and dependencies before any correction. No public DNS conclusion or change. UTIL's existing 10.90.0.2:2526 proxy still targets .214:25. OWA returned 302.

Both DCs point pki and skygrid-ca01 in ad.skygridlab.com to .219. CA01's skygrid-step-ca and nginx were active and guest-local issuer health returned 200 with existing CA trust. UTIL's local HTTPS status returned 200. ChatGPT01 timed out reaching both 9443 and 8091. TWITCH01 returned 200/200/401 on 8080/8081/8090. UTIL D had 56.7 GiB free.

Strict ESXi TLS, four-member RAID5 identity and all 11 expected guests passed the handoff probe. ROOTCA01 remained off. V28's saved pause receipt was present. Live WinRM confirmation was unavailable. No production changes. Automatic changes remain blocked pending independent protection, backup scope and repository review, and physical member assessment. DHCP reservations remain unverified.

## Exchange and CA restored ? 26 December 2026 21:54 UTC

EX01 now uses verified router DHCP192.168.1.214; CA01 uses192.168.1.219. Original NICs are connected/startConnected=true. The owner approved EX01's UAC helper; existing DOMAINADMIN now works normally with full guest privileges. No password reset/new credential export. Do not apply the older .177/.178 proposals over this working recovery; permanent gateway reservations still need verification.

Private DNS, UTIL's existing SMTP bridge and EX01's narrow monitoring-source rule were repaired. Both DCs agree on the updated names. Exchange Transport is running, mailbox database mounted, MAPI passed, queue empty; public OWA reaches sign-in, Autodiscover correctly requests authentication, and bridge STARTTLS validates the current mail certificate through12March2027. EX01 reports fresh metrics. No message was sent or user mailbox read.

CA issuer TLS/health passed. Corrected its stale self-hosts override, preserving rollback; normal wait-online/certbot runs succeeded and pilot certificate renewed through25January2027. No failed CA units remain. EX01's active managed leaf through18January now passes online chain/revocation validation. Expired superseded leaves retained.

Three active dashboard alerts remain: Starlink telemetry, unresolved physical SSD assessment, and no recent nightly Veeam success. Veeam remains disabled with last success20December and only60.8GB free at its local destination; current scope/references and independent destination still need review. All three shelf sensors report offline despite a fresh collector. Gateway pin differs and strict TLS fails, so reservations/UniFi telemetry remain blocked on trusted administration. Sites version50 fixes misleading backup wording. The sole scheduled controller was re-enabled with current-state/read-only gates; disruptive work remains held. [Full evidence and rollback](maintenance/2026-12-26-exchange-and-ca-recovery.md).

## Drive carrier identified ? 26 December 2026

Owner's listing identifies passive Precision-compatible1B51FK200-600 trays; photos/package contents establish the mechanical carrier only. The stationary LED-equipped backplane and signal cabling remain unverified. No tray removal is needed to identify this model. [Listing evidence and remaining inspection](maintenance/2026-12-26-drive-bay-led-investigation.md).

## Drive-bay LEDs: hardware identification required ? 26 December 2026 16:12 UTC

The owner requests functional per-bay activity lights and corrected their observation: none worked before or after RAID. Read-only ESXi checks confirm Precision5820/9341-8i/four-member RAID5; logical failed-command count remains5 with zero failed reads/writes. No enclosure LUN is exposed by this inventory, no controller CLI package is enrolled, and shell/SSH remain off. Physical bay LED electronics/backplane/cable sideband and the current LED setting are unverified.

Dell documents a compatible-backplane dependency; matching SATA-carrier reports describe passive bays without LEDs. This host's parts are not yet identified. Obtain rear-of-bay/board-label and complete cable photos before choosing hardware or changing LED settings. Do not infer hot-swap capability from removable carriers or a logical volume's IsRemovable flag. No production setting or firmware change, write-load test or drive removal occurred; this feature is not complete. [Investigation and next steps](maintenance/2026-12-26-drive-bay-led-investigation.md).

## Active-alert repairs verified ? 26 December 2026 16:06 UTC

Ten screenshot alerts reduced to six in a fresh authenticated response. Started the existing BRC1-27 through Wings; its original world loaded and Minecraft status25566 returns26.3 (modded25565 also responds). SEC01's normal wait-online retry passed; Wazuh services active/no failed units. With the owner's explicit approval, repaired TWITCH01's stale netplan MAC selector while retaining.35, gateway and DC DNS. Both miners healthy/HTTP200, maintenance active on8090, no failed units; public routes correctly require authentication. Root-only original network configuration and receipts preserved.

The ESXi incident remains critical but now accurately describes the open pre-RAID SSD fault and unverified physical member health; matcher includes the new controller. Live Network collector port catalog corrected to8080/8081/8090. Fresh observer output confirms the four resolved conditions are gone. No timestamp-comparison bug was found or changed.

Remaining six alerts: EX01 missing report, Starlink telemetry, unresolved physical SSD assessment, CA01 certbot/wait-online, and no recent nightly backup. Veeam job is disabled, still lists pre-import VM identities, and targets UTIL D: with only60.8GB free. SaveDaWorld is online with587.6GB free; existing recovery sources preserved. Do not enable/start the stale job. EX01 credential and CA DHCP allocation remain blocked; held UTIL certificate query still awaits review. Sole-controller prompt updated. [Evidence, remaining work and rollback](maintenance/2026-12-26-active-alert-remediation.md).

## Live Network website published ? 26 December 2026 15:46 UTC

Published Sites version49 at https://skygridlab.com/#network, source34b00458002286d1645ac0195cba3fdc54803115. Added the administrator-only live11-VM topology, MAC-matched reported IPv4, NIC isolation/power state, configured ports, negotiated1Gbps host link and current RAID logical capacity/free space. ROOTCA is intentionally offline; EX01/CA01 show isolated and TWITCH's LAN IP unconfirmed. Replaced the obsolete dated maintenance banner with current recovery status; stale/error data does not imply healthy state.

UTIL's GET /admin?network=1 remains inside the existing Domain Admin session gate: anonymous401, authenticated200 with11VMs, POST405. A single-instance read-only ChatGPT01 collector runs every minute while hUnte remains logged on; several actual/scheduled runs passed. It uploads only its own small metadata file through strict-TLS VMware Tools, with credentials in memory from the existing restricted vault. No new listener, firewall/DNS/VM/storage/mail change or second model/controller. Browser desktop/phone preview, JavaScript/state checks, native deployment and custom-domain HTML passed; private browser sign-in was not tested.

UniFi's saved December20 samples are hidden as stale. Its running collector fails pinned gateway TLS with self-signed-certificate verification failure; trust was not weakened or a replacement certificate silently enrolled. Gateway identity/trust verification is still required for live bandwidth graphs. Mail credentials and the separate UTIL certificate-binding review remain pending. [Details and rollback](maintenance/2026-12-26-live-network-website.md).

## Certificate validity audit ? 26 December 2026 15:29 UTC

Strict public TLS passed for11 configured portal/application/mail/autodiscover names; active expiries range29January?5March2027. Mail still returns530/error1033 despite valid Cloudflare TLS. DC01/DC02 live LDAP/GC/WinRM and RDP bindings use valid January18 leaves; UTIL managed/RDP selection also expiresJanuary18. ESXi is valid throughFebruary2029; inspected Wazuh certificates and the root/issuer remain current. No immediate expiry-driven renewal was necessary for these active selections. Old superseded Windows certificates were retained.

UTIL contains the replacement files certificate expiring12March2027, but its actual HTTP/SMB mapping check is **awaiting Run confirmation in Desktop Commander's review panel**; it was not executed/retried through another path. Public drive.skygridlab.com passes TLS; files.skygridlab.com on public443 fails handshake but is not the catalogued browser files endpoint and does not prove an expired certificate. Remote monitoring8091 times out.

Private renewal tasks report a failed last check while CA01 remains isolated; future unattended renewal and revocation retrieval need validation after issuer connectivity is restored. EX01 private/IIS/SMTP/Auth certificates remain inaccessible pending guest credentials. No private key export, CA/recovery identity rotation, forced renewal, trust bypass or production certificate change occurred. This is not an all-certificates-clear claim. [Full audit](maintenance/2026-12-26-certificate-audit.md).

## Exchange mail-access request ? 26 December 2026 15:20 UTC

The owner requested repair of the internal Exchange/Cloudflare destination to regain email access. Read-only checks found EX01 MoRef24 powered on but NIC disconnected, still reporting192.168.1.152 (approved replacement192.168.1.178 not yet applied). Internal mail.skygridlab.com returns obsolete .152 and retired EX02 .153. A forced public-DNS HTTPS request returned HTTP530 /Cloudflare error1033, consistent with the EX01 connector being offline. This is not established as a Cloudflare origin-IP-only fault.

No usable EX01 credential exists in ChatGPT01 or UTIL01's enrolled records; prior isolated domain login failed. Prepared and launched ChatGPT01's secure existing-administrator entry helper Enter-EX01-RecoveryCredential.ps1. It validates through exact-VM VMware Tools, checks the actual guest name/admin privilege and only then stores EX01.clixml using Windows DPAPI in the already restricted local vault. It performs no guest network/service change. Receipt evidence/exchange-credential-entry.json records readiness or failure without secrets; a prior prompt-launch failure was corrected by explicitly loading the Windows PowerShell security module. Current helper process4052 awaits entry. No passwords should be sent in chat.

The existing Cloudflare vault credential was rejected by API authentication; no Cloudflare configuration was changed or fetched successfully. Preserve public DNS/MX and TLS/auth settings. After valid EX01 access, inspect its current cloudflared service and local origin first; verify approved target uniqueness, exact NIC, rollback, internal DNS/bridge dependencies and route consistency before reconnecting it. Repair existing internal destinations needed for mail access under the owner's request; do not infer approval for a new mail topology, retired EX02, public DNS changes or authentication weakening. The vault accessor currently excludes EX01 from its name validation; adapt safely with a preserved prior helper after actual EX01 enrollment, or import only that approved scoped record in memory.

No production routing, DNS, mail-flow, credentials-reset or VM power/configuration change occurred. Existing scheduled controller remains the sole production worker; no second worker was started. Email access is still blocked pending a working EX01 administrator credential and subsequent verified repair.

## CA01 DHCP and issuer validation (2026-12-26 15:17 UTC)

CA01 remains isolated. Its only Ethernet interface ens192 matches 00:0c:29:70:71:dc and uses DHCP with DC DNS. All 16 networkd DHCP observations used /24 and gateway 192.168.1.1. One assigned .177 and 15 assigned .176. Neither DC runs DHCP. No ARP owner, internal A record or PTR was observed for .177. Current router allocation is unknown. Both DCs still serve .176 for pki and skygrid-ca01 in ad.skygridlab.com with 600-second TTL.

The configured skygrid-step-ca issuer on 9443 returned HTTPS 200 on /health over loopback for both internal names using its configured root. Recent logs include informational ACME challenge data with error fields. Issuance remains unverified. nginx is active and its configuration test passed.

No production changes. Local evidence is controller-blocked-20261226T1517545775829Z.json.

## Post-RAID drive error check ? 26 December 2026 15:14 UTC

Two live ESXi samples48seconds apart found RAID failed commands stable5?5 and boot SSD2?2, with zero failed reads/writes/blocks on both while normal I/O continued. Samsung SMART reportedOK/24?C/zero reallocated and uncorrectable errors. The retained20,000-line kernel window covers this boot through15:07:59; storage filter matches after boot were confined to startup unsupported diagnostic requests/discovery, with no recurring storage-failure matches later. Individual Intel member counters and controller event/array state are not exposed by current sensors/tools, so the prior affected-SSD incident remains open. No service was enabled and no storage/host configuration changed. [Detailed report](maintenance/2026-12-26-post-raid-drive-health.md).

## Recovery validation follow-up (2026-12-26 15:01 UTC)

- The isolated ens192 matches ESXi MAC 00:0c:29:70:71:dc. The matching netplan stanza uses DHCP with match name e* and DC DNS. No live IPv4 address or default route was available to verify the original DHCP route. No ARP owner or PTR was observed for .177. Both DCs returned .176 for the issuer and PKI A records. The actual skygrid-step-ca service and CRL timer were active, and the issuer and nginx listened on 9443 and 80. Recent issuer logs contained unclassified error or failure messages. Cutover and issuer endpoint validation remain pending.
- EX01 guest access remains unavailable. UTIL01 live SMTP portproxy maps 10.90.0.2:2526 to 192.168.1.152:25. An EX01 move requires authorized guest access and a separate mail-flow decision.
- TWITCH01 netplan specifies 192.168.1.35/24 with gateway .1, but its explicit MAC selector differs from the connected VMware NIC. Networkd reports ens192 unmanaged and down. Both local miner HTTP endpoints returned 200 and both public HTTPS routes returned 302. A netplan selector change requires approval under the current runbook, which authorizes diagnosis.
- UTIL01 local strict-TLS monitoring returned HTTP 200, and Veeam Backup and Broker were running. ChatGPT01 monitoring timed out.
- Both DCs resolved internal CA addresses, reported zero consecutive inbound replication failures for the checked domain partition, and reported recent successful time synchronization.

The V28 pause remains recorded in transfer evidence. WinRM was unavailable. No production configuration changed. Guest upgrades and autostart remain gated on recovery validation. Local evidence: controller-blocked-20261226T1501170820336Z.json.

## Controller validation and recovery blockers ? 26 December 2026 14:54 UTC

ChatGPT01 verified its scheduled launcher, strict ESXi TLS, the RAID5 datastore, all 11 expected VMs and privileged CA01 access. V28CM02's pause is recorded in the transfer receipt. A fresh WinRM query timed out, so its current scheduler state could not be independently reconfirmed.

- CA01 remained isolated. Live netplan uses DHCP, and the restored NIC MAC 00:0c:29:70:71:dc differs from the documented DHCP reservation MAC 00:0c:29:31:fc:7e. The static-address reference procedure does not match the guest. step-ca was inactive and nginx was active. Both DCs still returned .176 for CA01 and pki. No ARP owner or PTR was observed for .177.
- EX01 remains isolated and lacks authorized guest access. UTIL01's live portproxy configuration maps 10.90.0.2:2526 to the original EX01 address 192.168.1.152:25. Preserve mail flow pending separate authorization.
- Both DCs answered internal DNS and showed zero failures in the inbound replication checks and recent successful time synchronization. UTIL01 returned HTTP 200 for its local TLS monitoring check, while the same request from ChatGPT01 timed out. Monitoring tasks and Veeam services were running.
- TWITCH01's virtual NIC was connected. ESXi guest reporting showed only a Docker address, and the expected .35 did not answer ARP from ChatGPT01. Both public routes returned HTTP 302. Guest application health remains unverified.

No production configuration changed. Guest upgrades and autostart remain pending recovery validation. Local evidence is controller-blocked-20261226T1454373550873Z.json. Gitea mirror alignment remains unverified.

## Controller continuation clarified ? 26 December 2026 14:49 UTC

The first two ChatGPT01 scheduled runs completed without production changes. Corrected the launcher lock context and directed the controller to continue independent CA01 work while EX01 access and the possible SMTP bridge dependency are checked. Gitea API read returned HTTP 403. GitHub remains canonical.

## Recovery controller returned to ChatGPT01 ? 26 December 2026 14:44 UTC

- Transferred the runbook, reviewed reference scripts and selected sanitized receipts to ChatGPT01. Verified all 14 transferred files by SHA-256 text hashes.
- A local Codex acceptance run verified strict ESXi TLS, the four-drive RAID5 datastore, 11 expected VMs and privileged CA01 guest access using the original protected vault. No secrets were transferred.
- Paused the V28 continuation schedule locally and changed its controller guard. The supported automation API could not access that schedule, so its local status was changed and verified directly.
- Registered `SkyGrid-Controller-ChatGPT01` for 30-minute interactive-user runs with single-instance protection. Its first run was observed running. The prior ChatGPT01 automation remains paused. The task requires the user to stay logged on.
- Remaining recovery and validation work is recorded in [the full handoff](handoff/controller-handoff-20261226.md). No new backup or import was started.

## UTIL permissions and local Veeam verified ? 26 December 2026 14:10 UTC

- Verified 297/297 UTIL DACLs, including 32 protected inheritance anchors, and removed the temporary share. Retained the encrypted rollback snapshot.
- UTIL local Veeam queries returned one job and two repositories. Local monitoring HTTPS returned 200. The V28 monitoring route timed out and requires follow-up.
- EX01 and CA01 rejected domain guest credentials while isolated. The guarded local-account retry is awaiting credentials. No address changes were applied.
- The owner approved sequential hardware version 18 upgrades for DC02, DC01 and EX01 after recovery checks pass. The current hardware exposes the generic Server 2016-or-later identifier. The host lacks a Server 2025 guest option for UTIL01. No hardware upgrades have occurred.

## Internal address approval recorded ? 26 December 2026 13:31 UTC

The owner approved temporary EX01 and CA01 internal addresses and matching internal DNS updates. The V28CM02 recovery worker is waiting for local domain credential entry. No network changes have occurred yet. Updated the live ETA to reflect the current credential wait. No new backup was started.

## Imports completed and UTIL permissions deferred ? 26 December 2026 06:47 UTC

- Verified 11/11 VM import receipts. GAME01 started and its expected LAN address matched its VM MAC. ChatGPT01 booted isolated, then entered guest standby. TWITCH01's expected LAN address remains unconfirmed.
- UTIL01's selected files passed content verification. The initial DACL attempt stopped after one change. The encrypted rollback snapshot remains available and the temporary share was removed. Prepared a parent-first DACL repair with a new rollback snapshot, waiting for domain credentials.
- EX01 and CA01 remain isolated until the owner approves temporary addresses. Prepared the autostart sequence without applying it. Updated the live ETA to show the pending permission repair.

## RAID5 recovery and interrupted imports ? 26 December 2026 05:23 UTC

- Verified the new DataStore RAID5 identity and nine completed VM import receipts. Retried GAME01 and ChatGPT01 from the preserved encrypted source after the V28 Ethernet link interruption. ESXi later recorded removal of the failed original ChatGPT01 partial; its staged retry is isolated and still in progress.
- Restored DC01/DC02 and verified AD replication. APP01 and SEC01 are connected. TWITCH01 is powered on with LAN reachability still unconfirmed. Returned ROOTCA01 to powered-off and disconnected after an unexpected restart.
- UTIL01 selected-file transfer is in progress; permissions and application checks remain pending. Its temporary restore share is scheduled for removal by the worker after verification.
- Deferred EX01/CA01 temporary address changes at the owner's request. They remain isolated. Autostart is pending verified service readiness. No additional backup was started.

## RAID virtual drive reported optimal ? 2026-12-26 03:31 UTC

The owner supplied a MegaRAID screen showing Virtual Drive 0, RAID 5, 5,363 GB, Optimal, following a successful creation message. ESXi HTTPS was unreachable from V28 at the last check. Member serials and ESXi device identity have not been independently reverified. No VMFS creation or domain restore was performed by the agent. The previously affected SSD remains a monitoring concern. Migration readiness stays false pending restore validation.

## ESXi gracefully shut down ? 2026-12-26 03:08 UTC

All 11 production VMs were off with no running host tasks. ESXI01 entered maintenance mode and the graceful shutdown task succeeded. No force was used. ESXi HTTPS subsequently became unreachable. No cables were moved and no RAID or datastore was initialized.

The four current DATASTORE drives remain the intended targets. Verify that the chassis has no standby power before touching SATA cables. After the cable move, verify the same four serials and controller compatibility. One SSD remains above its recorded error baseline. Preserve the source and plan replacement before RAID creation. The read-only recovery set still accounts for 11 VMs with 10 full native packages. Migration readiness remains false.

## Recovery tool sources archived ? 2026-12-26 03:00 UTC

The current-domain restore tools and guides are archived under `scripts/recovery/20261226-current-domain/`. Each source copy was read back from GitHub and matched the packaged V28 tool. The recovery drive has a SHA-256 tool manifest. No recovery keys, passphrases or protected payloads were committed.

The portable package's owner-entered passphrase readback matched all four protected V28 components. Synthetic portable native reconstruction and helper preflights passed. The source event check found no matching changes across the 11 powered-off production VMs. The current isolated UTIL test is now powered off. An older isolated WSB test remained running with all NICs disabled at the last check.

Current-scope recovery covers 11 of 11 VMs, with 10 full native packages and UTIL's system plus selected current data. Full-domain boot, actual permissions, Veeam import and the physical cutover remain unverified. Keep migrationReady false.

## Portable recovery verified ? 2026-12-26 02:52 UTC

The owner created the portable passphrase-protected recovery package and re-entered the passphrase for an independent disk readback. All four protected components matched their V28 originals. The encrypted package and readback receipt are on F:. Keep the passphrase separately in the owner's approved password manager. A synthetic portable native restore and the portable helper preflights passed. A full domain restore on another machine has not been tested.

The current scope accounts for 11 VMs, with 10 full native packages and UTIL's system disk plus selected current data and configuration. The latest read-only event check found all 11 production VMs off and no matching changes in available cutoff events. The four DATASTORE SSDs remain motherboard-connected, so zero MegaRAID paths is expected. The affected SSD exceeded its recorded error baseline. Physical cutover and actual domain permissions, Veeam import and service validation remain open. Migration readiness stays false.

The owner shut down the current isolated UTIL guest normally. The older WSB test remained running with all eight NICs disabled at the latest check. Preserve its disks. No production power change was made.

## Hardware topology clarification ? 2026-12-26 02:41 UTC

The owner confirmed the four DATASTORE SSDs are cabled to the motherboard. Zero MegaRAID paths is expected before the cable move. Verify the exact four SSD serials and compatible cabling with the host powered down, then verify controller discovery before any virtual-disk initialization. The affected SSD's counters exceed the recorded baseline, so preserve the source and plan replacement. Initialization can destroy the existing datastore.

The recovery certificate on V28 is non-exportable. A portable, passphrase-protected recovery package has been prepared for local setup. Its creation awaits the owner's private passphrase entry. The original V28 recovery set remains unchanged. Do not mark migration ready until the required restore, access and hardware checks pass.

## Current UTIL recovery scope and hardware gate ? 2026-12-26 02:30 UTC

Verified V28CM02 ownership and inspected the powered-off UTIL data disk through bounded strict-TLS read-only ranges. All 171 selected current files matched source size and modification time. The offline inventory classified 928 user entries with no unresolved user records. Previously authenticated content verification covers the selection. Historical chains and staged archives remain preserved and excluded from the requested current-data scope.

Protected the newest Veeam configuration backup and verified its decrypted readback hash against the source. Added current-file, configuration and guarded permission restore helpers and the UTIL restore addendum to F:\\SkyGrid-Recovery-20261224\\Tools. Verified copied tool hashes, both restore preflights, a synthetic tar extraction, a bounded archive-prefix path check and synthetic-SID parsing of 297 descriptors. Actual domain ACLs, Veeam import and full-domain boot remain unverified.

The latest read-only hardware check found all 11 production VMs off, four DATASTORE SSDs on vmhba0 and zero MegaRAID paths. The affected SSD reports 63 failed commands and 29 failed reads against the 22 and 20 baseline. No storage, power or production configuration changes were made. The live V28 ETA and read-only Blue-Boi checkpoint were refreshed. Current scoped recovery sets account for 11 VMs, while full native packages remain 10 of 11. Migration readiness remains false.

## Current-domain restore mapped ? 2026-12-26 02:05 UTC

The owner clarified that V28?s backup drive must restore the entire current domain after the RAID 5 rebuild. Historical Veeam restore points are outside the requested scope. Preserve the existing repository and staged archives until any current-only dependencies are classified.

The live ESXi inventory matched all 11 VMs to native plans. All 45 planned native files have matching completion metadata and encrypted parts present. Ten VMs have full native packages. UTIL01 has a verified system disk plus 171 independently verified selected files, with its 2 TiB D: disk excluded. The selected file restore does not establish complete repository or staged-archive coverage. A read-only Veeam console listed one stopped job with zero objects. Full-domain boot and application validation remain untested.

A current-domain restore helper and runbook were added to F:\\SkyGrid-Recovery-20261224\\Tools. The helper preflight unwrapped the protected recovery identity, checked the tool hash and located all 45 files? encrypted parts. A small DC01 OVF reconstruction passed readback SHA-256. No full VM restoration or production change was made. The read-only ESXi event check found no matching changes in available events since the recorded cutoffs. Event retention limits this evidence.

ESXi reports 3,500 GiB provisioned across 13 virtual disks and about 2,312 GiB used on DATASTORE. Four equal SSDs imply approximately 5,365 GiB theoretical RAID 5 capacity before overhead. The four source SSDs remain on vmhba0 and MegaRAID has zero device paths. Confirm hardware compatibility, exact disk targets and current UTIL dependencies before authorizing destructive cutover. Migration readiness remains false.

Evidence includes `domain-restore-readiness-20261226.json` and the timestamped `domain-recovery-map` and `domain-cutover-readonly` receipts on F:.

## Blue-Boi online inventory verified ? 2026-12-26 01:53 UTC

Refreshed the Blue-Boi ETA mirror from the live V28 display. Read-only inspection confirmed the recorded UTIL archive lengths and the current overlay hash. The historical archive content proofs were retained without repeating large reads. Blue-Boi G: and D: free space measured approximately 262.47 GB and 167.30 GB. Historical chains and staged archive uniqueness remain unverified. No transfer or deletion occurred, and RAID remains on hold.

## UTIL isolated shutdown pending ? 2026-12-26 01:46 UTC

The isolated test remained running after the normal ACPI shutdown request. No force stop was used. Preserve its snapshots and coordinate with the owner before further shutdown action. The Veeam GUI configuration enumeration was observed successfully, with one stopped job and zero objects. Blue-Boi is offline, so current capacity and staged archive comparisons remain unknown. Migration readiness remains false. See `F:\SkyGrid-Recovery-20261224\UTIL01-focused-veeam-shutdown-observation-20261226.json`.

## UTIL01 Veeam console configuration read verified ? 2026-12-26 01:41 UTC

The isolated Veeam console displayed a localhost connection and one stopped job with zero objects. This confirms the console can enumerate configuration. No job was started and PowerShell query execution remains unverified. A normal shutdown was requested for the isolated test. Production and storage were unchanged. RAID migration remains on hold.

## UTIL focused verification in progress ? 2026-12-25 23:53 UTC

Opened a network-isolated UTIL console after preserving an additional snapshot for the requested functional Veeam check. Owner sign-in and the read-only query remain pending. Synthetic protected-DACL rule testing with placeholder domain SIDs matched 171 files and 96 directories, with 30 directory comparisons differing. This does not validate original domain access or ownership. No source files, production settings or RAID layout were changed. Historical and staged data remain unverified.

## RAID start held after live storage check ? 2026-12-25 23:40 UTC

A read-only strict-TLS ESXi check found DATASTORE on four Intel SSDs on vmhba0 and no device paths on MegaRAID vmhba2. All 11 production VMs were powered off. The affected SSD remained at 63 failed commands and 29 failed reads since the prior check. No storage configuration changed. Full native packages remain 10/11 and migration readiness remains false pending protected data scope, functional validation and hardware cutover gates. The timestamped readiness receipt is stored on V28CM02 under `F:\SkyGrid-Recovery-20261224`.

## UTIL01 interactive sign-in verified ? 2026-12-25 23:28 UTC

The owner confirmed sign-in and the isolated Security log recorded a cached interactive sign-in. Normal shutdown did not complete. The authorized isolated-only force stop preserved the encrypted state with matching hashes. A Veeam database-version marker was found in the boot-window service log. No functional Veeam query was verified. No production change or duplicate backup occurred. The ETA readiness note reflects the new evidence. Native coverage remains 10/11 and RAID migration remains on hold.

## UTIL01 isolated boot and service events verified ? 2026-12-25 23:08 UTC

The owner authorized stopping the isolated test. Preserved the encrypted state and protected configuration, then retried with VBoxSVGA. The Windows sign-in screen appeared. System events confirmed startup of PostgreSQL 15 and Veeam Backup, Broker, Guest Catalog and Mount. The inspected application event window had zero Veeam error-level events. Interactive sign-in and a functional Veeam query remain unverified. A proposed WinPE diagnostic helper did not run its probe and the service was confirmed absent. The isolated console was reopened for manual sign-in with all NICs disabled. Production was unchanged, no duplicate backup ran, and native coverage remains 10/11. The ETA readiness note was updated.

## UTIL01 offline configuration verified ? 2026-12-25 22:17 UTC

Inspected the restored encrypted system disk read-only. Windows core files and hives were present. Six configured Veeam and PostgreSQL service binaries had valid PE headers and were hashed. The isolated console remained black after secure-attention input. Live sign-in and service startup remain unverified. No production changes or duplicate exports were made. The read-only ETA notes were updated. Evidence is in the two UTIL01 offline verification receipts on F:. Full native packages remain 10/11 and RAID migration remains on hold.

## UTIL01 selected restore and transfer verified ? 2026-12-25 21:04 UTC

Copied the selected encrypted Blue-Boi primary archive, supplement and protected archive-key envelope to V28 F:. Independent ciphertext hashes matched. Rewrapped the supplement for V28 and verified the unchanged ZIP hash. The temporary listener and scoped firewall rule were removed.

An isolated file restore authenticated all 171 selected current files, materializing and rehashing 169 and stream-verifying two large files. ACL syntax was checked with source-domain aliases normalized; original ACLs were not applied. The current encrypted system disk was reconstructed and every written block read back. The v3 isolated VM reached Windows ?Getting ready? with all NICs disabled; later screens were black. Sign-in and services remain unverified. A normal ACPI shutdown was requested, and the test remained running at the checkpoint. The earlier v2 test lost encryption registration when the medium was closed and failed to boot. Its correction and saved state remain preserved.

The strict-TLS production check at 21:03 UTC found all 11 production VMs off. No production or RAID changes occurred. Full native VM packages remain 10/11; history, staged archive disposition, broader restore checks and hardware gates remain open. MigrationReady=false. See F: `UTIL01-restore-validation-20261225.json`.

## RAID readiness remains closed ? 2026-12-25 17:55 UTC

A strict-TLS read-only ESXi check found all 11 production VMs powered off. DATASTORE still spans four Intel SSDs on vmhba0. The Samsung boot/OSDATA device also remains on vmhba0. The Broadcom MegaRAID controller is detected as vmhba2 with no active device paths. The affected SSD PHYM816201EH1P9DGN reports 63 failed commands, 29 failed reads and 32 failed writes. A second member PHYM816200CQ1P9DGN reports 25, 16 and 7 respectively. These are cumulative counters and do not establish a new failure during this check.

The selected Blue-Boi primary-data plan is verified, including the current overlay. Full VM packages remain 10/11, and an isolated full UTIL restore, broader application validation, older repository history and staged archive disposition remain open. Hardware target layout and destructive cutover require explicit approval. No storage changes occurred. MigrationReady=false. The sanitized live receipt is F: `RAID-readiness-readonly-20261225-1755.json`.

## Blue-Boi selected for UTIL primary recovery ? 2026-12-25 17:42 UTC

The owner selected the verified Blue-Boi primary archive as the UTIL01 recovery base. A small current supplement was re-encrypted to the enrolled Blue-Boi recovery certificate and placed beside the archive. Its ciphertext hash matched after transfer. Blue-Boi decrypted it in memory and verified all eight overlay members against the December 25 source hashes. The current inventory binds 171 files and 126 directories with ACL and timestamp metadata. The authenticated base matched 170 files, with one difference and zero missing. The overlay covers that difference.

The verified plan and readable restore instructions are in Blue-Boi's `UTIL01-Archives/Current-20261225` folder. The original archive remains unchanged. F: holds `current-util-blue-boi-primary-plan-20261225.json` and the original protected delta. Both ETA displays show the selected primary plan. No production restore, source restart, deletion or full-disk copy occurred.

This establishes primary-file recovery scope. An isolated full restore and service validation remain untested. Older repository history and staged archives remain outside this plan. The system-only VM package remains separate, and full VM packages remain 10/11. RAID migration readiness remains false.

## Blue-Boi UTIL archive comparison passed ? 2026-12-25 17:35 UTC

Both existing Blue-Boi UTIL archive ciphertext lengths and SHA-256 hashes matched their recorded receipts. A separate read-only authenticated decryption of the primary archive compared actual member lengths and SHA-256 hashes with the December 25 source inventory. Of 171 current files, 170 matched, one differed and none were missing. The changed 542-byte VeeamCatalog Index/Machines/unpacked_data.txt is included in the independently verified V28 F: current delta. The archive remains a December 19 copy. This comparison does not cover older repository history or all staged archives.

The Blue-Boi ETA window was refreshed to show the comparison result and the primary checkpoint was synced. No production file was changed, transferred or deleted. Preserve original data and restore dependencies. Full VM packages remain 10/11 and RAID migration readiness remains pending.

## Blue-Boi ETA mirror and archive check ? 2026-12-25 17:05 UTC

Desktop Commander verified Blue-Boi online. Its G: had 265.96 GB free and D: had 167.30 GB free. The prior encrypted UTIL system and primary archives remain present. A new read-only SHA-256 check of the system archive matched the recorded length and digest. The primary archive check was still running at the last successful observation. The December 20 content audit covered 20 system and 175 primary files, which does not establish equivalence to the December 25 primary inventory.

A visible read-only ETA display was launched and its window visibility verified on Blue-Boi. The primary V28 heartbeat is configured to refresh sanitized checkpoints through Desktop Commander when reachable. The display marks checkpoints older than 45 minutes stale. Local hash-worker I/O provides an approximate verification-only ETA while the worker is active. No second controller, backup, transfer or deletion was started.

## UTIL occupied-data review ? 2026-12-25 16:40 UTC

The owner clarified that only occupied UTIL data is wanted. No full 2 TiB disk capture is requested. The December 25 bounded inventory recorded 1,875.05 GB of logical files, including approximately 132.32 GB of selected primary data with independent recovery evidence. VeeamBackups accounted for 1,742.73 GB. Its nested Blue-Boi staging accounted for 386.99 GB, including approximately 196.58 GB of UTIL archives and 186.73 GB of UTIL staging. Older repository history was separately estimated at 875.68 GB outside selected chains. These figures overlap and cannot be summed.

The inventory is dated and did not prove unique allocated bytes or complete file-content coverage. UTIL remains off. Blue-Boi SMB was unreachable from V28 during this review, so current destination capacity and copy integrity could not be checked. Staged copies and the aborted archive are candidates for comparison only. Verify hashes, unique content, linked-chain dependencies and retention before any removal. Preserve all originals. No move, deletion, restart or backup was initiated.

The live V28 ETA now displays occupied-data scope review. The local occupied-data review lists the available categories. Full current VM packages remain 10/11 and migration readiness remains false.

## DC01 isolated boot remains unvalidated ? 2026-12-25 16:32 UTC

On V28CM02, reconstructed the already verified DC01 package and imported a separate isolated VirtualBox test with all eight network adapters disabled. No production source reads or production changes occurred. EFI showed the Microsoft and Boot directories. Selecting the fallback loader produced a bootmgfw.efi load in the VirtualBox log, but no Windows sign-in was observed. The test is saved with its own media retained. This does not establish a successful OS or application restore.

Full current VM packages remain 10/11. UTIL01 remains off with its system disk independently verified and its 2 TiB D: excluded. F: has 855.5 GB free, insufficient for the full disk and reserve. Independent storage and authorization for the full-D read are pending. No full-D capture or duplicate backup was started. Preserve the original, partials and rollback dependencies.

The live V28 ETA display was updated and its visible process verified. It shows the remaining storage gate and pending RAID readiness. MigrationReady=false. Hardware and broader restore checks remain open.
 
## Detached Twitch original verified ? 2026-12-25 15:12 UTC

The distinct detached original Twitch extent and its descriptor were encrypted directly from the ESXi datastore and independently decrypted and SHA-256 checked. The 25,769,803,776-byte extent matched the archived descriptor mapping; the source descriptor and extent size remained unchanged, and no VM referenced the original. This is a source-stream hash comparison with independent readback. ESXi supplied no native server checksum. The descriptor restore-helper test passed.

Full current VM sets remain 10/11. UTIL01 has a verified system-only package and selected current primary data, with its 2 TiB D: disk excluded. Approximately 875.7 GB of older repository history exceeds current F: free space of 855.5 GB even before reserve. Additional staged/aborted archives have unresolved overlap and scope. Preserve all source storage and originals. UTIL remains off; a later startup requires a renewed cutoff review and explicit coordination.

The live V28 ETA display tracks the detached copy and reports it verified, with overall RAID readiness pending. Broader OS/application restore checks and hardware/cutover gates remain open. No duplicate backup, destructive storage action, host reboot, firmware flash or cable move occurred. MigrationReady=false. The next decision concerns additional protected capacity and the retained D:/history scope.

## DC01 current capture verified; RAID readiness pending ? 2026-12-25 14:50 UTC

DC01 was gracefully shut down and verified off at 14:37:37 UTC after the other ten production guests were off. The V28 control path uses router DNS and direct strict-TLS ESXi access. Guest shutdown and powered-off events were recorded with no reconfiguration event. DC01's four-file, 13,148,516,143-byte native package passed independent decryption and hashes at 14:48:20 UTC, with source off and configuration unchanged. A descriptor reconstruction passed. No duplicate capture was started.

Full current VM packages now stand at 10/11. UTIL01 remains system-only with its 2 TiB D: disk excluded. Selected current primary data is separately protected, but whole-D coverage and approximately 875.7 GB of older repository history remain unresolved. The detached original Twitch disk, broader isolated OS and application restore checks, and hardware/cutover readiness remain open. The Dec 24 AD replication proof predates DC02 shutdown; no current bidirectional replication claim is made. All eleven production guests were verified off at 14:49 UTC.

The live ETA PowerShell display on V28 was refreshed and verified visible. It shows 10/11 full VM sets, UTIL system-only scope, and remaining RAID readiness blockers. Overall ETA remains pending. SSD failed commands/reads/writes were 63/29/32, unchanged from 13:50 and above the specified 22/20 baseline. Preserve originals and all test dependencies. No host reboot, live VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move was performed. MigrationReady=false.

## ChatGPT01 normal shutdown and current capture ? 2026-12-25 13:52 UTC

V28 remains the accepted primary with one active local heartbeat. ChatGPT01 was gracefully shut down and verified off at 13:48:21 UTC. The coordinator stopped before capture because the ESXi change version changed at shutdown. The event query showed guest shutdown followed by powered-off, with no reconfiguration event in the queried interval. The exact VMX, one 100 GiB disk and absence of snapshots were verified. The shutdown receipt records both versions. DC01 remains on.

A single new ChatGPT01 native encrypted capture is running under PID 6948 on V28, started 13:49:14 UTC. It was transferring at 13:52:09 UTC. No independent completion proof exists yet. The initial launcher failed before shutdown because of Windows PowerShell module loading; the preserved logs distinguish that attempt. Do not start another capture.

The affected SSD PHYM816201EH1P9DGN reported 63 failed commands, 29 failed reads and 32 failed writes at 13:50:55 UTC, exceeding the recorded 22/20 baseline. SMART reported OK, which does not establish healthy storage. The reviewed recent vmkernel and hostd slices showed no matching new storage/transfer errors. The F: protection review records scope and limitations. Keep stopped workloads off, retain DC01 for directory dependency, preserve all originals and plan replacement under the existing gated migration procedure. No physical work or destructive cutover is authorized.

Full verified current coverage remains 8/11. UTIL system-only is partial, and D/history and restore limitations remain open. MigrationReady=false.

## V28 primary accepted; UTIL system-only verified ? 2026-12-25 13:44 UTC

Local execution and Win32_ComputerSystem confirmed V28CM02. Canonical GitHub access and strict-TLS authenticated ESXi access passed. ESXi build 24784741 showed DC01 and ChatGPT01 on, the nine other production guests off. UTIL MoRef 14 remains off with its original 120 GiB and 2 TiB disks attached, unchanged configuration and no snapshots. No active export was observed.

The existing UTIL retry finished and its independent system-only proof covers four files. A descriptor was reconstructed and hash-verified using the updated restore helper, whose previous version is preserved. The D disk is excluded. Full current coverage remains 8/11, with DC01 and ChatGPT01 incomplete. UTIL D/history, detached Twitch data, and broader boot and application checks remain open.

V28 primary acceptance and the single active local continuation heartbeat are recorded on SaveDaWorld in PRIMARY-ACCEPTANCE-V28-20261225.json and controller-transition.json. The heartbeat target and active state were checked locally. The old ChatGPT01 heartbeat was verified paused at 13:33 UTC in the handoff and must remain paused. No duplicate backup or production power change was made. Preserve all originals and test dependencies. MigrationReady remains false. No forced power, host reboot, VMFS repair, firmware flash, datastore deletion, RAID initialization or cable moves are authorized.

## Native UTIL transfer complete; controller handoff corrected ? December25 2026 13:35 UTC

UTIL's reviewed system-only retry completed native transfer and server size/checksum matching at13:28:56: C disk40,085,825,024bytes plus NVRAM270,840bytes. Selected descriptor validation passed, and native lease completed13:28:57 with source off/config unchanged. Descriptor SHA2568e462f98ce9aec19152d3c6bf0fefad15a2df3c7f0fa17ddd508ffcbbbc2c0d2. At13:33:37 actual F: independent decryption was21,899,640,832 of40,086,095,864bytes; final independent hashes/package/source-after-verification remain pending. Do not infer success or restart this sole producer3476/19196/17820. Full current count stays8/11; a successful UTIL system-only package remains partial, with D/history scope open.

The owner confirmed this chat is unavailable on V28 because the computers were never linked. Earlier instructions to resume the same chat there are superseded. Prepared a manual **new-chat handoff** in V28's C:\ProgramData\SkyGrid\Recovery\ControlHandoff-20261225. This transfers operational guidance, not chat history or credentials. No new model/agent was started.

**Paused and independently verified** the old ChatGPT01 heartbeat continue-skygrid-patch-remediation at13:33UTC to prevent concurrent controllers; its task remains retained. Already-running independent V28 backup/readback continues. Current old chat must stay idle after preparing the handoff. The new V28 chat must read START-HERE.md/HANDOFF-1335.md, use LOCAL execution to prove V28CM02, refresh canonical GitHub, verify strict-TLS ESXi access and inspect the existing producer/proofs, then record primary acceptance and configure a single continuation heartbeat locally before any ChatGPT01 shutdown. Do not copy raw scheduler files, authentication stores or machine-bound credentials. An old paused-controller receipt is dated evidence, not live V28 acceptance.

Nine production guests remain intentionally off; DC01 and ChatGPT01 remain on for directory/control dependencies. Current full recovery for UTIL/DC01/ChatGPT01 and outstanding OS/application restore checks remain open. The isolated UTIL force/RAM question is still unanswered; no such action occurred. All originals/partials and scope/capacity limits are preserved. No additional production shutdown, host reboot/repair, firmware flash, datastore deletion, RAID initialization or cable move. MigrationReady=false; no overall ETA or vulnerability-free claim.

## UTIL system-only capture restarted after diagnosis ? December25 2026 12:15 UTC

Read-only authenticated diagnostics at12:06:48 confirmed all11 exact production guests: nine off, DC01/ChatGPT01 on; UTIL MoRef14 remains off with unchanged config2026-12-24T02:40:52.642326Z. Paged supported standalone DiagnosticManager calls to EOF: vmkernel57,136lines/58pages, hostd7,263lines/8pages. Kernel's latest timestamp was10:56:02, so no contemporaneous kernel record establishes storage health at the11:29 timeout. Hostd records a75,190ms write followed by broken pipe, HTTP NFC transfer failure/reset at11:30:34, and export task timeout at11:39:07. This corroborates failed transport termination but does not isolate physical storage versus client/network cause. Existing physical storage faults remain open. Sanitized F: UTIL01-export-paged-diagnostics-20261225-1205.json is preserved; current API behavior was checked against Broadcom's BrowseDiagnosticLog documentation.

V28 read-only checks at12:07:57 confirmed no other capture producer, original reviewed capture/module hashes,74.7GB C /984.6GB F free and direct Wi-Fi192.168.1.203 route to192.168.1.137. Last WLAN association informational events were11:30; those do not prove cause. Rechecked exact SaveDaWorld SanDisk2529K2A007DD, existing normal-off/readiness receipts and all nine-off/two-on dependencies. A fresh authenticated preflight found no active native export and no UTIL power-on event since the10:56:05 cutoff. No route, source power/config/data or service change occurred.

Launched **one reviewed retry**, using the unchanged hash-verified selected capture and standard encryption module, without a retry loop or overwriting anything:
- Coordinator **RDC3476 / child19196**, capture **17820**.
- Wrapper **retry-util-system-only-20261225-1210.ps1**, SHA256 **5334e073e7c82916753b09da01fc63a76e6d941c388ec871c1dd33c603a76f20**.
- Work **UTIL01-System-Retry-20261225-1210**; actual capture **Current-UTIL01-SYSTEM-SystemOnlyRetry1210-Cold-Native**.
- Review passed12:11:01; actual selected C transfer active12:12:20 at **71,920,418bytes**, no new observed error.
- **C plus NVRAM only**,121GiB native cap; both original source disks stay attached,2TiB D explicitly excluded. Original SystemOnlyV1 error,15 encrypted chunks/receipts and partial remain preserved.

Native server checks, lease/selected descriptor completion and actual independent F: decryption/full hashes remain pending. Unexpected behavior stops; no duplicate or automatic retry. Current proof/plan must remain system-only and outside full-role count. Restore helper stays unchanged until actual partial success can be integrated with explicit limitations. Review: F: UTIL01-system-only-retry-review-20261225-1210.json.

**Full independently decrypted/hash-verified coverage remains8/11**: ROOTCA,CA,TWITCH,APP,SEC,DC02,GAME,EX. UTIL/DC01/ChatGPT01 remain incomplete. UTIL's selected current primary171files/132,321,347,485bytes remain independently protected by actual baseline receipts plus the1055 delta/cutoff; this is neither whole-D nor full-VM recovery.875,684,333,213bytes older repository history, staged archive scope/capacity, detached Twitch original and other previously stated limits remain open. Only ROOTCA/CA/TWITCH have current isolated OS boot observations; other boots/authenticated applications remain limited.

Nine production guests remain off intentionally. Live V28 primary control handoff is still pending; owner step was already requested, so do not repeat it unchanged. Verify LOCAL execution host/tools/GitHub/surviving scheduler before stopping ChatGPT01. The separate isolated UTIL force/RAM approval remains unanswered; no force/resize/reset/repeated BMR occurred. All source/F:/legacy/Blue-Boi originals and test/snapshot dependencies remain preserved. No host reboot, VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move. MigrationReady=false; no overall ETA, complete-recoverability or vulnerability-free claim.

## UTIL export timed out; three current recovery sets remain ? December25 2026 11:45 UTC

Current full independently decrypted/hash-verified coverage remains **8/11**: ROOTCA, CA, TWITCH, APP, SEC, DC02, GAME and EX. **UTIL01, DC01 and ChatGPT01 still lack complete current recovery sets.** Only ROOTCA/CA/TWITCH have current isolated OS boot observations; other boots and authenticated application checks remain limited.

The sole UTIL system-only coordinator14808/9748/capture11120 has **finished EXIT1**, not running. Its last progress at11:29:07 was16,980,450,810bytes, followed at11:29:43 by a stream Read timeout at script line95 / native13%. Native lease completion, server manifest, final received disk receipt and independent full-disk readback are absent. All15 completed encrypted chunks/receipts and the partial chunk remain preserved; do not count these as a recoverable system disk or retry blindly. ESXi's export task independently reports vim.fault.Timedout, completed11:39:07.

Read-only authenticated source checks at11:43:09 confirmed exact UTIL MoRef14 still poweredOff with unchanged changeVersion, original120GiB C and2TiB D mappings, and unchanged host boot/build. No production power, source-data, configuration, routing or storage changes occurred. UTIL's verified selected current primary data remains protected by the1055 capsule and actual baseline receipts; this is neither whole-D nor full-VM coverage. Its875,684,333,213bytes of older repository history and other previously stated source-only limits remain open. Both original disks stay attached.

V28's Wi-Fi was up at866.7Mbps at the read-only check; WLAN informational events around11:30 alone do not establish the cause of the earlier timeout. Standalone ESXi diagnostic queries work with the host parameter omitted. The bounded kernel query returned only lines1?1000/boot material, so it does **not** establish contemporaneous kernel/storage health. Existing physical I/O faults remain unresolved. Source diagnostic receipt: UTIL01-export-diagnostics-20261225-1140.json; preserve failure/status evidence under Current-UTIL01-SYSTEM-SystemOnlyV1-Cold-Native.

Nine production guests remain intentionally off; DC01 and ChatGPT01 remain on for directory/control dependencies and still need current captures. Live primary control handoff to V28 is pending, with the owner step already requested; do not repeat unchanged or stop ChatGPT01 before actual local-host/tools/scheduler proof. The separate isolated UTIL force/RAM question remains unanswered. No duplicate producer, source restart, forced operation, datastore deletion, RAID initialization or cable move. MigrationReady remains false; no overall ETA or vulnerability-free claim.

## Current UTIL primary verified; normal shutdown and system-only capture ? December25 2026 11:00 UTC

The fresh read-only primary-data pass **completed10:21:58 UTC / EXIT0**: all171 files / **132,321,347,485bytes** had actual SHA256 reads, no unavailable hashes and matching source file/directory metadata before/after. Independent V28 CMS decryption, inner length/hash and comparison against actual F: payload receipts passed10:38:19: **170files matched; one542-byte catalog file differed**. Blank SHA256 fields in the source supplement plan were correctly excluded from the comparison. No132GB duplicate read was needed. Four additional old primary paths remain preserved in the175-file baseline.

Preserved that changed file with fresh inventory/ACL metadata; actual independent decryption, ZIP/member hash and reconstructed-file hash passed10:44:59. A fresh supported Veeam query then confirmed the known nightly schedule disabled and **zero active backup sessions**, without changing jobs or retention. Open SMB handles had no D: write access. **Normally stopped only VeeamCatalogSvc at10:48:38**, retaining its Auto startup mode; no forced stop or other service change. After quiescence, captured all8catalog files /1,414bytes plus the171-file/126-directory inventory, reusing163 actual content-verified baseline files. Independent decryption/reconstruction/hash checks passed **10:51:27**. Evidence: F: UTIL01-current-primary-content-hashes-20261225-1012.cms, UTIL01-current-primary-content-comparison-20261225-1040.json, and **UTIL01-current-primary-20261225-1055.cms /-verified.json**. The final capsule SHA256 is0733630dd06845042176a12ef6ef9c890e738c589b20f459b42a267f66740a90.

A second fresh job query at10:55:06 again found no active sessions/schedule changes. Source readiness at **10:55:24** checked every protected primary file/directory's size, time and ACL, confirmed Catalog stopped and zero open SMB D: write rights, and bound the result to the independent coordinator's unique preflight nonce. Exact source VM/two attached disks/no snapshots/Tools/previous8off and DC01+ChatGPT01 on guards passed.

**UTIL01 shut down normally and was verified off at10:56:05 UTC**, after the preceding eight guests, without force. F: UTIL01-shutdown-20261224.json binds the final source-readiness proof. Coordinator14808/child9748 launched the sole **system-disk plus NVRAM** native capture, child11120, in Current-UTIL01-SYSTEM-SystemOnlyV1-Cold-Native. Actual selected C: transfer was active at10:57:55, **317,178,872bytes** received without an observed error; native lease completion and independent readback remain pending. The original2TiB D: disk remains attached and is explicitly excluded from this native package, with121GiB selected cap and no full-D fallback. Its runtime selective-transfer path is still being validated.

**This is a partial system recovery stage, not a full UTIL VM backup.** Full current verified count stays **8/11**. Source D:, its older875.68GB repository history and staged/aborted archives remain preserved; full independent D: coverage, historical-capacity/scope decisions and granular restore validation remain open. Final primary metadata was checked just before normal shutdown; no post-off full D: read or whole-D recovery claim is made. The system-only scope review explicitly keeps migrationReady/fullVmRecoveryClaimed false. UTIL's monitoring/SMB endpoints being offline is now expected; do not diagnose that planned shutdown as a VPN failure or automatically restart the source.

Nine production guests are now off; **DC01 and ChatGPT01 remain on** for directory/control dependencies. They still need current captures, and ChatGPT01 cannot stop until an independent authenticated V28 control handoff is tested. ROOTCA/CA/TWITCH have current isolated OS boot observations; authenticated applications and other current boots remain limited as previously reported. The isolated UTIL Windows test's force/RAM approval remains unanswered; no such action occurred. All source/F:/legacy/Blue-Boi originals and own snapshot/media dependencies remain preserved. **No host reboot, forced production power, live VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move.** Physical storage, lifecycle/licensing and remaining security findings stay open; no vulnerability-free or overall-finish claim.

## Exchange verified; current Twitch isolated boot passed ? December25 2026 10:15 UTC

**Eight of11 current recovery sets now pass independent decryption and whole-file hashes.** EX01 completed at **08:11:30 UTC**, coordinator9280 EXIT0: **five files /19,294,770,607bytes**, including both attached disks and NVRAM plus OVF/manifest. ESXi's native size/checksum checks passed and the lease completed07:56:38. Actual subsequent F: decryption/full hashes passed; a renewed independent session confirmed source off, unchanged configuration/no snapshots and no later power-on events. The normal07:11:31 cutoff is retained. No disk was exported again or plaintext EX disk staged. Exchange OS/application/MAPI recovery tests remain pending.

Integrated **current-ex-cold-plan.json** into Restore-SaveDaWorld.ps1, preserving its preceding version; five receipt mappings and parser passed. New helper SHA256 **dedd57041ee712b6df8d6d26f7d11406613cc4d746829a928e1ca23ff8434b28**. The updated helper actually reconstructed the10,321-byte EX descriptor with matching SHA25668780a3fa3ac323bbac0028f9804d3a5380f18e48fd73744dbca42a920944f99. Evidence: EX01-current-cold-verified.json, EX01-restore-helper-integration-20261225.json and EX01-helper-descriptor-reconstruction-20261225.json on F:.

**TWITCH01's current package was actually reconstructed from independent F:** all four files /11,564,831,759bytes passed the recovery helper at07:44:30, worker16932 EXIT0. Native OVF import produced a separate own VDI and isolated VM144a5c3d-e7b0-401f-a509-5397fe0542b8, all8NICs none, BIOS/IntelAHCI/1CPU/2GiB. All four reconstructed originals were hashed again after import and remained unchanged. At10:06 the actual console showed **Ubuntu26.04.1LTS twitch01 tty1/login prompt**. Normal ACPI shutdown was verified at **10:08:21**, worker10752 EXIT0; no force. Screenshot, boot/normal-off receipts and prior package-proof version are preserved on F:. **Authenticated login, miner state/login and filesystem/application write tests are not established.** This tests the current attached recovery disk; the original detached Twitch disk remains separately unprotected. Earlier baseline test and all originals were preserved. The native importer handled the zero-UUID streamOptimized VMDK; a direct media probe's UUID warning did not establish corruption. An initial wrapper mistook native progress stderr for an error before import; the corrected wrapper captured stdout/stderr safely and completed, with earlier evidence retained.

UTIL D: accounting now identifies **32,984,006,656bytes of VSS allocation on D:** in the independently decrypted source-layout metadata, despite only34,652,160bytes actually used by snapshots. This explains most of the earlier33,126,751,305-byte logical-versus-used gap; residual142,744,649bytes spans different observation times and is not independently classified as user data or filesystem overhead. No snapshot deletion, ACL change or cleanup occurred. F: UTIL01-D-space-reconciliation-20261225-0815.json records the exact verified D: mapping. This is accounting evidence, not full D: backup coverage. Staged archives, older875.68GB repository history and final scope/capacity remain open.

A fresh read-only **171-file /132.3GB current UTIL primary content-hash pass** is running on ChatGPT01, with enrolled credentials only in source memory. It preserves per-file evidence and final encrypted metadata, with no source changes. It is not yet a final data cutoff or independent new/delta backup proof; actual comparison must use the F: payload receipts, since the supplement plan lacks primary-file SHA256 values. Do not interpret preliminary comparison counters as changed-content evidence. No source-heavy duplicate scan was started alongside EX's active native capture; this began after EX finished.

Fresh independent production inventory at **10:13:47 UTC** confirmed **eight guests off** and **DC01,UTIL01,ChatGPT01 on** for dependencies. Current independently verified roles: ROOTCA,CA,TWITCH,APP,SEC,DC02,GAME,EX. Current full recovery still needed for DC01,UTIL01,ChatGPT01. Current isolated boot observations now cover ROOTCA,CA,TWITCH; other current OS/application tests remain open. The isolated UTIL Windows test still lacks sign-in validation; its force-restart/RAM approval remains unanswered and no such action occurred. V28 control handoff is still required before stopping ChatGPT01.

All source/F:/legacy/Blue-Boi originals and own test/snapshot dependencies remain preserved. **No additional production shutdown, host reboot, force, VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move.** Migration readiness remains false, and physical storage, lifecycle/licensing/activation and service vulnerabilities remain open. No overall finish time or vulnerability-free claim.

## GAME current recovery verified; Exchange cold capture running ? December 25, 2026, 07:15 UTC

GAME01's retained disk and NVRAM passed actual independent decryption and whole-file hashes at **06:58:34 UTC**; verifier8708 exited0. Finalizer16104 exited0 and published the complete **four-file /180,901,358,976-byte** package at **07:08:53 UTC**, preserving the normal **December24 21:31:05** cutoff. Fresh native checks confirmed the same off source, unchanged configuration, one attached disk, no snapshots and no later power-on events. OVF/manifest were regenerated from native metadata and independently protected; **no disk was exported again**. Original failed-transfer-coordinator evidence remains preserved. F: GAME01-current-cold-verified.json/current-game-cold-plan.json and GAME01-VerificationResume-20261225 hold the proofs. GAME's restored OS/application boot remains pending.

Integrated current-game-cold-plan.json into Restore-SaveDaWorld.ps1, preserving its preceding version. Four receipt mappings and parser passed; the integrated helper actually reconstructed the9,859-byte current GAME descriptor and its SHA256 matched at07:12:31. Helper SHA256 is89aaf23df24e152e98ee3665a1ca35d9ba300f01b21ba7cc65547a0e72086eac. **Seven of11 current recovery sets now pass independent decryption/hash checks**: ROOTCA,CA,TWITCH,APP,SEC,DC02,GAME. Only ROOTCA/CA have current isolated boot observations; authenticated application/certificate tests are not implied.

Launched reviewed EXv3 coordinator **RDC9280 / child12516**, capture child **14372**, after GAME completion/helper validation and exact live preflight. Normal VMware Tools Windows shutdown requested07:10:54 and **EX01 verified off07:11:31**, without forced power. The preceding seven guests were off; DC01,UTIL01,ChatGPT01 stayed online. Both exact EX disks are included. **Sole current producer:** Current-EX01-DeferredV3-Cold-Native /capture-native-encrypted-stream-v3.ps1. Native export was actually transferring at07:12:48,59,338,240bytes on disk0; destination F:~1.021TB free. Source committed60,717,484,792bytes and stream cap61,791,226,616; logical400GiB is not the transfer prediction. Native server checks, descriptor/lease completion and subsequent actual F: decryption/full hashes remain pending. Do not launch a duplicate or count EX as verified. This is a normal shutdown/cold capture, not a new MAPI/mail-delivery health claim.

Read-only bounded UTIL D: file metadata at07:08?07:11 found1,875,047,932,855 logical bytes, versus the earlier1,908,174,684,160 allocated-used figure: **33,126,751,305bytes still unexplained by logical file totals**; System Volume Information was access-denied and no ACL was changed. No file-content/hash pass or allocation/dedup proof was performed. VeeamBackups contains1,742,726,585,241bytes; its nested blue-boi-extra-20261219 contains386,994,970,776bytes, including186,729,025,367 of UTIL staging and **196,582,522,605 in UTIL01-Archives** (age files and an aborted archive are present). Root Installers/Shares total132,321,298,429bytes. IRCache is empty by this enumeration. These additional staged copies/archives help explain the previous365.9GB aggregate discrepancy, but are **not proven disposable or independently covered**. Preserve them. Current primary metadata/ACL delta, Dec19 WSB and encrypted disk/share-layout evidence are retained; current UTIL C/final D cutoff and history/capacity reconciliation remain open. Older875.68GB repository history remains outside selected chains.

Current full captures still outstanding: **EX01(in progress),DC01,UTIL01,ChatGPT01**. Detached original Twitch disk, remaining boot/application tests, explicit history/capacity scope and independent authenticated V28 control handoff remain blockers. The isolated UTIL test force-restart/RAM question is unchanged and unanswered; no force/RAM retry or repeat question occurred. All source/F:/legacy/Blue-Boi originals remain preserved. No host reboot, live VMFS repair, firmware flash, datastore deletion, RAID initialization or cable move. **RAID migration and vulnerability-free claims remain blocked.** Routine patching resumes after recovery/storage prerequisites.

## Finalization stages prepared; isolated-test retry awaits approval ? December25 2026 05:25 UTC

GAME's sole retained-stream verifier8708/17096 continues without error: **57,658,015,744disk bytes read back at05:24:34**, of180,901,340,160. GUI19068 is visible and estimates roughly1h35m for this verification phase only. Current verified VM count remains6/11; no new native export or production power change.

Prepared, parser-reviewed and mirrored C/F three unexecuted stages. **finalize-game-existing-native-20261225.ps1** SHA256 **3b894a2e6cac0c991256e92785225798147976c975410e42082a92b067bfc5f4** requires full actual readback proof, regenerates/protects only OVF+manifest, validates source/off/configuration and power-event history, and publishes current GAME package receipts only after all checks. **capture-native-encrypted-stream-v3.ps1** SHA **2419d94fe668d2ae56d5f0cbafa9b97b1161289f861f3c37327c4806b5a58de4** loads corrected modulev3, persists source identity/descriptor/lease completion before readback, disconnects the API for offline verification and renews it for final guards. **start-ex-current-cold-v3-20261225.ps1** SHA **04bda7beb93653d02f8fd302c8d8277614a86fb931d2445518a48ad0cebc36b2** uses the resumed GAME completion/helper gate, corrected WindowsPS5 arrays and v3. Six existing EX baseline receipts matched. Receipt: prepared-next-stages-20261225-0513.json. These stages have **not executed**; do not run the older EX coordinator or v2 capture.

A read-only native descriptor preflight completed05:18:23 (worker10940 EXIT0), with **zero disk-export requests/source changes**. Same GAME source MoRef10 remained off with configuration version2026-12-24T02:40:52.641507Z; CreateDescriptor accepted the retained native keys and returned exactly one disk/two references with the correct180,901,340,160 and8,684byte sizes. Evidence: GAME01-descriptor-preflight-20261225-0518.json; XML remains in private C: control. This validates metadata regeneration, not completion of the pending full disk hash.

Preserved the stalled **isolated UTIL restore test** with snapshot **1dba6e36-52cb-46bc-9e92-e4a7aca836cd**, completed05:15:45 / worker8776 EXIT0. Its1,676,198,791-byte memory state exists; active target/stage differencing children **98a71854-d20b-482c-8df2-62ddb73d1840 / c2457abe-7366-4bfa-865e-5ea8c3443c21** were verified to retain the original63313213/e16f7868 parents. All eight NICs remain none. **Preserve these new snapshot dependencies during any future workspace cleanup.** Initial medium-query machine-readable syntax was unsupported; supported successful queries corrected the evidence before any power action. Evidence: display-rollback-memory-media-0520.json and display snapshot lists. No force stop or graphics/RAM change occurred.

Requested explicit approval to force-restart **only that isolated test copy** while diagnosing boot, first raising test RAM4?12GiB. AGENTS.md requires explicit authorization before force-power-off. Approval remains pending; GAME work continues independently. The guarded retry script **restart-isolated-util-test-with-more-ram-20261225.ps1** (SHA **dc3096d246556f13d250f0296ebde7333e074b72e39bf1a7d5b0a4f4cc0cc7db**) is prepared/parser-reviewed with one exact scoped power/resize/start path and an authorization switch; **not executed**. V28 measured~21GB free physical memory before this proposed retry. C:112.9GB/F:1.021TB free at05:24. Production, physical disk, RAID and datastore gates are unchanged; UTIL baseline sign-in/current system/data cutoff and remaining VM/history/restore limits stay open.

## GAME transfer complete; corrected verification resumed ? December25 2026 04:46 UTC

GAME01's full native transfer finished at04:29: **180,901,340,160-byte disk plus8,684-byte NVRAM**. ESXi's native size/checksum comparison passed for both. Original coordinator10936/capture18256 then exited1: the offline verifier selected a32-bit Math.Min overload for a180.9GB length before decrypting the disk. **This was a script arithmetic failure; no current VM recovery proof was published.** All source and completed encrypted chunks remain preserved.

Created **Native-EncryptedStream-v3.ps1**, retaining v2, with the single targeted correction making both Min operands Int64. Windows parser and boundary cases1byte/1GiB/2GiB/180,901,340,160bytes passed. C/F module SHA256 **9e7b719e3ffecb5ae9c91c64604327683067c50bf1e9f197e6bbba53b7a77005**. The first resume7504 stopped at a WindowsPowerShell5 JSON-array wrapping guard before creating its work directory; direct assignment confirmed the exact two manifest entries and fixed that guard. This did not indicate damaged data.

**Sole active verifier: RDC8708 / child17096**, verify-game-existing-native-20261225.ps1, **Current-GAME01-VerifyResume20261225-Cold-Native**. It reads the existing F: encrypted streams only; no new export or shutdown. Original pending receipts/part metadata and error are preserved under **F: GAME01-VerificationResume-20261225/OriginalPendingMetadata**. Actual NVRAM decryption/hash passed at04:40:08. At04:45:36 the disk readback had reached **7,094,730,752bytes**, continuing without error past the former overflow; the whole180.9GB hash remains pending. Source disk SHA256 **12d29ba02b39e45273bb3bf75e126af11aba522576e25abff30244c397cf9120**;169disk chunks plus1NVRAM chunk. Do not restart or duplicate this worker.

After readback passes, **finalization still needs fresh exact source/off/configuration checks and regenerated/protected OVF+manifest metadata**, then complete receipts/current-game-cold-plan.json and Restore helper integration. Original v2 held its generated OVF in memory until after readback, so it was not saved before the error. Use the retained native keys/file names and same powered-off source to regenerate metadata via OvfManager.CreateDescriptor; do not repeat disk export. Current verified VM count remains **6/11**. **Do not launch the previously prepared EX coordinator unchanged:** its old GAME-coordinator completion gate can never pass, it still calls v2, and WindowsPS5 array normalization must be applied before use. A future reviewed capture version must load v3 and persist source identity/descriptor/lease completion before readback.

Upgraded only the existing visible read-only ETA app with a normal window close/relaunch; no backup worker or VM was stopped. **New UI PID19068 / Session2**, original6056 retired normally; prior source retained C/F and upgrade receipt saved. It now recognizes verification as a separate phase with its actual180.9GB total, normalizes VM names, labels UTIL's boot unvalidated and replaces the obsolete overall countdown with Pending. Actual GUI04:45 showed~2h15m remaining readback at21.4MB/s; that estimate excludes final package checks and remaining VMs. Owner closing this new window must still be respected.

UTIL's Dec19 native BMR remains successful/exit0, but isolated Windows sign-in is unvalidated and the one03:06 ACPI request had not powered it off at04:35. No repeat force/reset/restore. Remaining DC01, EX01, ChatGPT01 and current UTIL system/final D reconciliation, other current boot tests, detached original Twitch disk and older-history/capacity scope remain open. All destructive RAID/datastore/cable/host gates stay closed.

## Native UTIL recovery completed; isolated boot pending ? December 25, 2026, 02:10 UTC

The existing isolated UTIL01 Windows recovery test completed the native system recovery successfully. At02:05 the console reported both EFI100MB and Windows C: recovered and returned to X:\sources>. The first subsequent guest command was `echo WBADMIN_BMR_EXIT=%ERRORLEVEL%`, which returned **0**. Screenshots **UTIL01-WSB-BMR-native-success.png** and **UTIL01-WSB-BMR-exit.png** and receipt **UTIL01-WSB-BMR-native-complete.json** are retained on SaveDaWorld.

Requested normal WinPE shutdown, verified this exact test VM off with all eight NICs none and the original target/staging UUIDs, ejected only its virtual DVD, selected disk boot and started the same test. Windows boot manager/kernel loaded; the02:09 screen showed the Windows spinner. **A usable Windows sign-in screen and authenticated/application functionality have not yet passed.** Do not rerun sysrecovery or claim full OS recovery. The Dec19 baseline test does not protect production UTIL01's current system or later D: cutoff. Physical F: and both own virtual disks remain intact.

GAME01's sole native encrypted export was still active at02:09, **121,254,277,360bytes** received; no error/final receipt observed. Current independently verified VM count remains **6/11**. Its final export size and independent decryption time remain unknown. The earlier10PM?midnight Eastern readiness window is under reassessment and is not a completion promise; current DC01/EX01/ChatGPT01/UTIL01 captures and remaining restore/history/scope work are still open.

Production shutdown/cutover gates are unchanged. No production restart, host reboot, physical detach, datastore deletion, RAID initialization, firmware flash or cable move. Next: inspect this same isolated first boot, continue the sole GAME producer without duplication, and verify before counting completion.

## UTIL primary refresh preserved ? December 25, 2026, 00:15 UTC

A fresh read-only primary-data inventory at00:08 found the same171files/126directories. Of the170 baseline reuse candidates, file size/time/ACL metadata stayed matched; directory ACLs also matched. The same542-byte Veeam catalog index had a newer modification time (22:06 versus07:06). Captured it again with current inventory/ACL metadata into **UTIL01-current-primary-20261225-0010.cms**, preserving the earlier capsule.

Independent V28 verification passed at**00:13:30 UTC**: encrypted transfer byte hash, actual CMS decryption, ZIP length/hash, exact members, changed-file source/content hash and170 original independent receipts. Evidence: **UTIL01-current-primary-20261225-0010-verified.json**. The170 reused files were not freshly content-hashed, and **this is not a final cutoff or a current UTIL system-disk backup**. Native repository history scope remains separate.

At00:05 GAME's full export had received67,424,394,354bytes and the isolated Windows C: recovery was at59percent; both remained active without a new error. Current verified VM sets remain6/11, with all previous shutdown/dependency/destructive-cutover gates unchanged. The live display was refreshed from these observations.

## Workspace cleared; native Windows restore running ? December 24, 2026, 21:55 UTC

The seven-file temporary cleanup **completed21:46:14 UTC**, worker19368 EXIT0: **54,757,450,243bytes** of own verified SEC/DC02 raw staging, two failed regenerated clones and three generated/decoded selftest files were removed. Fresh hashes matched the independent receipts/generated source; exact path/time/size/exclusive-open and six VM/snapshot reference checks passed. Only the two unused failed clone media were unregistered. C: free110.73?169.35GB also reflects release of the resumed test's saved-state file. **All F:/source/legacy/Blue-Boi originals, compact VDIs, current metadata and populated WSB staging remain intact.** Evidence: workspace-cleanup-2135.json. Rehydrate deleted current raw disks from F: if needed; do not rerun completed copiers/selftests against their old paths.

Resumed the **existing isolated UTIL test**, UUID46dabde7-1218-4e89-badc-860af1c48e32, all eight NICs none,1CPU/4GB/EFI. Source UTIL firmware was independently checked as EFI with a120GiB system disk. The test has only its own128GiB target,64GiB staging disk and official recovery ISO; source optical remains empty. DiskPart showed the own target online/raw/no volumes; wbadmin could not identify that uninitialized disk. Converted **only that empty virtual target** to GPT. Native wbadmin then identified target0 **c1118b46-f936-4051-8f4d-3c499c4873c6**,128GB/0used, and stage1 **17f20b5b-9512-4f89-8c4b-24f97f542a4f**,W:64GB/50.76GBused. Screenshots target-detail-before-bmr-2144 and native-disks-after-target-gpt-2148 preserve this.

Measured C:169,351,012,352free passed the conservative **162,135,015,424-byte** peak requirement (full128GiB target +20GiB existing native-capture metadata/operation reserve +3GiB processing). F: UTIL01-WSB-BMR-resource-preflight.json records the gate.

**Native wbadmin system recovery is now running**, requested inside that existing test at21:49 with exact returned version **12/19/2026-23:21**, backupTarget W:, machine SKYGRID-UTIL01, restoreAllVolumes/recreateDisks, and the staging GUID **explicitly excluded**. Native output accepted the December19 backup and confirmed disks recreated and **EFI100MB recovery successfully completed**. At21:54 it was copying Windows C: at1percent; target writes990,328,320bytes and staging reads876,725,248 confirm ongoing work. Evidence: UTIL01-WSB-BMR-request.json, bmr-progress-2154.png and bmr-stats-2154.txt. **No complete system recovery or restored OS boot has passed yet. Do not type into/restart the busy recovery command.** This tests the December19 baseline; production UTIL's newer system/current-primary cutoff remains open.

The live ETA window now correctly shows **Restore running**; its state was changed only after observed native acceptance. GAME's sole producer is coordinator10936/child13104/capture18256, Current-GAME01-DeferredV2-Cold-Native. At21:54:03 it had received9,169,240,306bytes. It still needs native manifest/descriptor/lease completion and actual subsequent F: decryption/full hashes; do not count a seventh current set. The earlier overall planning window remains provisional because the final export size and later verification are not yet known.

Current independently verified count remains6/11. Production OFF ROOTCA, CA, TWITCH, APP, SEC, DC02, GAME; DC01, UTIL, ChatGPT and EX remain online for dependencies. No host reboot, forced production power, physical datastore deletion, RAID initialization, firmware flash or cable move. Remaining current captures, detached original Twitch data, older-history/capacity scope and restore limits keep the destructive gate closed.

## DC02 verified; GAME final cutoff and full capture ? December 24, 2026, 21:38 UTC

**DC02's current recovery set passed at21:14:27 UTC:** four native files / **13,507,165,507 bytes**, preserving the18:47:11 graceful cutoff. Actual independent F: decryption and whole-file hashes passed; source remained off/configuration unchanged. Worker15472 exited0. Four F: receipts match the current plan; added current-dc02-cold-plan.json to Restore-SaveDaWorld.ps1, preserving its preceding version. Current-set OS boot is still pending. **Six current recovery sets are independently verified** (ROOTCA, CA, TWITCH, APP, SEC, DC02); all eleven older baseline roles remain separately verified.

Both Minecraft servers logged **Saved the game at21:26:19 UTC**, followed by normal stop requests at21:26:54. ATM exited0 at21:26:59.212; BRC exited0 at21:26:54.550, neither OOM-killed nor paused. Normal shutdown/save-world events were observed, not inferred from accepted API requests. Fresh21:27:55 proof is on local/F GAME01-final-world-stop.json. The configured panel HTTPS Wings URL timed out; the existing Wings listener is HTTP on local8080 with TLS disabled. Used the already-authenticated client with a caller-only127.0.0.1 base URL; both GETs200, commands204 and normal stop202. No persistent configuration, DNS, firewall or public-route changes.

**GAME01 gracefully shut down and was verified off at21:31:05 UTC**, after confirming the preceding six guests off and DC01/UTIL/ChatGPT online. F: GAME01-shutdown-20261224.json binds the world-stop proof hash. Coordinator **RDC10936** / start-game-current-cold.ps1 now runs the single version2 native encrypted capture in **Current-GAME01-DeferredV2-Cold-Native**. Preflight source committed203,488,662,941bytes, native cap204,562,404,765, logical200GiB, F:1,202,582,454,272free. At21:36:29 it had received1,876,075,002bytes. Source stays off; there is no plaintext disk staged on C: or F:. Actual native server manifest/descriptor validation, lease completion and subsequent independent F: decryption/full hashes remain pending. **Do not count GAME as a verified current recovery set yet.**

| Role | Current protected state / remaining work |
| --- | --- |
| ROOTCA, CA | Current independent copies plus isolated OS boot passed; production off |
| TWITCH, APP, SEC, DC02 | Current independent decryption/full hashes passed; current OS/application boots pending; production off |
| GAME | Final world saves and clean exits observed; OS off21:31; full current capture in progress |
| DC01, EX01, ChatGPT01 | Current full captures still open; kept online for dependencies; EX last reported APIPA |
| UTIL01 | Older WSB staging/catalog passed; current system/final primary reconciliation and older-history scope open |

Preparing workspace for the existing isolated UTIL restore test. A preflight identified exactly seven own temporary files / **54,757,450,243bytes**: independently protected SEC/DC02 raw staging disks, two failed regenerated DC02 clones and three generated/decoded selftest files. All F: proofs, exact owned paths/sizes/times, exclusive-open and six registered VM/snapshot-reference checks passed. Actual cleanup worker **RDC19368** rechecks hashes before deletion/unregistering only the two unused failed media; **completion has not yet been observed**. Preserve every source/F/legacy/Blue-Boi original, compact DC02/Twitch VDIs, saved tests and populated WSB staging disk. Evidence: workspace-cleanup-2135-plan.json; inspect final/progress/error receipts before further cleanup.

Requested resume of the **existing** isolated WinPE VM (worker14872), after checking its saved identity, all eight NICs none, own target/stage UUIDs, official ISO and source optical empty. No recovery command has been issued. After cleanup completes, require measured C: peak budget (full128GiB target +20GiB metadata/operation reserve +3GiB processing), then re-read native marker/catalog/disks. Explicitly exclude staging GUID17f20b5b-9512-4f89-8c4b-24f97f542a4f and identify/online only the own blank target before system recovery. The current target was last offline. **Actual bare-metal recovery/OS boot remains pending.**

Production OFF now ROOTCA, CA, TWITCH, APP, SEC, DC02 and GAME; DC01, UTIL, ChatGPT and EX remain needed online. Detached original Twitch data, approximately876GB of older repository history/capacity, remaining current cutoffs and stated restore limits still block destructive cutover. No forced power, host reboot, datastore deletion, RAID initialization, firmware flash or cable move. The planning ETA remains an estimate.

## Staged DC02 advancing; deferred readback route prepared ? December 24, 2026, 20:33 UTC

DC02's sole active producer remains **RDC15472 / child18244**, native-dc02-current-staged.ps1, **Current-DC02-Staged2024-Cold-Native**. Preflight20:27:03 required45,818,676,722bytes of C: workspace/reserves with124,255,641,600free; source cap30,819,753,970bytes. At20:30:28 the native disk export had received1,552,343,448bytes. Original graceful cutoff18:47:11 is retained. **No new verified current DC02 set yet**, and both earlier interrupted encrypted attempts remain preserved. No duplicate producer or additional production shutdown.

Prepared a separate candidate **Native-EncryptedStream-v2.ps1 / capture-native-encrypted-stream-v2.ps1** for large disks that cannot fit C: staging. It keeps native HTTPS transfer continuous into standard encrypted chunks, compares native server manifest/size and descriptor/source state, completes the native lease, and then performs actual independent encrypted-payload decryption/chunk/full hashes. Pending payloads are explicitly unverified until that final readback passes. It retains the bounded nondecreasing progress handler and uses a process-only connection allowance16. The earlier inline-readback controller is unchanged and should not be retried again without review.

A focused test on the existing generated1,073,807,361-byte source passed at**20:30:37 UTC**: two standard chunks, pending state before verification, actual later independent decryption and full SHA256 equality. Evidence: **native-stream-deferred-selftest.json**; worker14128 EXIT0, parser checks20240 passed. **No actual native ESXi capture has run through version2, so live API interoperability remains unverified.** This preparation did not touch production VM power or data. Continue the already-running staged DC02 capture; do not switch or duplicate it to test version2.

Local **resume-20261224/game-request-graceful-stop.php** is prepared only, not executed. It validates the two known server identities, requests save-all flush and normal Pelican stops, and suppresses exception details that could contain credentials. A successful request alone must not be treated as confirmed container exit; inspect actual stopped state and preserve final cutoff before graceful GAME OS shutdown. Wait for the preceding independent recovery to pass.

Current independent count remains5/11. Windows actual system recovery/boot, other current VM cutoffs, detached Twitch original and older-history/capacity limits remain open. Keep source/dependent directory and management available. No forced power, host reboot, datastore deletion, RAID initialization, firmware flash or cable move. The planning ETA remains an estimate.

## DC02 timeout; switched to established staging method ? December 24, 2026, 20:26 UTC

The encrypted-stream retry **RDC10844 finished EXIT1 at20:23:28 UTC**. Its progress call at24percent waited five minutes and failed with a request-channel send timeout. A separate authenticated native query at20:23:46 confirmed **VirtualMachine.exportVm = error / vim.fault.Timedout**, with source DC02 still powered off. Management HTTPS responded200 from both ChatGPT and V28 (0.03s/0.24s); those observations do not establish the exact export-channel cause. No new physical-storage failure is established by this timeout.

The retry received7,516,192,768bytes and stopped during an encrypted chunk readback. Its partial set and the first13.5GB attempt remain preserved; neither has completed native package validation. **DC02 is still not a verified current recovery set.** Do not restart either old stream worker or the old coordinator.

Started **one staged DC02 capture, RDC15472**, at20:25 UTC, using **native-dc02-current-staged.ps1** and new work **Current-DC02-Staged2024-Cold-Native**. It uses the same native-to-protected-C staging, followed by established independent F: encryption/decryption/full hashes, that completed the other roles. The measured committed footprint (~29.7GB) fits C: with the existing staging and operating reserves. The script passed parsing, contains no guest shutdown operation, retains the original18:47:11 graceful-off proof, checks prior five guests off and DC01/UTIL/ChatGPT online, and rejects concurrent native export tasks. Process-only HTTP connection allowance is16. Final success remains pending; inspect live state before retrying.

The existing stream adapter's interleaved transfer/readback path is **not yet a dependable live route for large GAME data**. Keep it out of new production captures until its timeout behavior is resolved and actual native interoperability passes. A potential correction is to keep native transfer continuous and do independent encrypted-payload readback after native manifest/descriptor and lease completion; that change has not been implemented. Do not simply repeat the timed-out worker or increase the timeout without investigating.

The verified current count remains5/11. DC02 and the prior five production guests stay off; the remaining five guests remain needed. Actual Windows bare-metal recovery, other current cutoffs, detached original Twitch data and older-history/capacity scope remain open. No forced power, host reboot, deletion, RAID initialization, firmware flash or cable move occurred. Keep the destructive gate closed.

## DC02 export handler corrected; retry running ? December 24, 2026, 19:55 UTC

The first direct encrypted DC02 export stopped at **19:25:02 UTC** with ESXi's `HttpNfcLeaseProgress` fault, **"A specified parameter was not correct: percent"**. Its complete disk input stream was **13,506,884,608 bytes in13chunks**, and actual F: decryption/whole-file hashes passed; however, native server manifest validation and package metadata were not completed. **This attempt is not a verified current DC02 recovery set.** All source data, its encrypted chunks and private receipts are preserved. There is no evidence here of another disk fault.

The handler reset progress to zero at each file boundary. Replaced that behavior with one explicitly typed, bounded, nondecreasing progress function and added private last-request/last-accepted diagnostics. A focused check passed range limits, file-boundary regression prevention and rejection of invalid arithmetic at19:53:52 UTC (native-progress-handler-test.json). The earlier controller was retained. The exact failing call was not logged by the first version, so the file-boundary reset is a suspected cause; **the correction still requires live native completion**.

Started **one retry, RDC10844**, at19:54 UTC using `capture-native-encrypted-stream.ps1 -Role DC02 -PreviousRole SEC01 -AttemptTag Retry1955`. New work is **Current-DC02-Retry1955-Cold-Native**, with unique encrypted payload names; the original failed work/payload is untouched. The retry requires the same recorded graceful-off source identity, SEC's completed proof and baseline integrity, and performs all source/native manifest/decryption/hash guards again. It does not initiate another production shutdown. Do not restart the old coordinator16644 or its failed child7976.

Production DC02 remains off from18:47:11; DC01, UTIL01, ChatGPT01, GAME01 and EX01 remain needed online. The verified current count remains **5/11**. Other current captures, final cutoffs, Windows actual restore, detached original Twitch data and older-history/capacity scope remain open. No forced power, host reboot, datastore deletion, RAID initialization, flash or cable move. The ETA window reflects the active work; the10PM?midnight Eastern overall window is still a planning estimate.

## SEC verified; DC02 recovery started ? December 24, 2026, 18:48 UTC

SEC01's current independent recovery set passed at **18:34:33 UTC**: four native files / **12,860,608,229 bytes**, cutoff **18:09:21 UTC**, actual SaveDaWorld decryption and whole-file hash checks. Source configuration stayed unchanged and production remains off. Current SEC OS/application boot remains pending. Evidence: SEC01-current-cold-verified.json and current-sec-cold-plan.json. Added SEC's plan to Restore-SaveDaWorld.ps1, retaining the preceding helper. Worker RDC13656 exited0; do not restart it.

**Five current sets are independently verified**: ROOTCA, CA, TWITCH, APP and SEC. All eleven older baseline roles remain separately verified. The visible V28 ETA window (PID6056) correctly reports5/11 and passed SEC checks; it remains read-only.

Started **one DC02 coordinator, RDC16644 at18:45 UTC**, private queue-dc02-current-stream.ps1. Its dependency gate passed: SEC recovery complete, baseline DC02 receipts, and fresh18:36 AD inbound replication observations for both DCs (Domain/Configuration/Schema, zero failures/stale rows). It keeps DC01, UTIL01 and ChatGPT01 available, verifies preceding five guests off, and permits only graceful DC02 shutdown before its cold capture. DC02 was gracefully shut down and **verified off at18:47:11 UTC**, without forced power; DC01 stayed online. Its direct encrypted native capture was running at18:48:57 UTC (235,999,420 bytes received); **the current DC02 backup is not yet verified**. Inspect DC02-Stream-Coordinator-20261224 and Current-DC02-Cold-Native before any retry. No duplicate workers.

Prepared a direct encrypted native export route because a large GAME export can exceed C: scratch capacity. The standard one-GiB chunk adapter passed a **1,073,807,361-byte, two-chunk** functional test, actual independent decryption/full hashes, and a full roundtrip through the existing restore helper at18:30. Synthetic native-manifest matching and wrong-checksum rejection passed. Evidence: native-stream-adapter-selftest.json. Its initial inventory timestamp omission was corrected in the finishing test; it was not a production backup failure. **Actual native API interoperability remains pending the DC02 capture.** No complete raw disk is staged by this route. Final success requires native server size/checksum comparison, all attached disks, unchanged/off source, and normal HTTPS validation.

The isolated UTIL image test remains saved: staging/catalog passed, actual bare-metal recovery/OS boot pending. GAME/final worlds, DC01/DC02, EX's two disks, ChatGPT, UTIL's current system/final primary reconciliation, detached original Twitch payload and approximately876GB of older repository history remain open. Preserve source and recovery originals. No host reboot, forced production power, firmware flash, datastore deletion, RAID initialization or cable move occurred. The migration gate remains closed.

## APP verified; SEC capture active; Windows catalog validated ? December 24, 2026, 18:20 UTC

**APP01's current independent copy passed at 16:13:17 UTC:** four native files / **43,428,694,208 bytes**, cutoff 14:46:36 UTC, actual F: decryption and whole-file hashes. Source configuration was unchanged and production remains off. F: APP01-current-cold-verified.json and current-app-cold-plan.json record this. Added the APP plan to Restore-SaveDaWorld.ps1 and retained its preceding version. Current APP OS/application restore has not been tested. Four current recovery sets are now independently verified: ROOTCA, CA, TWITCH and APP; the eleven-role December 19?20 baseline remains separately verified.

**SEC01 gracefully shut down and was verified off at 18:09:21 UTC**, after checking the prior four guests off and APP's copy complete. Active worker **RDC 13656**, native-sec-current-backup.ps1, uses Current-SEC01-Cold-Native. At 18:16:44 UTC it had received 9,409,383,066 bytes. It is not a verified current SEC recovery set yet. Preflight cap 97,419,701,486 bytes (live committed footprint plus 1 GiB), required C: 112,418,624,238 bytes with existing staging/reserves, available C: 144,217,264,128 bytes; F: 1,252,302,782,464 bytes free. Native manifest digests are reused for inventory to avoid a duplicate full staging read; independent encrypted-payload decryption/hash verification remains mandatory. No snapshots or source job/retention changes were introduced.

**UTIL01's twenty-file staging and native catalog checks passed**, with the actual guest marker confirming 54,407,513,518 bytes copied using COPY /V and expected lengths. Native wbadmin lists version **12/19/2026-23:21**, snapshot **2617c0a3-f0d6-475c-85ad-477dfe7a547b**, and capability to recover volumes, files, applications and bare metal. Native display time zone is Pacific; preserve the exact returned version identifier. Staging disk 1 is the own 64 GiB W: disk with GUID **17f20b5b-9512-4f89-8c4b-24f97f542a4f**. The own 128 GiB target disk remains offline. **No system recovery command or restored OS boot has passed.** Evidence: UTIL01-WSB-staging-catalog-test.json, source marker/catalog screenshots and stage-plan.json.

Detached only the test's source optical E: (SATA3 emptydrive verified), leaving the physical F: drive/official D: ISO and populated W: staging disk intact. At 16:20 UTC removed twenty exact regenerated source-image files and the independently protected APP staging VMDK: **97,836,189,102 bytes**. All independent F: receipts, image staging/catalog proofs, exact paths/sizes and disk-registry guards passed. C: free space rose 46.38?144.22 GB. Native APP metadata, all F: files, source VMs/repository and all legacy C:/Blue-Boi data were retained. Evidence: temporary-staging-cleanup-20261224-1620.json. Rehydrate APP payload/WSB source Media from F: if needed; don't reuse empty source mappings.

Saved the existing isolated WinPE test at 18:11:58 UTC to release idle RAM and preserve its session while current recovery copies use workspace. Evidence: UTIL01-WSB-test-saved.json. Its eight NICs remain none, source optical empty, both own VDIs retained. Resume this existing test for a capacity-checked native recovery; use fresh target identification and explicitly exclude the staging GUID. Do not start a full target restore concurrently with a native capture unless their combined peak workspace and reserve fit.

At 18:13 UTC, ROOTCA01, CA01, TWITCH01, APP01 and SEC01 were off. GAME01, ChatGPT01, UTIL01, DC01, DC02 and EX01 remained on with ToolsOK; EX still reported APIPA. The owner's ETA display remains running (UI PID 6056, parent RDC 5812), follows SEC and shows Windows staging complete with actual OS recovery pending. No host reboot, array creation, firmware flash, datastore deletion or cable move has occurred.

Keep the destructive gate closed. Current GAME/final-world cutoff, both DCs, EX's two disks, ChatGPT, UTIL C:/system and final primary reconciliation remain open; SEC is active. The detached original Twitch payload and approximately 876 GB of older repository history still need separate accounting/preservation. GAME's large committed footprint needs a capacity-specific capture route; don't blindly exceed C: staging or duplicate provisioned UTIL D:. Use bounded current-data capture work, not new source-writing backup jobs or repeated passed tests. Keep directory/source management available until dependencies finish, and prepare V28 independent control before shutting ChatGPT down.

## V28 live ETA display ? December 24, 2026, 15:43 UTC

At the owner's request, opened **SkyGrid Recovery - Live ETA** on V28CM02's interactive desktop (session 2, UI PID 6056; RDC session 5812). Desktop shortcut: **SkyGrid Recovery ETA**. The standalone display reads existing progress/verification JSON and isolated VirtualBox I/O counters; it does not start or stop backup jobs. Closing it leaves recovery work running.

Shows the active native VM's current-stage ETA, approximate Windows image readback ETA, and separate countdowns to the **December 24 10 PM?December 25 midnight Eastern planning window**. Unknown export sizes use an explicitly labelled size-cap upper estimate; package/checksum phases show no invented exact ETA. The overall window is an estimate, not a completed-readiness signal. Counts current independently verified recovery sets separately from the already-complete eleven-role baseline. The optional Keep on top checkbox is available.

Verified actual window rendering/visibility and two changing telemetry snapshots. At 15:42 UTC the current APP set was 43.4 GB, with encryption/decryption/hash work still active (5.3 GB processed); it was not yet independently complete. The Windows image readback had reached 40.5 of 54.3 GB; catalog staging and bare-metal recovery remained unverified. No extra production shutdown occurred.

UI source/config/live telemetry: private V28 control Show-SkyGridRecoveryETA.ps1, eta-display-config.json and eta-display-live.json. It refreshes progress every 10 seconds and native read counters every 30 seconds, follows newer Current-*-Cold-Native work folders, and opens no public listener or startup service. Future native catalog/staging/restore outcomes can be reflected via eta-recovery-state.json; only set those fields from observed evidence. The main backup and RAID readiness restrictions remain unchanged.

## Current TWITCH backup verified; APP cold capture started ? December 24, 2026, 14:50 UTC

TWITCH01's current cold native set completed at **14:23:47 UTC**: four files / **11,564,831,759 bytes** passed encryption, actual independent decryption and whole-file hash checks on SaveDaWorld. Source cutoff was its verified graceful power-off at 13:47:00 UTC; production remains off and its configuration was unchanged. Native installation media were omitted. Evidence: TWITCH01-current-cold-verified.json and current-twitch-cold-plan.json. Added that plan to Restore-SaveDaWorld.ps1, preserving the preceding helper. Current-set OS boot remains untested; its older December 20 set has independent full extraction, isolated Ubuntu login and graceful test-off evidence. The original detached Twitch disk payload is still not included.

APP01 was gracefully shut down and **verified off at 14:46:36 UTC**, after confirming the earlier three guests off and TWITCH's current copy complete. Worker **RDC 15828**, native-app-current-backup.ps1, is exporting its single attached disk to protected V28 staging; received 1,287,461,146 bytes at 14:47:27 UTC. Work: Current-APP01-Cold-Native, including preflight.json/shutdown.json/status.json/error.json/complete.json. This is not a completed independent APP backup. Its byte cap is 69,764,167,991, derived from the live committed footprint plus 1 GiB; the disk's logical capacity is 200 GiB. Preflight reserved remaining existing Windows staging, 3 GiB processing margin, 10 GiB C: reserve and additional F: space. A cap, reserve or transport failure aborts only the read-only export and preserves source/partial data. No live snapshots or Veeam job changes were introduced.

Freed **57,945,893,664 bytes** of exact own regenerated/cancelled test material at 14:41 UTC: five already-reconstructable DC02 chain files, the new TWITCH test's extracted flat file, and cancelled export payloads. Independent F: receipts, retained compact VDIs/saved VM/boot evidence, exact paths/sizes, media registry and inactive-process guards passed. Retained all production originals, legacy C: recovery material, source repository, F: payloads and Blue-Boi sets. Evidence: temporary-staging-cleanup-20261224-1442.json. C: free space rose from 32.0 GB to 89.95 GB before APP capture; F: had 1.296 TB free.

The existing isolated UTIL01 COPY /V batch is still working on the main system-image member. Native virtual-disk counters at 14:45?14:47 show staging-disk rereads increasing from 13.15 to 13.90 GB and optical reads increasing correspondingly; the already-written 54.42 GB is being reread. Do not infer a stall from unchanged open-file size, a still main-member console line or lack of new writes. Do not restart/reformat the batch or type into its console. The twenty-file staging marker, readable catalog and actual bare-metal restore are **not yet passed**. No system recovery command has been issued.

| VM | Newest protected recovery data on SaveDaWorld | Verification / current work |
| --- | --- | --- |
| ROOTCA01 | Current cold VM | Independent roundtrip, isolated OS boot and graceful test-off passed; production off |
| CA01 | Current cold VM, 13:11 UTC cutoff | Independent roundtrip, isolated Ubuntu login and graceful test-off passed; production off |
| TWITCH01 | Current cold VM, 13:47 UTC cutoff | Independent decryption/hashes passed; current-set OS boot pending; production off |
| APP01 | December 20 baseline | Current 14:46 UTC cold export in progress; production off |
| GAME01 | December 20 VM plus 04:03 ATM, 04:22 BRC and panel/config archives | Current application archives verified; final cutoff/full current OS still open |
| UTIL01 | December 19 system image/primary baseline plus current primary delta/ACLs | Twenty image files reconstructed/hash-verified; isolated staging in progress; current C:/system still open |
| DC02 | December 20 baseline | Full native extraction and compact disk passed; Windows sign-in and current capture remain open |
| DC01 | December 20 baseline | Independent baseline integrity passed; current capture still open |
| EX01 | December 20 baseline | Independent baseline integrity passed; current capture still open; source reports APIPA |
| SEC01 | December 20 baseline | Independent baseline integrity passed; current capture still open |
| ChatGPT01 | December 20 baseline | Independent baseline integrity passed; current capture and independent control handoff still open |

All 246 baseline files / 670,294,958,602 bytes remain verified. At 14:47 UTC CA01, ROOTCA01, TWITCH01 and APP01 were off; the other seven production guests remained on. APP's applications/public transit are unavailable while it is off. Keep UTIL01, directory services and the current Codex workstation available until their dependent work finishes.

**The datastore is not ready for deletion, RAID initialization or cable movement.** Remaining work includes the captures above, final GAME/primary-file cutoffs, detached original Twitch payload, approximately 876 GB of older repository history/capacity scope and stated restore limits. Preserve every source/original while completing this work. No host reboot, firmware flash, array creation or datastore deletion occurred.

## Sequential shutdown and current TWITCH capture ? December 24, 2026, 14:02 UTC

All 246 baseline files / 670,294,958,602 bytes remain independently verified on SaveDaWorld at their December 19?20 recovery points. Current CA01 passed isolated Ubuntu boot and verified ACPI test power-off at 13:36:22 UTC. Removed only its four regenerated test-Media files / 2,797,219,934 bytes after exact path, current hashes, retained independent receipts and test-off/detached checks. The original private native export, imported test VM and all encrypted F: payloads remain. Evidence: CA01-current-temporary-media-cleanup.json.

TWITCH01 was gracefully shut down and verified off at 13:47:00 UTC. Its first PowerCLI export showed no observable progress at the installation ISO, so only that read-only export was cancelled through its specific cancelable API task. Worker 16284 exited, originals and partial metadata remain. A later native transfer showed that an open destination file can report zero length despite active writes; the earlier observation therefore did not establish a stall or a new disk failure. The retry uses explicit received-byte counters and omits the unused installer ISO. A native retry initially stopped at its capacity guard before creating a lease; worker 9840 exited and its error-only folder was archived. Do not restart either worker.

After freeing the own regenerated CA media, native worker RDC 15772 is copying only TWITCH01's attached replacement disk over strictly validated HTTPS. At 14:00:49 UTC it had received 826,805,674 bytes. Private work is Current-TWITCH01-Cold-Native, with status.json/error.json/complete.json. It uses the native ExportVm lease and a descriptor with includeImageFiles=false, keeping the source configuration unchanged. It holds the exclusive production-shutdown lock and has static/dynamic space checks including the remaining Windows staging allocation. It will encrypt, actually decrypt and hash-check the native files on F: using the established recovery helper. **Current TWITCH recovery is not yet verified complete; do not duplicate this worker.** The original detached Twitch disk remains outside this attached-disk export.

CA01, ROOTCA01 and TWITCH01 are off; the other eight production guests remained on with ToolsOK at 14:00 UTC. Exchange still reports APIPA. No additional production shutdown, datastore deletion, RAID initialization, host reboot, firmware flash or cable move occurred.

The existing isolated UTIL01 recovery staging batch is still copying the verified 54.4 GB image set; its staging VDI had grown to 34.5 GB by 14:01 UTC. Do not restart, reformat or type into its console during the copy. C: had 61.9 GB free and F: 1.307 TB free. No bare-metal system recovery has started or passed.

The bounded current-data plan is on F: as CURRENT-DATA-CAPTURE-PLAN-20261224.md and in this runbook. Keep the remaining production services/control available while needed. Current AD, Exchange, APP, SEC, ChatGPT and UTIL C:/system captures, GAME's final cutoff, the detached original Twitch payload, final primary-file reconciliation and approximately 876 GB of older repository history remain open. Keep the destructive gate closed and present any remaining capacity/recovery choice together before cutover. The source Veeam job stays idle/schedule-off; no job settings or source-heavy live snapshots were introduced.

## Baseline complete; current CA recovery boot passed ? December 24, 2026, 13:36 UTC

**The datastore is not ready for deletion or RAID initialization.** The 246-file baseline finished at 12:05:45 UTC: all 670,294,958,602 bytes have complete independent decryption/hash receipts on SaveDaWorld. This represents all eleven roles at their recorded December 19?20 points. Evidence: final coverage.json and queue.json on V28. It does not preserve all later changes.

Production CA01 was gracefully shut down and verified off at 13:11:46 UTC, without forced power. Its current native cold OVF export contains four files / 2,797,219,934 bytes and passed F: encryption, actual decryption and whole-file hashes. The final summary was corrected after an output-property error; no export or encryption was repeated. Evidence: CA01-shutdown-20261224.json, current-ca-cold-plan.json and CA01-current-cold-verified.json. Reconstructed those four files from F:, verified their hashes, imported the native package and booted the isolated clone to Ubuntu 24.04.5 login with all eight NICs disabled. CA01-current-isolated-boot-test.json and its serial log record this result. Authenticated login and certificate issuance were not tested. ACPI shutdown of the disposable clone was requested; verify its final power state.

At 13:35 UTC, production CA01 and the already-off ROOTCA01 were off; the other nine production guests were on with ToolsOK. Exchange still reported APIPA. No other production shutdown, datastore deletion, array creation, host reboot or firmware flash has occurred.

Preserved the existing, approved Veeam configuration-backup password from UTIL01's machine-protected record by rewrapping it to V28's recovery certificate. F: Veeam-recovery-secret-20261224.cms was actually decrypted on V28, and that enrolled password successfully opened the independent encrypted CA backup's December 19 native catalog through a private console. No password was placed in command arguments, logs or Git. The legacy full-extraction attempt did not finish because of console-input handling; it is not a passed full restore and does not establish corruption. The current CA cold point above is the tested current recovery set.

UTIL01's twenty December 19 image files / 54,407,513,518 bytes completed reconstruction from F: and source-hash verification at 10:16 UTC; both VHDX headers passed. Evidence: UTIL01-WSB-reconstruction-test.json. The isolated Server 2025 recovery environment now boots, has wbadmin available and sees the full 54,309,945,344-byte image through read-only optical media. Its two disks are task-created blank 128 GiB system and 64 GiB staging VDIs; all NICs are disabled. The existing staging batch is copying the twenty files into the NTFS staging disk with COPY /V and expected-length checks. **No bare-metal system recovery has started or passed.** Keep the test source files and F: drive attached while that copy runs; monitor C: free space. Console screenshots and stage-plan.json are under UTIL01-WSB-Test. The initial two-CPU EFI fault was a disposable-test configuration issue; the test now uses one CPU. COM1 is unavailable inside this WinPE, so inspect the console rather than treating the older EFI serial text as current Windows output.

The source Veeam job remains idle with its schedule paused. Additional inspection confirmed single-object job support and the current retention/synthetic settings. **No retention changes, new Veeam backup job or source-heavy live snapshot job were performed.** Do not add new backup infrastructure or source writes merely to increase testing coverage.

### Remaining recovery limits before destructive cutover

- Preserve a current cutoff for AD/DC01/DC02, Exchange, APP01, SEC01, TWITCH01, ChatGPT01 and UTIL01 C:/system state. GAME01's verified application points still need a final cutoff/current-state decision. Keep source guests running until their documented capture/shutdown turn; the owner has already authorized sequential graceful shutdown.
- The original detached Twitch disk's descriptor is protected, but its contents still need a separate recovery copy. A live-VM export includes only its attached replacement disk.
- About 876 GB of older native repository history remains outside the selected chains. Account for it and destination capacity explicitly; do not silently discard it or call the whole D: volume protected. Current UTIL primary differences/ACLs are protected, while the 170 reused files still need their stated baseline/final-cutoff reconciliation.
- TWITCH01 baseline, current ROOTCA01 and current CA01 have isolated OS boot evidence. DC02 has a full native extraction and converted disk but no verified Windows sign-in. UTIL bare-metal recovery and broader application/VM restore coverage remain unverified.

Finish the existing isolated checks and document a bounded, capacity-checked current-data capture plan before further production changes. Present these remaining limits together before any destructive cutover decision. Do not move SATA cables or initialize the array yet.

## Current VM configuration capture and system-image testing ? December 24, 2026, 09:57 UTC

Preserved the current native configuration of all eleven VMs at 09:51 UTC: 56 native VMX/NVRAM/VMXF/VMSD files where present and attached disk descriptors, plus API hardware/configuration records. The detached original Twitch disk descriptor was included. SaveDaWorld's VM-current-configs-20261224.cms passed actual CMS decryption, ZIP checksum verification and all native-member hashes at 09:54 UTC. Evidence: VM-current-configs-20261224-verified.json. This contains configuration and descriptors, **not virtual disk data**, and is not a final write cutoff. The detached original Twitch disk's contents still need a separate recovery copy.

All twenty December 19 UTIL01 Windows system-image files / 54,407,513,518 bytes now have matching independent-copy receipts. Evidence: UTIL01-WSB-20-coverage.json. Reconstructing that complete set from F: into private V28 C: for a real isolated recovery test; this second read is still running, not a passed bare-metal recovery. Worker RDC 4680 owns UTIL01-WSB-Test/reconstruct.lock. A separate setup worker, RDC 14408, waits for that reconstruction's complete proof before creating a disconnected WinPE test with two own blank disks and read-only source media. The prepared VISO uses short source names and a mapping because Windows backup metadata includes long filenames. Large-file visibility and wbadmin availability remain unverified; no guest restore has started.

Supplement copier PID 14216 and supervisor 14228 remain active. At 09:53 UTC, 29 supplemental files / 58.09 GB had verified receipts, with a 15.84 GB primary file copying. The 246-file baseline is incomplete. All 48 selected core-chain files remain verified. No production VM shutdown has started; all ten online guests reported ToolsOK at 09:41 UTC and ROOTCA remained intentionally off. Exchange still reported APIPA.

DC02's disposable test remains saved and has not passed Windows sign-in. The second non-progressing stream-clone process was cancelled by exact command identity. Removed only its regenerable native-extraction flat file, after verifying the exact private RestoreTests path, size, retained compact VDI/saved test and independent F: chain receipts. Original backups and production disks were preserved; F: DC02-temporary-raw-cleanup.json records the action. C: recovered about 49 GB of allocated space from that 120 GiB logical sparse file. Do not repeat the blocked stream clone.

Started CA01's independent December 19 baseline reconstruction/native full-extraction/isolated boot workflow, RDC 13156, under RestoreTests/CA01-20261224. Check its logs and evidence before retrying. The current 09:22 PKI-data archive remains separately verified; this baseline test has not overlaid that newer data.

Read-only Veeam inspection confirmed the existing eight-VM job is idle and its schedule disabled. Retention is 14 cycles with a Saturday synthetic-full setting; UTIL01 D: has about 290.8 GB free. No job settings changed and no backup job started. A new run must not rotate unprotected historical parents. Read-only cold exports remain a candidate for current VM state; UTIL01's repository-heavy D: needs separate scope/capacity accounting.

The migration gate remains closed. Continue newer domain/system data preservation, remaining baseline copies and restore tests, the original detached Twitch payload, history/capacity accounting and a final cutoff before deletion or cable movement.

## Core chains verified and current issuing-CA data protected ? December 24, 2026, 09:26 UTC

All 48 selected core Veeam files / 479,882,515,911 bytes now have matching complete receipts on SaveDaWorld. The aggregate check compared every receipt's name, size and source/gold hash; each receipt records the copier's completed decryption/hash verification. This aggregate check was not another full content reread. Evidence: core-48-coverage-20261224.json. This covers eight native VM chains through December 20, not all 246 baseline files or current domain state.

Supplement copying is active under child PID 14216 and supervisor 14228. At 09:25 UTC, 32,212,254,720 of 54,309,945,344 bytes of UTIL01's main system-image VHDX had transferred with verified encrypted chunks; four preceding supplement files were complete. Original core PID 11428 has finished. Preserve the worker lock and do not restart obsolete workers. The remaining supplemental primary data and system-image metadata are still pending.

Issuing CA01 now has a current consistent PKI-data archive from 09:22 UTC. Gracefully stopped only skygrid-step-ca while archiving the complete /etc/skygrid-pki tree, including BadgerDB and keys, plus nginx and its service unit; restarted the service in a finally block. The first immediate health probe raced listener startup; follow-up health passed with hostname and CA validation. At 09:24 UTC, SaveDaWorld's encrypted CMS payload was actually decrypted, matched the source SHA-256 and size (1,358,852 bytes), and passed a 43-member archive listing. Evidence: CA01-current-pki-verified.json and CA01-current-pki-source.json. This protects current PKI data, not a complete current CA guest OS or a final issuance cutoff. No private material was added to Git.

CA's configured FQDN currently resolves to 192.168.1.176, while the VM reports 192.168.1.177; the FQDN route refused connections. Local health was verified with a per-process curl hostname-to-loopback override and strict certificate checks. No DNS or certificate configuration was changed. Diagnose the address discrepancy before declaring the public CA route healthy.

DC02's isolated Windows test remained at the boot spinner with a detectable WinNT kernel; it has not reached sign-in. ACPI did not finish its shutdown. Saved the disposable, network-disconnected test successfully, retaining its disk/snapshot. This is not a production shutdown or proof that the backup is corrupt. A blocked stream-clone process was cancelled by exact command identity; a fresh clone of the saved test's immutable parent is being prepared for additional recovery work. Do not repeat conversion or delete the native archives.

Migration remains blocked on the remaining baseline copies/tests, newer system/domain state, detached original Twitch disk, repository-history scope and final write cutoff. Production VM shutdown has not started. Do not move cables, delete the datastore or initialize an array yet.

## Minecraft archive tests passed; domain recovery remains in progress ? December 24, 2026

The current ATM10 and BRC archives passed full archive reads and primary world metadata checks at 08:37 UTC. The configuration archive passed its SQLite header check and matches the source database that passed integrity_check. All three files match the independently decrypted SaveDaWorld payloads. This is not a Minecraft server boot test or final data cutoff.

The current ROOTCA01 cold export also completed reconstruction, native import, isolated OS boot and verified graceful test power-off. DC02's full native extraction passed; its isolated Windows boot remains under observation after correcting the test platform's EFI/display settings. All production guests remain in their prior power states: ten on, ROOTCA01 intentionally off. Current Exchange still reports its APIPA address.

At 08:50 UTC, 46 of 48 core-chain files / 451.89 GB had verified receipts; supplemental recovery is still pending. The migration gate remains closed while copying, remaining recovery tests and newer domain/system state preservation continue. Do not move cables or initialize drives yet. [Recovery details](maintenance/2026-12-24-raid5-migration.md)

## SaveDaWorld copies resumed; newer world data protected ? December 24, 2026

The original transfer recovered from an unexpected UTIL01 crash. At 08:25 UTC, at least 48 original files / 446.49 GB had complete verified receipts; the 246-file / 670.3 GB baseline is still incomplete. All 198 supplemental source files now pass read-access preflight. Do not restart obsolete copy workers or treat the old 04:05 incomplete marker as current failure.

Both Minecraft application archives and a consistent Panel/configuration archive are independently encrypted, decrypted and hash-verified on SaveDaWorld. Current UTIL01 primary-file differences and ACL metadata are also encrypted and verified, with the unchanged-file reuse limitation recorded. Current ROOTCA01 cold export passed reconstruction/import and isolated OS boot. TWITCH01 passed a fresh full extraction, isolated console boot and graceful test shutdown; DC02 full extraction passed and its boot test is being prepared. These results do not establish complete current domain recovery.

**Do not delete or initialize the datastore.** Current AD/Exchange/other VM system state, final data cutoff, broader restore tests and UTIL01 bare-metal recovery remain open. Older repository history beyond the selected chains is not yet copied. Exchange has a confirmed address conflict; the original storage I/O faults remain unresolved. Production VM shutdown has not started. Native Veeam scheduling remains paused during this work. See [the current migration checkpoint](maintenance/2026-12-24-raid5-migration.md) for exact processes, evidence, scope and remaining work.

## SaveDaWorld recovery and RAID 5 preparation ? December 24, 2026

The owner supplied V28CM02's SaveDaWorld F: drive and authorized backup validation followed by sequential graceful shutdown of every VM for migration to the installed MegaRAID 9341-8i. The owner explicitly requires preservation of changes after December 20 before datastore deletion. The existing recovery points are December 19?20 and are copying independently; they do not satisfy the current-data requirement by themselves.

The copy plan covers all 11 VM roles in 246 files / 670.3 GB, with chunk decryption and integrity checks. At 03:53 UTC, 18 files / 66.6 GB had passed; the transfer remains in progress. Today's ESXi configuration export and independent V28 management login passed actual verification. TWITCH01's reconstructed chain matched its source hashes and enumerated correctly; full extraction and broader restore tests remain pending. The nightly Veeam schedule was paused while idle to prevent overlap. Re-enable after recovery and repository validation.

ESXi booted independently at 02:39:41 UTC. Current kernel storage timeouts and faults on two original datastore paths remain unresolved. The hardware RAID controller is recognized by lsi_mr3 but currently has no drives attached. No VM was shut down by this work, no datastore was deleted and no array initialized. Preserve the Samsung boot SSD, both TWITCH01 disks and all Blue-Boi recovery material. Read [the current recovery and migration runbook](maintenance/2026-12-24-raid5-migration.md) before acting; it supersedes earlier RAID 10/onboard-trial assumptions for the owner's selected RAID 5 migration.

## TWITCH01 restore completed in isolation, production blocked by VMFS I/O ? December 20, 2026, 23:30 UTC

- Restored the December 20 point to the existing ESXi datastore on a separate thin disk. The isolated guest passed a persisted root write test and both local miner checks.
- Gracefully shut down the original guest, preserved its original disk, and attached the restored disk to the original VM. Production did not pass validation. A second SSD showed failed writes and the datastore logged repeated sync timeouts. Further work on this storage is on hold. [Full evidence and rollback](maintenance/2026-11-22-comprehensive-patching.md)

## TWITCH01 recovery copy verified writable ? December 20, 2026, 23:03 UTC

- Checked a separate copy of the December 20 TWITCH01 disk on healthy Blue-Boi storage. Both EXT4 partitions passed, the root passed a write and readback test, and both miner data directories matched the live guest.
- Confirmed the live root remains in emergency read-only and that ESXi has only the affected VM datastore. The owner chose to keep the VM on ESXi until healthy storage becomes available. [Recovery details](maintenance/2026-11-22-comprehensive-patching.md)

## Domain sweep and service repairs ? December 20, 2026, 22:26 UTC

- Added the active issuing CA to ESXi?s startup sequence and verified the existing entries, startup defaults and CA health.
- Added a read-only-root check to SEC01?s scheduled Linux playbook. Verified that the writable APP01 passes and TWITCH01 is deferred without failing other guests. See [the patch report](maintenance/2026-11-22-comprehensive-patching.md) for the rollback file and verification.
- Verified domain replication and recovered Group Policy, Exchange mailbox access, the Minecraft endpoints, the latest Veeam job, and the running Veeam binaries. Recorded the still-open SSD, TWITCH01, backup capacity, patch and Starlink issues in the patch report.

## ESXi post-reboot service verification ? December 20, 2026, 22:10 UTC

ESXI01 booted at 21:39:45 UTC and is connected on 7.0.3 build 24784741. The onboard controller is now enumerated as Wellsburg RAID Controller with the `vmw_ahci` driver. ESXi still mounts the same four Intel SSDs as separate VMFS extents. There is no evidence that an Intel RAID virtual disk replaced the production datastore. This check made no BIOS or storage configuration changes. The affected SSD was at 4 failed commands, 2 failed reads and 0 failed writes in the new boot epoch. The earlier 41/29/10 counts belong to the preceding boot and the storage incident remains open.

TWITCH01 started at 21:46 UTC. Docker and both miner containers are running. Both backend status requests returned HTTP 200 with `Login required` and `Initializing...`. The app is reachable and mining activity is unverified. The guest still recorded EXT4 inode I/O, journal-abort and read-only remount errors in the new boot, and its Wazuh agent remains failed. Hold changes that write to the affected filesystem. The independent TWITCH01 console restore remains available.

CA01 was powered off following the host reboot and has no ESXi autostart entry. With host preflight clear, started only the issuing CA at 22:09:19 UTC and verified Step CA HTTPS health and active Step CA/nginx units. The next EDGE snapshot dropped the CA01 outage alert. ROOTCA01 remains intentionally powered off. Both DCs reported DNS and AD running, with zero replication failures. Exchange's database was mounted, MAPI passed, and its transport queue was empty. Both Minecraft routes returned status.

The native Veeam job is idle and scheduled for December 21 at 07:00 UTC. UTIL01 D: remains at about 13.2% free. The temporary Blue-Boi recovery account reached its configured expiry at 22:09:53 UTC with no active sessions. No extension was made. The RAID trial still requires physical confirmation of blank test disks and boot media, and the verified production VMFS extents and Samsung boot disk remain the rollback path.

## TWITCH01 miner outage verified ? December 20, 2026, 17:38 UTC

The live TWITCH01 VM is powered on. The guest's current boot started around 16:00 UTC. The guest recorded EXT4 directory checksum and buffer I/O errors, an aborted journal, and a read-only remount around 16:00:37 UTC. Docker and its socket are failed. Docker's startup log reports that the daemon could not change permissions on its data directory because the filesystem is read-only. Containerd is retrying and Wazuh Agent is failed. Direct connections to both miner backend ports failed. This is an actual miner outage. Earlier reports that both miners were healthy no longer describe the live guest.

ESXI01's affected SATA SSD still reported 41 failed commands, 29 failed reads and 10 failed writes, with the last matching host entry at 16:01:25 UTC. Ten production VMs are powered on. Keep storage-destructive repair, guest filesystem remounts or repair on the active disk, and RAID initialization on hold. The independent TWITCH01 copy from December 20 has already passed an isolated console boot test on Blue-Boi. The DC02 test, verified ESXi configuration bundle and UTIL01 archive validation remain available. A test restore stays isolated from the production network.

UTIL01 D: has 290,841,559,040 bytes free (13.2%). Read-only inventory confirmed that the already packaged temporary primary-data staging folder contains 175 files and 132,321,506,369 bytes. Its corresponding encrypted archive on Blue-Boi passed full decryption and member-hash validation. If cleanup is authorized after checking the final independent record and path, removing only that temporary source staging copy could bring free space to approximately 19.2%. The live primary directories and the native Veeam chains are separate. No files were removed or altered.

The proposed onboard RAID trial is pending spare drives and boot media. Preserve the Samsung boot SSD and all four original VMFS extents for a reversible trial. No BIOS, production power, service, or network settings were changed during this check.

## T5820 hardware RAID cutover preparation ? December 20, 2026

**Proposed datastore configuration.** Keep the Precision 5820 SATA controller in AHCI for the Samsung ESXi boot SSD. The board's BIOS RAID for its onboard SATA ports is Intel RSTe. Intel excludes RSTe volumes as ESXi boot devices and datastores. The supported approach is four healthy SATA SSDs in hardware RAID 10, presented as one device to ESXi and formatted VMFS6. The available Dell OEM 9341-8i (0WFN6R) supports RAID 10 in MegaRAID firmware. Its installed firmware and the exact ESXi driver combination are still unverified. Validate both with a spare disk and the 0K0WKF FlexBay breakout before committing the datastore. [Dell controller guide](https://dl.dell.com/manuals/all-products/esuprt_software/esuprt_it_ops_datcentr_mgmt/enterprise-client-solution-resources_white-papers_en-us.pdf#page=11) ? [Intel ESXi and RSTe support](https://www.intel.com/content/www/us/en/support/articles/000037947/memory-and-storage/datacenter-storage-solutions.html) ? [9341-8i capabilities](https://docs.broadcom.com/doc/12351983#page=2)

At 16:10 UTC ESXi 7.0.3 build 24784741 showed the Intel AHCI and VMD adapters. The live datastore uses four Intel 1.92 TB extents, with 2,427.7 GiB used and no inventory snapshots. The affected serial ending EH1P9DGN rose to 41 failed commands, 29 read failures and 10 write failures. The latest matching vmkernel entry was 16:01:25 UTC. RAID 10 on four 1.92 TB devices provides about 3.84 TB (3,576 GiB) before VMFS overhead. The current occupied footprint fits on paper. The aggregate provisioned footprint is about 3,635 GiB, so preserve thin provisioning where applicable and verify separately restored UTIL01 repository scope and growth headroom before cutover.

**Recovery evidence.** The native ESXi configuration bundle was exported and encrypted to the existing Blue-Boi recovery certificate. Blue-Boi independently decrypted it in memory and matched the source SHA-256. The encrypted archive, verification record and recovery instructions are in `D:\SkyGrid-Recovery\ESXI01-Config-20261220`. The eight December 20 VM backup chains and the three December 19 supplemental VM sets remain verified on Blue-Boi. TWITCH01 completed an isolated restore and console boot earlier today. The isolated DC02 extraction from the December 20 point completed with a 120 GiB disk. The isolated DC02 VM reached the Windows sign-in screen with all eight virtual NICs disabled. Guest ACPI shutdown and power-off were verified at 16:27:46 UTC. The boot evidence is in the restricted Blue-Boi test folder. Domain service recovery and authenticated sign-in remain unverified.

**Domain baseline.** DC01 and DC02 reported zero AD replication failures, both were DNS/global catalog servers and exposed SYSVOL and NETLOGON. All five FSMO roles remained on DC01. Exchange database MailboxDatabase01 was mounted, MAPI connectivity succeeded, Exchange transport showed an empty queue and the Exchange VSS writer was stable. Mail, portal, Git, the documented drive endpoint and both Minecraft game routes responded. A separate files alias timed out. UTIL01 backup services were running and the December 20 native job succeeded for its eight VMs.

**Exchange cutover dependency.** Veeam's December 20 EX01 task log says VSS freeze was disabled. Exchange reports October 9 as its last full application backup and no incremental timestamp. The December 20 VM point exists. Obtain and verify a current application-consistent Exchange recovery point or a controlled cold recovery copy before destructive datastore work. The unstable datastore and recent failed writes weigh against launching a new heavy production backup during preflight.

The December 20 DC01 and DC02 Veeam task logs also show VSS freeze disabled. Both live NTDS writers and the live Exchange writer reported stable. Capture a verified current AD-aware recovery point and an Exchange application-consistent recovery point before retiring the original datastore. The Exchange mailbox database was 247.9 MB and its database/log volume used approximately 2.17 GiB, giving a bounded scope for a targeted backup on verified healthy storage.

**Maintenance sequence**

1. Test that the RAID controller exposes a spare-disk virtual drive to the current ESXi build. Confirm four healthy data SSDs, identify the Samsung boot disk and label the existing four datastore extents by serial and slot. A separate new disk set preserves the original datastore as a rollback option.
2. Confirm the independent recovery set, the exact recovery point and disk layout for each VM, and the cutoff for Exchange and Minecraft data. Note that UTIL01 recovery uses a Windows system image plus primary files and Veeam configuration. Older Veeam repository history remains outside the independent copies. The signed Veeam extractor on Blue-Boi allows recovery to begin while UTIL01 is down. Confirm the transport path and staging capacity for restoring VM files to a new datastore.
3. At the approved window, stop application writes and shut down workloads before the domain controllers. Keep DC01 and DNS available until other guests are stopped. Stop the host only after confirming guest power states. Preserve the existing storage paths and configuration unless the hardware decision calls for changing them.
4. After direct host access and the RAID logical disk are verified, initialize only the approved data drives and create VMFS6. Recover DC01/DNS first, then DC02 and AD replication. Start CA01, UTIL01, Exchange and remaining applications in dependency order after directory health checks. ROOTCA01 stays offline. Verify mail, backup, web and Minecraft health after each dependency returns.

Both production domain controllers and the datastore remain live. Preparing the change left BIOS settings, disks and guest power states untouched.

## December 20 Blue-Boi restore test passed for TWITCH01 ? 13:45 UTC

Blue-Boi's December 20 refresh folder now contains all eight Veeam catalogs with their complete five-file linked chains. The 32 parent VBK/VIB entries are NTFS hard links to the verified December 15 files on the same D: drive. Their Windows file IDs matched the originals. All eight refreshed catalogs passed the link check and the signed Veeam 12.3.2 standalone extractor enumerated every December 20 VM point successfully. The hard-linked layout shares the original bytes. It adds an import location and consumes little extra storage. The verified sets should be handled as read-only recovery sources. [Veeam standalone extraction utility](https://helpcenter.veeam.com/archive/backup/120/vsphere/extract_utility.html)

The signed extractor restored TWITCH01 from its December 20 incremental and produced the complete 24 GiB disk. The original VMware descriptor is preserved. A separate VirtualBox descriptor attaches only the extracted disk on Blue-Boi. The test ran with all eight network slots disabled. The boot initially stalled in a Linux RAID module under VirtualBox's Windows hypervisor backend. The guest progressed after pause/resume and reached the Ubuntu 26.04.1 LTS console login. It then shut down through guest ACPI. Power-off was verified at 13:45:22 UTC. The restricted test folder contains the saved console evidence, extraction log and boot-test verification record. No production instance or network was touched.

This is an isolated full VM extraction and console boot for TWITCH01. The other seven December 20 VM points passed the metadata check. Guest sign-in, application/service restore, the other VM boots, CA recovery, and UTIL01 bare-metal restoration remain untested. Retain the 24 GiB test disk and evidence until cleanup is authorized.

The authenticated ESXi read at 13:38 UTC showed build 24784741 and the same 39 failed commands, 29 reads and eight writes on the affected SSD. The 13:35 UTC EDGE snapshot still showed the ESXi storage alert, TWITCH01 read-only root and seven failed maintenance units, SEC01 patch failure, UTIL01 low space and unavailable Starlink telemetry. The native VM backup schedule remains active. Physical storage repair and any RAID rebuild remain on hold.

## December 20 Blue-Boi refresh verified across all eight nightly VM chains

Blue-Boi D: completed the December 20 refresh at 10:24 UTC. A follow-up audit matched all 16 destination ledger records to the frozen source proofs and current destination file sizes and timestamps. The refresh is 68,666,537,415 bytes and has no partial files. Each copied December 20 catalog links its new incremental to the four verified files in the corresponding December 15 chain. The refresh and prior chain files are retained in separate folders on D:. Together they cover APP01, ChatGPT01, DC01, DC02, EX01, GAME01, SEC01 and TWITCH01.

Blue-Boi G: retains the verified full backups for CA01 and ROOTCA01 plus UTIL01 recovery material. The read-only UTIL01 content audit finished at 09:47:46 UTC. Both encrypted archives decrypted successfully and all 195 payload files matched their embedded SHA-256 records. The UTIL01 set contains a Windows system image, primary files and an encrypted Veeam configuration export. Older Veeam history remains outside the copy.

All 11 current VMs have recovery material on Blue-Boi. The copy and archive-content audits are complete. An isolated full restore and boot, a UTIL01 bare-metal recovery test, and the physical ESXi storage diagnosis remain open.

## Nightly backup resumed and ESXi read errors increased ? December 20, 2026, 09:38 UTC

The scheduled Veeam job ran at 07:00 UTC and completed successfully at 07:27:57 UTC. All eight VM tasks succeeded, including EX01 and GAME01. The December 20 restore point adds one incremental per VM to the already verified December 15 chains. The backup-age alert cleared. The next native job is scheduled for December 21 at 07:00 UTC. UTIL01 D: had 290,842,935,296 bytes free of 2,199,005,364,224 (13.2%) and triggered the low-space warning. Existing recovery sets and retention remain in place.

A separate refresh is copying the eight new incrementals and eight frozen catalogs to Blue-Boi D: at `D:\SkyGrid-Recovery\VM-Backup-20261220-refresh`. The checked plan totals 68,666,537,415 bytes. The existing December 15 copies are preserved. UTIL01 worker PID 9924 publishes source checksums as it finishes hashing each file. Blue-Boi worker PID 10052 uses the existing encrypted, read-only SMB share. At 09:38:52 UTC it was copying DC01's new incremental, 1,879,048,192 of 6,766,448,640 bytes. Verify the complete ledger against the source proofs and assemble the linked chain before calling December 20 an independent restore point.

An additional read-only content audit is decrypting the real UTIL01 archives on Blue-Boi G: and comparing each payload file to its embedded source hash. It streams plaintext in memory. At 09:38:51 UTC it had authenticated and read 7,516,192,784 plaintext bytes of the Windows system archive. The audit is in progress. A bare-metal recovery and isolated VM boot remain separate tests.

ESXI01 reported **39 failed commands, 29 failed reads and eight failed writes**, up from 37/27/8. The latest matching vmkernel error was December 20 at 08:01:04 UTC. Host build remains 24784741. Hold discretionary restarts, filesystem repair and any datastore rebuild until the physical storage issue and recoverability are addressed.

The scheduled SEC01 patch service returned exit 2 because TWITCH01's read-only root prevented unattended-upgrades from opening its log. EDGE's 09:33 UTC snapshot still showed TWITCH01's read-only root and six failed housekeeping units. It showed no miner-outage or public-route alerts. The UTIL01 Starlink bridge task was running. Direct TCP to the configured dish API at 192.168.100.1:9200 failed from UTIL01 and Windows selected the UniFi default route. Dish reachability remains open.

## Blue-Boi recovery copies verified ? December 20, 2026, 05:36 UTC

Blue-Boi D: completed the independent Veeam copy at 04:17:21 UTC. The follow-up audit matched all 40 destination files and ledger records against 40 frozen source checksum records and current destination sizes and timestamps. Total: 411,216,784,849 bytes. Each of the eight copied catalogs links three incrementals back to its full backup, with a December 15 restore point. Coverage includes DC01, DC02, EX01, APP01, SEC01, TWITCH01, ChatGPT01 and GAME01. No partial files remain. The older transfer error marker predates the completed copy.

Blue-Boi G: completed the encrypted UTIL01 transfer at 03:59:52 UTC. Both archive SHA-256 records and on-disk sizes matched the source manifests. The system archive contains 20 source files and 54,407,513,518 source bytes. The primary-data archive contains 175 source files and 132,321,506,369 source bytes, including ACL exports. The encrypted CA01 and ROOTCA01 full backups and UTIL01 Veeam configuration archive also have verified records on G:. The recovery instructions and certificate-wrapped envelope are present, and the small decryption test passed previously. The older 1.2 TiB Veeam history remains outside this copy.

This checkpoint verifies file integrity and the copied catalog links. Full VM restoration, UTIL01 bare-metal and primary-data restoration, and coverage of changes since the December 15 VM points are still pending. The normal Veeam job was idle and scheduled for 07:00 UTC. Its latest confirmed success was December 15 at 07:11 UTC. Both independent transfer workers exited and UTIL01 showed no active recovery-account SMB session.

ESXI01 remained on 7.0.3 build 24784741. The affected SATA path was steady at 37 failed commands, 27 failed reads and eight failed writes. The latest matching vmkernel entry remains December 19 at 19:31:52 UTC. The live datastore used about 2,014 GiB. The active EDGE timer recorded eight alerts: the ESXi storage fault, TWITCH01's read-only root and four failed housekeeping units, old nightly backup, and unreachable Starlink telemetry. No public-route or miner-outage alert appeared in that snapshot.

Keep host upgrades, guest filesystem repair and any RAID initialization on hold pending physical storage diagnosis, isolated restore validation and recovery-point review. The proposed RAID 10 rebuild requires explicit approval before any existing datastore member is initialized. Keep the Samsung ESXi boot SSD separate if that plan goes ahead.

## Blue-Boi verification checkpoint ? December 19, 2026, 8:37 p.m. Eastern

UTIL01 produced both encrypted archives. `UTIL01-System.tar.age` (54,420,841,867 bytes) matched its source SHA-256 on G: at 01:37:34 UTC on December 20. `UTIL01-PrimaryFiles.tar.age` (132,354,190,955 bytes) started copying next. The independently verified Windows image and Veeam configuration archives are available. The primary data copy and a complete restore test remain pending.

The separate D: recovery set has 35 verified files totaling 210,206,693,372 bytes. The complete linked chains for DC01, DC02, EX01, APP01, SEC01, TWITCH01 and ChatGPT01 are verified. GAME01 is the final chain. Its full file was copying, with 47,445,966,848 of 166,024,544,256 bytes transferred at 01:37 UTC. Both Blue-Boi workers remained active. The native Veeam nightly job was idle and enabled for 2 a.m. Eastern. Its latest completed success remains December 15 at 07:11 UTC.

ESXi's affected SSD stayed at 37 failed commands, 27 failed reads and eight failed writes in the current boot epoch. The last matching kernel error remains 19:31:52 UTC on December 19. All five public monitoring groups passed. The current EDGE alerts still report the physical storage fault, TWITCH01 read-only protection with two failed housekeeping units, unreachable Starlink telemetry and the native backup age. The two false miner-outage alerts remain cleared.

## UTIL01 encrypted archive transfer ? December 19, 2026, 7:12 p.m. Eastern

Desktop Commander rejected the approved `cipher` command under its device blocklist. The original idle transfer worker was retired. UTIL01 now creates encrypted `age` archives on the source and Blue-Boi pulls the ciphertext over the existing encrypted, read-only recovery share. The verified Windows amd64 release is age 1.4.0. [Official age release](https://github.com/FiloSottile/age/releases/tag/v1.4.0).

The Windows system image contains 20 files and 54,407,513,518 bytes. The primary D: stage contains 175 files and 132,321,506,369 bytes, including four saved ACL exports. Long-path validation matched the Robocopy staging logs and accepted paths through 294 characters. The original `files-status.json` error is superseded by the successful archive preflight. Older Veeam history remains a separate capacity-dependent recovery scope.

Source task `SkyGrid UTIL01 Encrypted Archives 20261219` was processing `UTIL01-System.tar.age` at 00:12 UTC. `archive-status.json` is under `C:\ProgramData\SkyGrid\Maintenance\UTIL01-System-Recovery-20261219` on UTIL01. Blue-Boi worker 28264 is active. It waits for source checksums and copies each completed archive to `G:\SkyGrid-Emergency-Backup\VM-Recovery-20261219\UTIL01-Archives`. Check `.util-archive-copy\status.json` and the per-archive verified records in the parent backup folder. The existing G: CA01, ROOTCA01 and Veeam configuration checksums remain verified. The independent eight-VM copy to D: is still active.

The archive identity is saved only in a CMS envelope for the Blue-Boi account's recovery certificate and the existing offline recovery certificate. Blue-Boi successfully decrypted the test file with the portable recovery tool. Recovery instructions are alongside the envelope. The two large archive transfers and a full VM restore are pending.

## Used-data backups on Blue-Boi G: ? December 19, 2026, 6:31 p.m. Eastern

The owner selected Blue-Boi's `Games #2` SSD (`G:`, Samsung SSD 870 EVO) for the three VMs outside the nightly job and requested a copy of occupied data. The independent destination is `G:\SkyGrid-Emergency-Backup\VM-Recovery-20261219`, with restricted access and 613.17 GiB free before this batch.

Veeam completed and encrypted full, compressed VM backups for CA01 and ROOTCA01. CA01's 2,710,149,120-byte archive matched its source SHA-256 on G: at 23:26:14 UTC. ROOTCA01's 972,242,944-byte archive matched at 23:31:28 UTC. The issuing CA stayed powered on and ROOTCA01 remained powered off. The new 1,030,740-byte encrypted Veeam configuration backup also matched its source on G: at 23:29:02 UTC.

UTIL01's native Windows Server Backup produced a 20-file, 54,407,513,518-byte set from its system volumes. The catalog confirms EFI, C:, system state and bare-metal recovery. The source image is staged and its checksum job is running. The separate source job stages occupied files and saved ACLs from the primary `Shares`, `Installers`, `Backup` and `VeeamCatalog` directories, approximately 123 GiB. The G: copy worker waits for the approved destination-encryption step in Desktop Commander before copying the utility image or file data. Restore testing is pending.

The UTIL01 data volume uses about 1,322 GiB. About 1,200 GiB consists of the existing Veeam repository and related files, which exceed G:'s capacity. The current eight-VM recovery set remains a separate verified-in-progress copy on Blue-Boi D:. The G: payload covers the Windows system and primary files with the encrypted backup catalog. The older Veeam history remains on its original storage.

## ESXi drive-health dashboard ? December 19, 2026, 5:46 p.m. Eastern

Installed **SkyGrid Drive Health** in the ChatGPT01 Start menu. The dashboard runs on `http://127.0.0.1:8766` and uses the existing local credential vault for read-only PowerCLI collection. It samples the five physical ESXi drives every five minutes while running and keeps 30 days of readings in the current user's profile. The dashboard shows drive serials, storage paths, SMART attributes, VMFS extents, and per-boot I/O counters. Counter deltas and trends distinguish a reboot from a reduction in errors. The current implementation covers ESXi physical drives.

Verified a new live reading through the browser, drive selection, SMART details, chart controls, and the narrow-screen layout. The affected `PHYM816201EH1P9DGN` drive showed 37 failed commands, 27 reads, 8 writes and 28 ?C at 22:46 UTC. It is marked for review even though its reported SMART summary is OK. [Broadcom ESXCLI storage reference](https://developer.broadcom.com/xapis/esxcli-command-reference/latest/namespace/esxcli_storage.html).

## Blue-Boi recovery copy and SkyGrid alert checks ? December 19, 2026, 5:28 p.m. Eastern

The independent copy is running to `D:\SkyGrid-Recovery\VM-Backup-20261215` on Blue-Boi, a separate Windows computer at `192.168.1.129`. D: had 696.7 GiB free before launch. The December 15 Veeam set contains eight VM chains including GAME01, 40 files and 411,216,784,849 bytes. The source published all 40 SHA-256 records. The live copy uses the encrypted, read-only SMB share and a separate folder restricted to the destination owner, SYSTEM and Administrators. At 22:28 UTC, all five DC01 files totaling 20,118,682,620 bytes had verified, and the DC02 full was copying. The worker retains partial files and records each verified file. The copy and restore validation are pending. The next scheduled native backup is December 20 at 2 a.m. Eastern.

Started the issuing CA01 and verified nginx, Step CA and its HTTPS health check. ROOTCA01 remains offline. The existing renewal jobs issued new management certificates on UTIL01, DC01, DC02 and EX01. All four WinRM TLS endpoints and both DC LDAPS endpoints served the January 18, 2027 leaves. Both DCs returned zero replication failures.

Re-ran APP01's GRUB boot-status unit successfully once its environment file was present. Started EX01 Cloudflared and verified the process and active Exchange services. HTTPS and SMTP STARTTLS both served the existing March 12, 2027 mail certificate. Exchange IIS, internal transport and the explicitly configured receive connector use that renewed leaf. The monitoring collector now omits superseded mail leaves from forecasts while retaining active IIS bindings. EDGE confirmed the obsolete certificate alert and the Cloudflared, APP01 and CA01 alerts cleared.

TWITCH01's root filesystem is in emergency read-only protection mode. Both miners pass direct Docker health checks. The alert collector's expanded Docker query encounters a damaged snapshot directory and misreports the containers as stopped. A narrower query succeeded. The collector correction was installed. The 22:28 UTC host observer snapshot recorded the read-only filesystem and both failed housekeeping units, and the incorrect miner outage alerts were absent. The man-db and sysstat failures, ESXI01 storage fault, stale native backup and Starlink telemetry warnings remain open. The Starlink bridge responds but receives a timeout from the dish, and UTIL01 could not reach its API port. ESXI01 still reads 37 failed commands, 27 failed reads and 8 failed writes for SSD path `PHYM816201EH1P9DGN`. Avoid disruptive filesystem or host maintenance until recovery readiness and physical storage diagnosis are verified.

## ESXI01 returned after graceful power-off ? December 19, 2026, 4:34 p.m. Eastern

The host worker confirmed every guest was powered off at 18:08:59 UTC and ESXi accepted the power-off at 18:09:10 UTC. Both Minecraft servers had saved and exited cleanly. ESXI01 booted at 19:14:26 UTC and is connected, out of maintenance mode, on ESXi 7.0.3 build 24784741. Nine expected guests are powered on with VMware Tools running. The two CA guests are off. The temporary ESXi SSH service is stopped and its startup policy is off.

The Intel SSD `PHYM816201EH1P9DGN` (`SSDSC2KG019T7R`, `vmhba0:C0:T1:L0`) reported **37 failed commands, 27 failed reads and 8 failed writes** in the new boot. The latest matching kernel failure was at 19:31:52 UTC. The same storage path still has I/O errors. Physical inspection findings are pending. Hold additional disruptive maintenance while storage and recovery readiness are assessed.

ATM10 8.8 returned on port 25565. BRC 1-27 remained stopped after the shutdown. After checking its successful Pelican backup and accepted EULA, BRC was started at 21:34:05 UTC and logged `Done`. Both Minecraft servers answered status requests from the LAN and through EDGE on their assigned ports.

Directory, mail and Veeam services returned. TWITCH01 miners are healthy. The latest successful native VM backup remains December 15 at 07:11 UTC. Fresh independent copies remain blocked while V28CM02 is offline.

## Planned ESXI01 shutdown for SSD connection inspection ? December 19, 2026

The owner authorized a graceful shutdown to inspect the SATA connection for Intel SSD serial `PHYM816201EH1P9DGN` on ESXi path `vmhba0:C0:T1:L0`. Backup and recovery transfer checks showed no active jobs. Both Minecraft instances acknowledged their saves and exited with status 0.

GAME01, TWITCH01, APP01, EX01, SEC01, UTIL01, DC02 and DC01 powered off through guest shutdown by 1:04 p.m. Eastern. Both CA guests were already off. ChatGPT01 remained online to coordinate the final handoff. The independent EDGE01 server remains online.

A host-local worker was staged to shut down ChatGPT01, confirm every VM is powered off, enter maintenance mode and request ESXi power-off. It halts if a guest fails to shut down. The temporary management SSH service retains its off startup policy. The operator should verify the tower is physically off before touching a connector. After inspection and power-on, exit maintenance mode to bring the VMs back. Treat the interval as planned downtime and resume maintenance checks after the host returns.

## ATM10 updated to 8.8 ? December 19, 2026, 12:43 p.m. Eastern

Updated the GAME01 modded Minecraft server from ATM10 8.7 to **8.8**. CurseForge server file **10433928** matched both the publisher metadata and its available integrity hashes. The verified archive SHA-256 is `58ff45e3ae3296f84e2b3b5118ab6d2e79fe16f3db7a846ec783e4c67cc8e8ce`. [Official server release](https://www.curseforge.com/minecraft/modpacks/all-the-mods-10/files/10433928).

Pelican backup **75** matched its recorded SHA-1 and size before maintenance. The server stopped cleanly, and the rollout copied the stopped volume before switching paths atomically. The complete 8.7 volume remains at `/var/backups/skygrid/atm10-8.8-20261219/candidate`. The rollout verified that the copied world metadata, JVM arguments, server properties, EULA and user lists matched. It installed all 468 official JARs and applied 23 upstream config and script changes. The official 8.8 defaults for Smart Pickup persistence and the first-login guide were applied while retaining other local settings. NeoForge remains **21.1.268**, and the existing launcher is in use.

Minecraft opened the existing world and logged `Done` at **12:43:38 p.m. Eastern**. KubeJS loaded all 22 startup and 207 server scripts with zero reported errors or warnings. Pelican installation record **24** and the volume metadata report **8.8 installed**. ATM10 responded on port 25565 over LAN and EDGE. BRC 1-27 continued responding on port 25566 with its original container start time. ESXi path counters held at **24 failed commands, five reads and 17 writes** after the rollout. Modded clients should install the matching pack. [ATM10 8.8 client release](https://www.curseforge.com/minecraft/modpacks/all-the-mods-10/files/10433859).

## Full system check ? December 19, 2026, 12:28 p.m. Eastern

All five monitoring groups reported healthy. Direct tests verified AD replication for the domain partition, a mounted Exchange database with an empty transport queue, both Minecraft game ports through EDGE, both healthy Twitch containers and the Wazuh inventory. The four domain Windows guests had clear CBS and Windows Update restart flags. Today's Pelican backups passed for both worlds.

The affected ESXi path remains at **24 failed commands, five reads and 17 writes** in today's boot epoch, up one command and one write from the first sample. Veeam services are now Running. The last recorded nightly VM backup is **December 15, 2:11 a.m. Eastern**. The enabled next run is December 20 at 2 a.m. Eastern. V28CM02 remains offline, its transfer account is expired, and the off-host chain set is incomplete. Renew the four management certificates before **December 27, about 8:01 p.m. Eastern**. The issuing CA is currently off.

The Files hostname failed via both the LAN and public paths. The Drive URL returned HTTP 200 through EDGE, and Nextcloud 34.0.6 passed its native status check. The Wazuh index still reports **163 critical findings across 22 CVEs**. The check was read-only.

[Full system check and evidence](maintenance/2026-12-19-full-system-check.md).

## ESXi storage failures recurred after host boot ? 19 December 2026, 16:55 UTC

**Protect workloads and validate recovery before another disruptive change.** ESXi booted at **16:39:49 UTC** and remains **7.0.3 build 24784741**. This run did not initiate the host boot; its cause is not established. The affected SSD/path **PHYM816201EH1P9DGN** already recorded **23 failed commands, five failed reads and 16 failed writes** in the new counter epoch. At16:50:09UTC, vmkernel logs show failed READ/WRITE commands on that path and AHCI virtual resets. These are fresh errors, not a decline from the previous boot's188/155/31. Physical path diagnosis/repair remains the priority; no host reboot, storage reset or new VM restart was requested by this check.

- **Completed 16 December:** TWITCH01's authorized single-VM reboot activated **7.0.0-48-generic**, clearing its restart flag. The changed Linux boot ID, both healthy miners and zero failed units were verified at03:47:47UTC. It had a hash-verified independent12December full and matching frozen metadata plus a successful15December native backup. The newer independent incremental chain was still incomplete. Today's later host boot is a separate event: the kernel is still active, but the miners were both reporting unhealthy during the last container check.
- **Current services:** APP01 and GAME01 also now run **7.0.0-48-generic** with cleared flags after the host boot, and their expected containers are running; one GAME01 container had only just started at the check. DC01/DC02 report **20348.6019**, directory and DNS Running; DC02 still flags a restart. CA01 is powered off; ROOTCA01 is intentionally offline. EX01 Information Store and Transport are confirmed Running at16:54:28UTC. UTIL01 returned to WinRM, but Veeam Backup is StartPending and Mount Stopped at16:54:31UTC; latest backup success was not revalidated. Public monitoring returned from502 to200: directory1/2 degraded, mail no recent data, other three groups healthy at16:53:12UTC. Verify mail reporting, AD replication, backup services and application paths before further reboots.
- **Recovery:** V28CM02 is offline in Desktop Commander (last seen about64hours earlier); no recovery SMB session was found. The last worker advanced the first TWITCH increment to742,391,808bytes at02:21:19UTC on16December and exited on a network-path read error at02:23:08UTC. Its independently verified9.88GB full and138,098-byte metadata remain the last confirmed copies, with all28 source SHA256 records ready. Reconnect V28CM02/VPN and inspect the retained files/worker before resuming. The narrow transfer account expired19December00:49:38UTC; extend expiry only as needed after connectivity returns, without changing credential or access scope.
- **Vulnerabilities:** SEC01 initially returned503 while starting, then a successful16:51:55UTC inventory again returned **19,503 rows, 163 Critical across22CVEs, 3,794 High, 5,274 Medium, 1,156 Low, 9,116 unrated**. Kernel activation is verified separately from package-inventory rows; no reduction is claimed from unchanged scanner totals. Retain rollback kernels pending validation. Exchange licensing/Lifecycle, Veeam vendor fix, ESXi hardware and recovery gates remain open.

[Sanitized evidence](maintenance/evidence/2026-12-19-storage-recurrence.json).

## VPN restored; recovery worker resumed ? 16 December 2026, 02:09 UTC

After the user reconnected Homelab Express, V28CM02 again has tunnel address **192.168.2.3** and a fresh TCP445 probe to UTIL01 succeeded at02:05:12UTC. UTIL01 independently confirms the scoped recovery SMB session. The missing-adapter/route blocker is resolved at this checkpoint.

The finite watcher reached the endpoint at02:04:40UTC, but its nested script invocation failed before copying because the Script-scope PSDrive was not visible to a called module. Restarted `copy-v2.ps1` as its own native `powershell.exe -File` process. Current worker **16032** started **02:05:55UTC** (Desktop Commander launch18276), holds the normal single-copy lock and is actively **rehashing the retained first full locally**. Native read-transfer count reached4,961,468,051bytes in this process; `progress.json` moved to a fresh02:06:07UTC hashing state. It has not yet completed this worker's first-file pass or downloaded the next increment at this checkpoint. The earlier standalone first-full verification remains valid; no completed VM chain or restore is claimed. The02:04:44UTC PSDrive error belongs to the terminated watcher attempt, not the live16032 worker.

Corrected the finite watcher's invocation to use a separate native PowerShell `-File` process for future reconnects; its PowerShell parse check returns zero errors. The current copy script/process was not replaced or duplicated. All28 source checksum records remain complete. Existing scheduled continuation was updated and confirmed ACTIVE with the restored path and current worker.

Keep V28CM02 awake with WiFiman and Desktop Commander connected. Inspect actual workers/markers before resuming anything. The batch is the frozen14December recovery point, not a copy of all newer source retention points; assess required freshness before disruptive maintenance. No VM/host reboot or additional vulnerability clearance is claimed. Continue one authorized VM restart at a time only after recovery and service/dependency checks; ESXi hardware and licensing/vendor blockers remain open.

## VPN service restart verified ? 16 December 2026, 02:04 UTC

User approved the native UAC prompt. V28's `vpn-service-repair.json` confirms WiFiman Desktop Service restarted successfully and returned Running at02:02:40UTC. The subsequent02:03:33UTC probe still fails TCP445 and Windows still has no tunnel IP, so the user was asked to reconnect Homelab Express after the backend restart. This does not establish a working VPN.

A new finite resume watcher is active as V28 worker **748** (Desktop Commander launch22704), with `vpn-watch.json` state waiting-for-backup-port at02:03:30UTC. It invokes the locked copy-v2 worker only when the known backup endpoint is reachable. No recovery SMB session or resumed copy has been observed yet. All28 source hashes are complete; one retained9.88GB full file is independently verified, with no completed VM chain or reboot claimed. Inspect watcher/copy processes before starting anything else.

## Source checksums complete; elevated VPN repair requested ? 16 December 2026, 02:02 UTC

UTIL01's source-hash worker completed **all28 checksum records at01:50:49UTC**. The first9,881,124,864-byte destination full remains independently verified; the VM chain is incomplete. At02:01UTC there is no recovery SMB session, V28 has no tunnel IP/route, and a fresh TCP445 probe fails. All five monitored service groups remain healthy. The earlier finite VPN watcher timed out at01:06:35UTC without starting a copy.

Prepared a scoped `restart-wifiman-service.ps1` in the protected V28 recovery directory and requested standard Windows UAC elevation through Desktop Commander process14232. The script restarts **only WiFiman Desktop Service**, verifies Running, and records `vpn-service-repair.json`; no VM/host reboot or gateway change is included. User was asked to approve the native prompt and reconnect Homelab Express if needed. **Elevation/service restart and restored VPN connectivity are not yet verified.** Check the prompt/process/result before repeating, then validate route/TCP445 and resume the locked copy-v2 worker. Do not restart another copy or claim a completed recovery chain.

## WiFiman mismatch and first independent file verified ? 16 December 2026, 00:50 UTC

User supplied a WiFiman screenshot showing Homelab Express connected. Live Windows checks nevertheless show **no tunnel adapter, no192.168.2.3 address and no route to192.168.1.0/24**, including all network compartments; TCP445 to UTIL01 fails. WiFiman GUI and daemon are running. This is a VPN client/tunnel mismatch rather than an offline Desktop Commander agent. A backend service restart was attempted but denied because the remote agent cannot control that service; no service was stopped. User was asked to disconnect/reconnect the existing Homelab Express profile.

**First independent file passed verification:** TWITCH01 full `TWITCH01.1D2026-12-12T024440_5398.vbk.partial`, **9,881,124,864 bytes**, SHA256 `b95ef5b3bfa1301b277804e2301c0eb0dc0be5b11902af47ac0655372817e31e`. Trusted source hash was obtained through authenticated UTIL01 administration and matched the locally computed V28 hash. Destination `first-full.verified.json` records this at00:47:57UTC. The file remains under its partial name for the normal worker to finalize; **this is one verified file, not a complete/current VM chain or restore test**.

Source hash worker5724 is still active on UTIL01; four TWITCH checksum records are published and DC02 hashing is underway. A finite, single-instance `resume-when-connected.ps1` watcher was started on V28 (Desktop Commander process22136), polling only the known backup endpoint for roughly15minutes. If reachable, it invokes the reviewed, locked `copy-v2.ps1`; otherwise it records timeout without starting a copy. Check `vpn-watch.json`, current workers and destination progress before any new launch. No copy progress beyond the verified retained full is claimed here.

Extended only the existing read-only transfer account's expiry to **19December00:49:38UTC** to accommodate the long recovery batch; password, share/NTFS permissions and server-enforced encryption are unchanged. No gateway rule, public DNS, mail flow, VM reboot or ESXi host restart was changed. All five monitored service groups remain healthy at00:48:25UTC; hardware/recovery/remediation blockers remain open.

## Reconnection and safe remediation ? 16 December 2026, 00:45 UTC

V28CM02's Desktop Commander agent is online again. Its **SkyGrid VPN address192.168.2.3 and route to the lab are absent**, so the user was asked to activate the existing VPN. Agent connectivity alone does not restore recovery SMB access. Old copy worker17536 exited with a network-read error at00:12UTC. Its first TWITCH full backup is retained at complete size **9,881,124,864 bytes**, but the seven-VM chain set is still incomplete.

Completed a supported Defender update from **1.467.11.0 to1.467.16.0** on **DC01/DC02/EX01/UTIL01**. Native final checks show **Normal mode and real-time protection enabled on all four**. CHATGPT01 was not included in this new update batch. No VM reboot or disruptive upgrade was performed.

Prepared an optimized recovery worker, `copy-v2.ps1`, in the existing protected V28 recovery directory. It passed PowerShell parsing with zero errors and uses authenticated, source-side SHA256 records rather than rereading whole source backups over the VPN. It retains the manifest pin, byte/time checks, destination hashing, reserve and single-worker lock; **it has not been launched without the VPN**. The previous worker remains available.

Source hash worker **5724** is active on UTIL01, launched through its Desktop Commander process13172 after the initial WinRM-launched child did not persist. State is under `C:\ProgramData\SkyGrid\Maintenance\Recovery-20261214`; checksum records are atomically published under the encrypted read-only share's `recovery-hashes-20261214` subdirectory. First full's source checksum is published; the worker has moved to the next increment. Source files and Veeam scheduling were not modified. V28 local first-full hashing is also running (process25020); compare `first-full.local-hash.json` with the trusted `first-full.source-hash.json` before claiming independent file verification. Standalone file integrity does not establish a complete VM chain or a successful restore.

Continue by reconnecting the VPN, checking both workers and source/account expiry, then resuming `copy-v2.ps1` without duplicating active work. Perform authorized rolling VM reboots only after recovery/dependency validation, one VM at a time. ESXi storage, independent recovery, Exchange/licensing and vendor-fix blockers remain open. Existing continuation automation was updated and confirmed ACTIVE.

## Daily validation ? 15 December 2026, 20:08 UTC

Read-only validation: authenticated Wazuh inventory remains **19,503 rows: 163 Critical across22CVEs, 3,794 High, 5,274 Medium, 1,156 Low, 9,116 unrated**. All eight enrolled agent records remain active at4.14.10; coverage/applicability limits from the14December report remain. ESXi affected-path counters remain **188 failed commands /155 reads /31 writes**; unchanged counters do not resolve the physical fault.

V28CM02 remains offline (agent last seen about21hours earlier), its VPN address does not answer from UTIL01, and no recovery SMB session exists. Destination copy completion remains unknown; no duplicate worker was started. No UTIL01 setup/msiexec process was returned. All five monitoring groups returned healthy at20:07:15UTC. The15December nightly backup previously verified Success ended07:11:16UTC, but is not a fresh independent copy. No additional patch or reboot completion is claimed. Sequential reboot authorization remains in force after recovery checks; the ESXi hardware/recovery/licensing/vendor blockers remain unchanged.

## Recovery unavailable at status check ? 14 December 2026, 23:59 UTC

V28CM02's Desktop Commander agent is offline (last seen about47minutes before this check); its VPN address192.168.2.3 does not answer UTIL01's ping, and UTIL01 has no SGRecovery22 SMB sessions or open recovery files. No recovery transfer is active at the source. Destination progress/error/verification markers cannot currently be read, so the completed byte/file count is **unknown**; do not treat the184.6GiB batch as complete or blindly restart its worker after reconnection. Reconnect V28CM02, its VPN and Desktop Commander, inspect its worker and markers, then resume retained partial files without duplicating a live process.

All five public monitoring groups returned healthy at23:58:51UTC; this does not clear the known ESXi storage fault. Native DC01/DC02/EX01/UTIL01 boot times remain11December, so those four have not rebooted during today's work. Standing authorization for sequential VM reboots remains valid, subject to recovery verification and health checks. No additional patch completion or fresh vulnerability count is claimed at this checkpoint.

## Recovery reconnected and rolling-reboot authorization ? 14 December 2026, 20:27 UTC

V28CM02 is online in Desktop Commander (v0.3.6), VPN **192.168.2.3**, and TCP445 to UTIL01 succeeds. C: has approximately **325.9 GB free (303.5 GiB)** before the batch. Windows reports a recent installation and the previously documented recovery folder is absent; November copy verification must not be treated as currently available independent recovery. Existing recovery recipient certificate still has its private key, and CMS decryption/authentication succeeded without exporting or displaying credentials.

Started a **new seven-VM recovery batch: 28 files / 198,249,797,277 bytes (184.6 GiB)**, using the latest 14 December recovery point's Veeam storage LinkId chain back to each full backup, plus frozen VBM snapshots. Scope/order: TWITCH01, DC02, DC01, EX01, SEC01, APP01, CHATGPT01. Each selected chain was checked for missing parents/cycles and a full-backup root. Older VBM catalog entries refer to files outside this selected set; this is not a copy of all retention points. GAME01's full chain is excluded for capacity; fresh targeted world recovery and CA/EDGE/configuration recovery coverage still need verification.

- Destination: `C:\ProgramData\SkyGrid\Recovery\PatchSweep-20261214` on V28CM02. Access is restricted to its current admin account, local Administrators and SYSTEM.
- UTIL01's existing read-only recovery share still enforces SMB encryption. Extended the existing scoped transfer account's expiry by two days without changing its password or access scope. Its pre-existing recipient-encrypted credential was delivered only to protected recovery storage; no secret or CMS blob is committed.
- Worker **17536** started **20:25:44 UTC**. Verified actual first-file growth from **4,194,304 to 71,303,168 bytes** by **20:26:49 UTC**, with an authenticated UTIL01 SMB session and source file open. **Zero completed files or chains verified at this checkpoint.**
- Worker has a single-instance lock, resumable partial files, 30 GiB free-space reserve, manifest SHA256 pin, source size/time consistency checks, source/destination SHA256 comparison and per-VM completion markers. These are copy-integrity checks, not native restore validation. No automatic reboots are embedded in the copy worker.
- Initial attempts failed before transferring data because of local script policy and unprivileged SMB status-query access. The reviewed script uses process-only script execution policy; machine policy was unchanged. Encryption is enforced at the verified server share. The older `error.json` at20:25:11 belongs to that failed attempt; compare timestamps with later worker/progress state before treating it as current failure.
- Manifest SHA256: `1cace6d658815ce6795390a17b0aa2906c3726d18bd963a2112e26d81e35c58b`.

**New standing user authorization:** restart any restart-flagged VM, strictly one at a time. Wait for that VM to return and verify services/dependencies before restarting another; halt the sequence after a failed health check. This does not authorize an ESXi host reboot. No VM was rebooted at this checkpoint because fresh recovery is still being established under the active storage fault. The existing four-hour continuation heartbeat was updated with the worker location, recovery gates and this authorization, and confirmed ACTIVE. Keep V28CM02 awake with its VPN and Desktop Commander connected.

## Patching resumed ? 14 December 2026, 20:15 UTC

Updated Defender definitions to 1.465.95.0 on DC01/DC02/EX01/UTIL01/CHATGPT01; final checks show Normal mode and real-time protection enabled on all five. Native Windows builds are 20348.5870 (DCs/EX) and 26100.33822 (UTIL); all four await reboots. No reboot or disruptive upgrade was performed.

Fresh authenticated inventory: 19,503 rows; 163 Critical across 22 CVEs, 3,794 High, 5,274 Medium, 1,156 Low and 9,116 unrated. Findings include repeated installed kernel and Exchange package identities. APP/GAME/TWITCH still run 7.0.0-44; SEC/CA run 6.8.0-151, all restart-required. Newer installed package inventory is not runtime activation. Canonical released additional fixes in December; the historical November vendor-fix status is superseded by the current report.

ESXi remains 7.0.3 build24784741, boot11Dec23:13UTC. Affected path now188 failed commands/155 reads/31 writes. Counter epochs changed since November; do not subtract historical counters as lifetime deltas. Active storage fault, physical assessment/repair, supported ESXi upgrade path, Exchange entitlement/migration and Veeam vendor helper remain blockers. Latest native nightly backup succeeded14Dec07:10:58UTC, but no new independent copy or restore was verified. V28CM02 still reports offline; user is bringing it online. Inspect existing workers, capacity and recoverable chain completeness before resuming copies.

All five monitoring groups returned healthy; host-observer task later returned0 at20:09UTC. Healthy service checks do not clear hardware faults. TWITCH miners observed2.8.0; this was not an upgrade performed today. No credential/private-key material committed.

See the [comprehensive report](maintenance/2026-11-22-comprehensive-patching.md) and [dated evidence](maintenance/evidence/2026-12-14-remediation-resume.json) for current priorities and verification limits. Resume order: independent recovery, physical storage remediation, then protected patch/reboot batches and rescans. No vulnerability-free certification.

## Actionable iPhone push alerts ? 28 November 2026, 17:49 UTC

Configured ntfy delivery at the user's request; the user confirmed **subscribed and test received** on their iPhone. No subscription topic, push/read token, private key or credential blob is committed.

- Independent EDGE01 `skygrid-push.timer` checks every minute and can report loss of the ESXi-hosted monitoring service. Pushes contain only a generic issue count and a link to the authenticated portal; private details stay in the existing dashboard and root-private EDGE state.
- Critical conditions require at least two observations separated by 60 seconds; warnings must persist ten minutes. Issue fingerprints suppress duplicates, reminders occur after six hours, recovery requires two clear observations, and automatic sends are bounded at 60/day. These are application delivery settings, not an iOS Focus/Silent Mode override.
- UTIL01 `SkyGrid Backup Alert Observer` runs as SYSTEM at startup/every five minutes: Veeam service failures, unsuccessful latest nightly backup and no successful nightly backup in 36 hours. The existing Windows monitoring supplies required-service, missing-report, disk, memory, certificate, mail-queue, application and snapshot alerts.
- ChatGPT01 `SkyGrid Host Alert Observer` runs as SYSTEM at startup/every five minutes from protected `C:\Program Files\SkyGridPushObserver`. It checks expected VM power state (offline ROOTCA excluded), Linux required/failed services, expected containers and health checks, root free space, memory/load pressure, CA/security services, Minecraft ports, recent Pelican failed/stuck backups, and recent ESXi storage-path log failures. The unresolved ESXi hardware incident remains an explicit open alert until physical assessment and verified closure.
- EDGE also checks public portal/mail/files/Git/Pelican/Twitch/security HTTPS routes with normal TLS checks, plus its Caddy/Postfix/Rspamd/Redis/WireGuard units. Expected authentication-required responses are accepted; a responding login page does not prove all authenticated application functions.
- Monitoring uses a separate read-only bridge credential at `/monitoring/admin?push=1`. Anonymous/invalid credentials were denied401; the bridge accepted GET, rejected POST405, and could not access normal administrator/update routes. Existing administrator login, UniFi graphs and service monitoring remain working. No new public listener, firewall, DNS or mail-flow change.
- Existing observer credentials were re-protected on the same ChatGPT01 machine under SYSTEM/Administrators-only storage; they were not exported to EDGE or copied as portable DPAPI records. EDGE stores only its scoped read token and topic in a root-owned0600 configuration. Source code is protected from ordinary-user writes. The task uses a process-only local-script execution policy; machine execution policy was unchanged.

Validation: both Windows observers last result0; EDGE timer enabled/active and last service result success; backend publish accepted; user confirmed iPhone receipt; debounce/recovery checks passed; all five service groups healthy after installation. Current private alerts include the known ESXi storage incident, failed `skygrid-twitch-update.service`, and unavailable Starlink telemetry. No automatic remediation or alert dismissal was performed.

Limits: this covers the listed checks, not every log line, Minecraft TPS regression, authenticated application workflow, security exploit or unknown device. EDGE loss, push-provider/Internet failure or iPhone notification settings can prevent delivery; there is no separate third-party dead-man monitor. Missing/stale extended observations generate coverage alerts rather than claiming healthy state. V28CM02 is a periodically connected recovery destination, not an always-on service target. Full vulnerability remediation and the storage/ESXi/Exchange blockers remain open.

Rollback: disable `skygrid-push.timer` on EDGE and the two named Windows alert-observer tasks; the pre-change monitoring server is at UTIL01 `C:\ProgramData\SkyGrid\Maintenance\Push-20261128\MonitorServer.before.ps1`. Preserve the newer UniFi/certificate features when restoring any prior file. Do not reset production services or backup jobs as part of notification rollback. Sanitized implementation is under [scripts/push-alerts](../scripts/push-alerts).

## Continuation and fresh findings ? 28 November 2026, 02:33 UTC

All five monitoring groups are healthy; Veeam Backup/Mount are running and no setup/msiexec process was returned on UTIL01. Latest native backup remains 27 November, completed 07:11:49 UTC with Success. No duplicate installer or recovery worker was started.

**Fresh authenticated index inventory: 6,729 rows, including 103 Critical, 1,904 High, 2,670 Medium, 391 Low and 1,661 unrated.** The 103 Critical rows represent 17 CVEs: 62 kernel, 39 Exchange and two Veeam base-MSI inventory rows. Relative to the 25 November export, 48 added Critical identities all concern six kernel CVEs: 99343, 99344, 99362, 99385, 99513 and 99634 (all CVE-2026). The Exchange/Veeam Critical groups are unchanged. This is an updated finding inventory, not evidence of new package installation, exploitation or 48 distinct new vulnerabilities. The broader total-row change has not been fully reconciled; prior vendor comparisons are dated, not blanket clearance of newly indexed rows.

Canonical's current generic-linux tables list both Ubuntu 24.04 and 26.04 as vulnerable for these six CVEs. Five 26.04 entries identify work in progress in 7.0.0-45.45; 99634 lists vulnerable without a released fixed version. No released fix threshold was established for these added rows. Preserve scanner and vendor severity separately; runtime KVM/NFS/CIFS/MPTCP feature exposure still needs assessment. No kernel cherry-pick, test-repository replacement, suppression or reboot was performed. Sources: [99343](https://ubuntu.com/security/CVE-2026-99343), [99344](https://ubuntu.com/security/CVE-2026-99344), [99362](https://ubuntu.com/security/CVE-2026-99362), [99385](https://ubuntu.com/security/CVE-2026-99385), [99513](https://ubuntu.com/security/CVE-2026-99513), [99634](https://ubuntu.com/security/CVE-2026-99634).

Affected ESXi SSD/path counters remain **88 failed commands / 51 reads / 35 writes**, failed blocks read 7,752. This does not clear the 26 November AHCI reset/read failure. The disruptive-maintenance hold remains. Physical diagnosis/repair, exact supported ESXi hardware/license path, Exchange entitlement/pending maintenance and authenticated Veeam helper fix are still open.

**V28CM02 is now online**, with 55,018,344,448 bytes free at this check. Its completed 25 November Exchange refresh marker and independent/verification manifests remain present. This is marker/metadata observation, not a new full-file hash or restore. Source now holds newer 26/27 November increments; these were not represented as independently copied. Reserve remains 30 GiB; prioritize a separate immutable Exchange refresh within available capacity, then evaluate the remaining critical chains. Inspect existing workers/locks and source backup activity before starting.

Earlier user-requested work in this thread renewed four Windows management certificates through **28 December UTC**, verified fresh RDP/WinRM and DC LDAPS bindings, packaged 26 public certificates on V28CM02 and passed seven live V28 TLS tests with revocation checking. Server/CA private keys stayed on their servers. Corrected lifetime-inappropriate/retired-leaf dashboard alerts; zero certificate alerts does not imply zero vulnerabilities. V28's scoped domain DNS and CA host TCP80 rule were corrected for its current VPN address; no gateway firewall change. The portal's Network tab now has protected UniFi usage graphs above Starlink, and the user-authorized single-account password-expiry exemption was applied. These changes did not resolve the outstanding patch/lifecycle/storage findings.

[Dated evidence](../maintenance/evidence/2026-11-28-continuation-review.json). Automation remains active because remediation is incomplete.

## New storage-path fault; Exchange refresh completed ? 27 November 2026, 10:28 UTC

**Disruptive-maintenance hold remains: affected SSD/path PHYM816201EH1P9DGN counters increased87?88failed commands and50?51failed reads; failed writes35 and failed blocks read7752unchanged.** Authenticated vmkernel context records26November11:26:56UTC AHCI Port IRQ exception, device/comreset, internal-command error and failedSCSI0x28 to this exact drive (H0/D2,sense4/44). This is a new dated storage-path incident, not merely an old counter. SSD/cable/controller/power/driver root cause remains undetermined. No drive reset, tuning, repair, firmware operation or reboot attempted. [Evidence](../maintenance/evidence/2026-11-27-storage-path-recurrence.json).

All5monitoring groups healthy at10:26:13UTC and Veeam Backup/Mount running; these do not clear the physical fault. Latest native Veeam session27November07:00?07:11:49UTC: all8VMtasksSuccess,noactive session. Repository remains on affected ESXi storage, so this is not independent protection.

Corrected the stale prior transfer status: the25NovemberExchange refresh worker completed20:05:47UTC with all4files independently SHA256verified; this was authenticated on25November21:11UTC. No transfer is still presumed active. Today V28agent is offline(last seen~32hours); current destination retention/newer independent copies cannot be checked. Do not restart completed copy workers. Reopen Desktop Commander/leave V28awake and reconnect existing VPN if needed, then prioritize fresh independent recovery and physical storage-path inspection/replacement planning.

User is considering licensing for~100remote company users, including Exchange Online; no purchase, migration, mail-flow or DNS change has been authorized. Existing Exchange/ESXi entitlement/compatibility, Veeam authenticated helper fix and other residual findings remain open. No new vulnerability scan was performed in this check;25November's3261/55Critical counts remain a dated observation.

## Approved test-disk cleanup and Exchange refresh ? 25 November 2026, 16:50 UTC

User explicitly approved removal of only the temporary24GiBTWITCH01restore-test disk. Verified exact path/25,769,803,776bytes and powered-off test UUID, detached the disk, removed only that flat file and closed its test media registration without deleting descriptors/configuration. Original21VBK/VIBfiles and private test screenshots/results remain. Free space after cleanup67,237,285,888bytes. The successful isolated boot evidence remains valid; the test VM stays off with its disk detached.

Prepared a new, separate immutable Exchange refresh manifest after checking no Veeam backup session was active. It covers23/24/25November increments plus a snapshot ZIP of current Exchange VBM metadata:4files/13,260,009,845bytes, manifestSHA256`6b524d377f95237db23929c2ef7f035c07aec1dfb8a7481cd571e63cbd060c72`. Original21-file manifest is unchanged. All source files matched size/mtime around whole-file hashing.

Physical V28 copy worker**PID20204**, started16:50:22UTC (marker16:50:26), is live. It uses encrypted existing SMB, CMS credentials only in memory, independent manifest verification, resumable partials, final whole-file SHA256 and30GiBreserve checks, plus process-scoped keep-awake. At16:50:41UTC first3,408,293,888byteincrement had received4,194,304bytes; no error returned. This is **in progress**, not yet an independently verified current Exchange point. Inspect `Veeam\EX-refresh-20261125\started/progress/verified/complete/error` and PID20204 before any restart. No production package, service, job schedule or network change.

The new copies improve mail recovery freshness before further maintenance. Existing storage fault, supported ESXi/Exchange hardware/licensing paths, authenticated Veeam helper fix and other residual findings remain open.

## Isolated restore boot and inventory refresh ? 25 November 2026, 16:14 UTC

**TWITCH01's independent restored VM reached its normal Ubuntu26.04.1LTS login prompt and then shut down through guest ACPI.** Existing VirtualBox7.2.22 on physical V28CM02 ran only the extracted test disk,2GiB/2CPU, with all8network adapters disabled. The ESXi VMFS descriptor was unsupported by VirtualBox; a separate desktop monolithicFlat descriptor was created, preserving the original. A second test with VBoxVGA/oneSATAport resolved console visibility; VirtualBox/NEM timing/display differences limit performance conclusions. Final test state is verified powered off. No production VM, application or network change. Guest authentication, application/network recovery and full-host recovery remain untested. [Boot evidence](../maintenance/evidence/2026-11-25-isolated-boot-test.json).

Authenticated inventory refresh at16:09UTC reports **3,261indexed findings:55Critical,1,015High,1,541Medium,201Low,449unrated**. Critical groups:Exchange39,kernel14,Veeam base-MSI inventory2. Compared with23November, exactly4Critical rows disappeared, all SEC01 image6.8.0-151 at the same installed version for CVEs72329/89654/63978/63979, previously reviewed against vendor fixed thresholds; no new Critical identity. This is scanner/vendor reconciliation, not a package change in this turn. The1,037total-row decline is not treated as1,037new fixes. Coverage gaps and vendor-no-fix/lifecycle findings remain. [Inventory evidence](../maintenance/evidence/2026-11-25-inventory-refresh.json).

All5monitoring groups healthy at16:14:50UTC. Newer Exchange increments for23?25November total13,259,997,184bytes; retained test disk leaves41,476,616,192bytes free, insufficient to add these while preserving30GiBreserve. Explicit cleanup approval requested for only the temporary24GiBrestored test disk; originals and evidence will be retained. Do not delete while approval is pending. Storage diagnosis/repair, supported ESXi/Exchange entitlement paths, authenticated Veeam helper fix and other residual work remain open.

## Recovery milestone ? 25 November 2026, 13:52 UTC

**All21files/218,525,913,088bytes across the seven planned independent VM backup sets are verified.** APP01's final increment completed13:03:41UTC; independent-manifest/worker-SHA256-ledger and destination metadata audit passed13:47:08UTC for APP01, EX01, DC01, DC02, SEC01, TWITCH01 and ChatGPT01. This is not a new full-file rehash. The final copy worker is terminal; no transfer restart is needed.

A native standalone restore extraction of TWITCH01's latest copied22November recovery point completed13:52:14UTC with exit0 on physical V28CM02. The hash/publisher-verified Veeam tool reconstructed the full24GiBdisk plus VM configuration in a private local test directory. No Linux helper appliance, guest boot, hypervisor registration, filesystem mount or application check was performed. Restored files retained privately; destination free41,404,989,440bytes, above30GiBreserve. **One full native extraction passes; full-host and guest/application recovery testing remain incomplete.**

Fresh ESXi device failure counters remain87/50/35,7752failed blocks read; stable counters do not resolve the historical AHCI/storage-path fault. No production software/service/network or credential change. Continue recovery validation and supported remediation; storage assessment, ESXi exact hardware/licensing path, Exchange entitlement, Veeam helper fix requiring authenticated download, and documented residual findings remain open. [Dated evidence](../maintenance/evidence/2026-11-25-1352-independent-recovery-complete.json).

## Recovery completion and targeted resume ? 25 November 2026, 12:04 UTC

Independent destination audit at12:01:32UTC matches **20of21** frozen-manifest files to worker SHA256 records/current destination metadata. Six complete three-file sets: EX01, DC01, DC02, SEC01, TWITCH01 and now ChatGPT01. APP01 base and first increment are verified; only `SKYGRID-APP01.8D2026-11-22T190004_CA74.vib` (4,043,493,376bytes) remains. This remains file-set verification, not full VM restoration.

Both original copy workers are terminal. B wrote its nine-file complete marker09:14:55UTC, followed by an SMB-disconnect cleanup error; the destination audit confirms its data completed. A stopped11:59:10UTC with a missing UNC-path error. Authenticated source inspection confirms the exact final APP file still exists with expected size; it was not deleted. A shared SMB connection teardown is a possible explanation, not established root cause.

Resumed **only that missing APP increment** under workerPID24724, started12:03:20UTC, with a single-run lock, process-scoped keep-awake, unchanged frozen-manifest verification, encrypted SMB, final whole-file SHA256 and30GiBreserve checks. Prior A error retained as `stream-A.error.before-resume-20261125.json`. At12:04:06UTC20,971,520bytes copied; no current A error returned. Do not restart original workers or B; inspect PID24724 and its markers next. Free destination space71,246,184,448bytes before this4GiBcopy.

All five monitoring groups healthy at12:01:44UTC; Veeam Backup/Mount running, no installer returned. No production package/service/network change. Storage/recovery hold, full restore testing, Veeam authenticated helper-fix download and ESXi/Exchange licensing/certification requirements remain open.

## Independent recovery milestone ? 25 November 2026, 00:04 UTC

V28CM02's Desktop Commander agent is reachable again. Original workers20556/17156 and keep-awake15456 remain live with their original start times; no duplicate was started. The independent manifest audit now matches **15of21whole-file SHA256 verification records: complete three-file sets for EX01, DC01, DC02, SEC01 and TWITCH01**. APP01 base is17,536,385,024/47,484,878,848bytes; ChatGPT01 base39,715,864,576/45,399,420,928bytes. These two chains remain incomplete. Destination free119,753,695,232bytes. [Dated evidence](../maintenance/evidence/2026-11-25-0004-independent-recovery.json).

This matches worker SHA256 ledgers to the immutable independent manifest plus current destination size/mtime; it is not a new full-file rehash, native chain validation, VM restore or boot test. Full-host protection/restore requirements remain incomplete. ESXi counters remain87failed commands/50reads/35writes,7752failed blocks read; historical storage fault unresolved. All five monitoring groups healthy at00:04:18UTC, Veeam Backup/Mount running, no installer process returned. Continue remaining copies and keep disruptive maintenance on hold. No production software, service, network or credential change.

## Recovery observation ? 23 November 2026, 23:55 UTC

V28CM02's Desktop Commander agent reports offline (last seen about four hours earlier); its prior status call expired without a retained result. This is loss of destination observability, not evidence that the machine or copy workers stopped. Authenticated UTIL01 SMB inventory still shows its 192.168.2.3 session with two open files and four seconds idle: Exchange final increment `SKYGRID-EX01.4D2026-11-22T190004_AD6C.vib` and TWITCH base `TWITCH01.1D2026-11-21T021840_B21B.vbk`. Source handles have advanced beyond the earlier EX base/SEC increment, but destination SHA256 ledgers and full-chain completion cannot currently be verified. Do not declare chains complete or restart workers on this evidence.

All five monitoring groups report healthy at23:55:05UTC; Veeam Backup/Mount are running and no installer process was returned. ESXi failed-command/read/write counters remain87/50/35, failed blocks read7752; other drive failure counters unchanged. Historical storage fault and disruptive-maintenance hold remain unresolved. Reopen Desktop Commander on V28CM02 and leave the existing VPN/copies running to restore destination verification. No production changes, new worker, reboot, or scanner suppression were performed. Existing Veeam authenticated-download and ESXi/Exchange entitlement/certification prerequisites remain open.

## All-severity kernel/vendor and remaining Linux-tool review ? 23 November 2026, 15:04 UTC

Reconciled all3,814indexed generic-kernel rows/1,087CVEs against a complete pinned official Canonical tracker snapshot; no missing records,322live-page release comparisons match. Running kernels satisfy every reviewed released-fix threshold;884running rows still have pending/no-fix/deferred/ignored/unevaluated status, and1,009below-fix fallback rows remain. No suppression or package/kernel deletion. Indexed total4,298/59Critical retained. Remaining non-kernel Linux rows:five Python Pro ESM findings on SEC/APP (unattached) andfive Ansible findings vendor needs-triage. Redundant web collector intentionally stopped after complete tracker review; no active vendor collector. Recovery workers remain live. [Full assessment/evidence](maintenance/2026-11-22-comprehensive-patching.md).

## Current Dell BIOS catalog check ? 23 November 2026, 14:41 UTC

Resolved the stale generic-catalog gap with Dell's current CatalogIndexPC2026.11.20 and checksum-verified model-specific Precision5820/08B1catalog2026.11.18. Highest listed BIOS2.50.2 matches installed version; no update indicated by that catalog, no flash. Evidence includes source URLs, catalog hash and exact BIOS package metadata. ESXi system/I/O certification, licensing, recovery/storage gates remain unresolved. [Evidence](maintenance/evidence/2026-11-23-dell-bios-applicability.json); [current report](maintenance/2026-11-22-comprehensive-patching.md).

## Independent frozen-manifest reconciliation and storage context ? 23 November 2026, 14:35 UTC

Preserved the immutable21-file source manifest on physical V28 with matchingSHA256 and added a manual read-only audit joining worker hash ledgers to expected files/current metadata. SEC2of3verified; no complete latest VM chain. No duplicate worker, task or listener. Expanded known23:27?23:28ESXi log context shows AHCI abort/reset and VMFS heartbeat timeouts, narrowing investigation to storage path without proving NAND/cable/controller/driver cause; no host tuning or repair attempted. [Chain evidence](maintenance/evidence/2026-11-23-1431-independent-chain-audit.json); [current report](maintenance/2026-11-22-comprehensive-patching.md).

## Independent Veeam recovery-tool metadata check ? 23 November 2026, 14:29 UTC

Staged verified signed Veeam Windows extraction tools on physical V28CM02 through existing encrypted read-only SMB. Independent SEC01 VBK metadata enumeration exit0 found expected120GiBVM/21November point. No full disk extraction or VM boot; retaining that120GiBtest plus outstanding copies/reserve exceeds planned capacity. Exact tool hashes/versions and limitations saved in [evidence](maintenance/evidence/2026-11-23-independent-extractor-check.json) and [report](maintenance/2026-11-22-comprehensive-patching.md). Original copy workers remain live and advancing; no production package/service/network change.

## Consolidated current patch report and package-removal reconciliation ? 23 November 2026, 14:19 UTC

Replaced stacked historical checkpoints in the comprehensive report with one current target/component matrix, recovery/storage status, vulnerability assessment, validation, exact Linux package appendix and remaining ordered actions. Earlier checkpoints remain linked in Git history. Refreshed six-host evidence records159installed/new-version differences and20older headers/tools removals on five hosts. Live APT/dpkg logs attribute removals to existing unattended-upgrade, not a manual cleanup in this continuation; running/fallback boot images remain44/43 or151/149. Allfive lab package audits clean/no failed units, no active apt/dpkg command returned; EDGE observation remains06:03UTC and is explicitly dated. Existing V28copyworkers remain live and advancing, SECfullVBKhashverified, chains still incomplete. No production installation, reboot or policy change during this reconciliation. [Current report](maintenance/2026-11-22-comprehensive-patching.md).

## First independently verified VM backup file ? 23 November 2026, 14:11 UTC

V28 workerB completed and verified **SKYGRID-SEC01.15D2026-11-21T023844_C774.vbk**,13,726,748,672bytes, SHA256 **5c0515e13c0e077cea27b20ece8113fb467e4c939e1c112d004c1989cf599450**, verified14:11:28UTC. This is the first independently hash-verified full VM backup file in the resumed transfer. SEC's remaining chain files, all other chains and isolated VM restore validation remain incomplete. Existing workers17156/20556 retain their original creation times and continue; no duplicates started. Old progress JSON may retain its last copying label while hashing; use the verified ledger and live worker state, not preallocated length or a stale label, to assess completion.

Host firmware review: all four Intel SSDs report Dell OEM firmwareDL5C for exact modelSSDSC2KG019T7R. [Dell packageV141M](https://www.dell.com/support/home/en-us/drivers/driversdetails?driverid=v141m) explicitly lists that model/version. Installed firmware therefore matches the checked OEM package; a newer applicable package was not established. No retail firmware substitution, reflash, counter reset or erase performed; this does not resolve physical I/O errors. Samsung boot-drive inquiry reports only1B6Q; complete ATA firmware applicability remains unverified. BIOS latest-version validation remains open: public Dell CatalogPC.cab downloaded from the official HTTPS endpoint yielded manifest26.06.12 dated12June2026, older than the installed BIOS release, so it was not accepted as current BIOS evidence. No firmware action is authorized by stale metadata.

Continue independent chain transfer and storage investigation before disruptive maintenance. Previous patch/coverage/licensing findings remain open; no zero-vulnerability or completed host-upgrade claim.

## Recovery file tests and CA validation ? 23 November 2026, 14:04 UTC

Selected files from **both independent Minecraft archives** were restored on physical V28CM02 into separate protected test directories: BRC13:59:07UTC and ATM14:03:32UTC. Each archive SHA256 was rechecked before extraction; five selected files restored (world/level.dat,server.properties,ops.json,whitelist.json,eula.txt). Both level.dat files passed bounded full gzip/NBT parsing (BRC36nodes,ATM230486nodes); both JSON files parsed, archived EULA acceptance and server-port property present. Test directory ACL permits SYSTEM/Administrators. No live server, world, route or EULA changed. **This is selected-file restore validation, not a complete world/server boot or VM restore test.**

CA01 runs step-ca0.30.2 and CLI0.31.0, matching the publisher's latest release metadata checked this continuation ([CA](https://github.com/smallstep/certificates/releases/tag/v0.30.2),[CLI](https://github.com/smallstep/cli/releases/tag/v0.31.0)); no unnecessary reinstall. Native step ca health with configured root returnedok; issuer/nginx active. CA01 has no Wazuh agent, so its software/service checks do not establish vulnerability-scanner coverage. Offline ROOTCA coverage remains separate.

Automatic private management-certificate renewal is verified operational: UTIL/DCs have newly issued22November leaves expiring22DecemberUTC; EX renewed23November and expires23December. Three scheduled tasks last result0; EX renewal service Running. Allfour live WinRM5986 endpoints passed hostname/chain validation **with revocation checking explicitly enabled**, negotiatingTLS1.3. [Live TLS evidence](evidence/2026-11-23-management-tls-renewal.json). CA's own native9443API certificate separately produced Schannel CRYPT_E_NO_REVOCATION_CHECK; native step health passes with configured root. Do not conflate that revocation-availability limitation with the four successfully verified enrolled Windows leaves; no TLS bypass or certificate/routing change applied.

ESXi all-disk failure counters unchanged this continuation (affectedSSD87/50/35); fault remains unresolved. Existing VM copy workers20556/17156 remain live; SEC base copy13,627,293,696of13,726,748,672bytes at14:04UTC, no complete verified VM chain yet. Keep recovery priority and existing disruptive-maintenance hold. No additional production package installation/reboot in this continuation.

## ESXi upgrade compatibility evidence ? 23 November 2026, 13:56 UTC

Read-only live inventory confirms Precision5820 Tower, XeonW-2235, BIOS2.50.2 (firmware release31July2026), ESXi7.0.3/build24784741. Networking: Intel Ethernet Connection(5)I219-LM, PCI8086:15e3/subsystem1028:0738, ne1000 0.9.0, firmware0.1-4. Storage: Intel Union Point-H AHCI8086:a282 usingvmw_ahci; IntelVMD8086:201d usingiavmd. [Sanitized hardware evidence](evidence/2026-11-23-esxi-upgrade-hardware.json).

[Dell's model-specific supported OS list](https://www.dell.com/support/home/en-us/drivers/supportedos/precision-5820-workstation) does not list ESXi. Exact target-release Broadcom system/controller/NIC certification has not been established; an I219-LM listing for a different PCI variant is not proof. [Broadcom's upgrade compatibility procedure](https://knowledge.broadcom.com/external/article/381824/checking-vmware-esxi-host-compatibility.html) requires system and I/O checks. Do not infer support from driver presence or force an upgrade past hardware checks. BIOS latest-release applicability is still unverified: Dell's accessible fixed driver page was an older2.47.0 release, so it was not treated as the current BIOS or used for a downgrade. No firmware, driver, hypervisor, boot setting or power change performed.

VM copy workers remained live at13:56UTC; SEC base copy13,358,858,240of13,726,748,672bytes, still incomplete. This continuation is a verified wait plus improved host readiness evidence, not patch completion. Existing storage/recovery/license gates remain in effect.

## Refreshed vulnerability review ? 23 November 2026, 13:54 UTC

Fresh Wazuh inventory: **4,298 total findings:59Critical,1,226High,1,841Medium,304Low,868unrated**. Seven enrolled guest versions remain4.14.10. Feed/inventory changes reduced counts without suppression, registry edits or new patch installations in this continuation; this is not a complete-network clean result.

[Current Critical reconciliation](evidence/2026-11-23-1351-critical-reconciliation.json):39Exchange component rows still require supported product/entitlement action;2Veeam base-installer rows remain despite verified12.3.2.4934 service binaries;4retained-kernel rows below known fixes;4kernel rows meet vendor fixed thresholds;2CVE-2021-3773 rows have no upstream fix. **8new CVE-2026-99287 rows** require separate assessment: [Canonical](https://ubuntu.com/security/CVE-2026-99287) still records vulnerable packages; [Xen XSA-532](https://xenbits.xen.org/xsa/advisory-532.html) describes a Xen network-backend path. At13:52UTC APP/GAME/TWITCH/SEC all report VMware, /proc/xen absent and no Xen module loaded (backend compiled as module). Current exploit prerequisites were not observed; this is a runtime applicability inference, not a patched-package claim. Findings remain visible.

[All-severity aggregation](evidence/2026-11-23-1351-all-severity-summary.json) identifies972High kernel rows,247Exchange component rows,4Veeam inventory rows and3SEC tool rows. SEC enabled repositories currently offer the already installed ansible-core2.16.3-0ubuntu2,python3-pip24.0+dfsg-1ubuntu1.3,python3-wheel0.42.0-2; package audit clean and all3Wazuh services active. No unsupported system-pip replacement or untested Ansible major upgrade performed. [Canonical Ansible assessment](https://ubuntu.com/security/CVE-2026-11332) remains Needs evaluation; malicious Galaxy role/dependency installation is the relevant trigger. Pip/wheel fixes are listed through Ubuntu Pro ESM ([pip](https://ubuntu.com/security/CVE-2025-66418),[wheel](https://ubuntu.com/security/CVE-2026-24049)); SEC is not attached. Asked whether an account is available, with tokens kept out of chat/Git. Entitlement remains pending.

Existing V28 workers20556/17156 are live with original creation times. At13:50UTC EX copy13,241,417,728bytes and SEC13,157,531,648bytes; neither VM chain verified complete yet. ATM/BRC/config independent verification and GAME temporary-ACL cleanup remain complete. Veeam job read-only review13:53UTC: schedule enabled, no running session, RetainCycles14, RetentionType0, synthetic-full settings enabled; no retention/schedule changes. Recheck source manifest/file identity and completion hashes before claiming immutable-chain recovery, especially across scheduled backup/retention runs. Continue recovery before disruptive maintenance; storage, Exchange/ESXi entitlement/lifecycle, pending activation and legacy TLS remain open.

## Recovery milestone ? 23 November 2026, 11:09 UTC

**ATM10 world backup50 is now independently copied and SHA256 verified on physical V28CM02.** Completed10:39:44UTC:7,275,533,228bytes, SHA25678ffa6ea46a8c7a6a397688e789d8120b5d8c1277be5c46a3b37dbf859ec1b7e. BRC backup51 and GAME configuration archive remain independently verified. This is targeted artifact recovery, not a full GAME VM backup or isolated restore test.

At11:08:50UTC restored original GAME artifact/parent ACLs from the saved baseline, verified exact getfacl equality across12paths, and stopped the temporary24-hour rollback timer. No application restart or new login key. Existing read-only VM copy workers20556/17156 remain active with original creation times: EX stream7,553,941,504bytes, SEC stream7,486,832,640bytes at11:07UTC; no complete verified VM chain yet. V28 free space269,708,058,624bytes. No duplicate workers started.

Live ESXi disk counters at11:09UTC remain87/50/35 on the affectedSSD; all other disk failure counters unchanged from05:52. Stable counters do not resolve the physical/storage-path fault. All five monitoring groups healthy at11:07:58UTC; Veeam Backup/Mount and IP Helper running, no setup/msiexec process returned. Further disruptive maintenance remains held for recovery/storage assessment; Exchange/ESXi licensing and supported lifecycle paths remain unresolved. Earlier incomplete-world labels below are historical.

## Recovery continuation ? 23 November 2026, 07:05 UTC

Read-only checks confirmed existing V28 workers remain alive with original creation times; no duplicate workers or installers started. Stream A (EX01) and B (SEC01) each reached 1,648,361,472 bytes at07:04UTC, with zero completed verified files so far. ATM world copy reached2,047,304,432 of7,275,533,228bytes at07:03UTC. These are incomplete copies, not restore validation. All five monitoring groups reported healthy at07:05:32UTC from UTIL01; Veeam Backup/Mount and IP Helper services running. The administration workstation's direct monitoring attempt timed out, while the same validated HTTPS probe on UTIL01 succeeded; no monitoring outage inferred. New storage failures recorded in the06:02 report remain unresolved; hold disruptive maintenance and prioritize recovery. No new package installation or reboot during this check.

## Verified patch checkpoint ? 23 November 2026, 06:02 UTC

[Comprehensive report](maintenance/2026-11-22-comprehensive-patching.md) supersedes earlier pending labels below. UTIL01 PostgreSQL15.20 and Windows26100.33822 verified postboot; all17original Veeam services, nightly schedule and encrypted configuration schedule restored, fresh encrypted configuration backup succeeded. Tools12.5.5 on allfive Windows guests and Defender1.463.426.0 verified. Existing SMTP bridge recovered with IP Helper refresh and a narrowly scoped startup check added. V28 tunnel restored; sequential VM/world copy workers active, seven VM chains not yet verified. Affected ESXiSSD87failedcommands/50reads/35writes with current WRITE failures; protection and hardware investigation now take priority. Raw Wazuh115Critical rows remain visible with runtime/vendor reconciliation. Exchange/ChatGPT activation, ExchangeSE/vSphere entitlements, ESXi lifecycle and internal legacyTLS remain unresolved. No zero-vulnerability claim.

## Active comprehensive patching continuation ? 23 November00:03UTC /22November EST

See [live comprehensive report](maintenance/2026-11-22-comprehensive-patching.md). APP/GAME/TWITCH kernel44 and CA/SEC151 activated; applications, Wazuh central/all7agents, EDGE OS/Caddy, Node and UTIL .NET updated. EDGE postboot firewall conflict repaired and both public game ports verified. V28CM02 now reachable through existing VPN via its agent (10.165.80.253); encrypted read-only SMB recovery copying seven VM chains is ACTIVE. Transfer account SGRecovery22/vault RECOVERYTRANSFER22 expires2days; cleanup share/account/read grant after verified transfer. Do not duplicate workers. Source manifest worker on UTIL private PatchSweep-20261122; destination V28 ...Recovery\PatchSweep-20261122\Veeam progress/error/verified.ndjson. Current baseline excludes GAME full chain (capacity333GiB vs273GiBfree); fresh job session4fa89228-ee04-4d48-97dc-f0eca5476920 running. Need fresh increments+VBM after success and independent restore validation before Exchange/ESXi. Windows Tools12.5.5 staging; do not install during active VM backups. No host upgrade/no workstation reboot yet. Raw566Critical includes463new-kernel vendor fixed/notaffected mismatches,1active no-upstream-fix,61retained-kernel rows and41nonkernel rows. No suppression. License question outstanding; no zero-vulnerability claim.

## Completed changes through 22 November 2026

## Domain-wide patching ? 22 November 2026, IN PROGRESS

User authorized all supported SkyGrid updates including ESXI01 and a comprehensive GitHub report. Linux OS/kernel batches installed on APP/GAME/TWITCH/SEC/CA; CA6.8.0-151,SEC6.8.0-151,TWITCH7.0.0-44 boot verified; APP/GAME activation pending. Wazuh central4.14.10, miners2.6.0, Pelicanrc.4/Wingsrc.3 applied; APP custom application/database rollout in progress. Defender1.463.422.0 verified on DCs/EX/UTIL. EX pre-existing RPC/mail failure recovered with HM-only restart; pending Windows activation and product licensing remain. ESXi7 latest listed build24784741 already installed;8+upgrade/recovery/license assessment pending. V28CM02offline; user expects availability in30minutes. SSD counters stable64/31/31; physical fault unresolved. Four-hour follow-up heartbeat enabled. **Inspect active installer markers before resuming.** [Comprehensive execution ledger and exact package changes](maintenance/2026-11-22-comprehensive-patching.md).


## Network picture ? 16 November 2026 UTC

At the user's request, replaced the hosted atlas with standalone PNG/SVG drawings from a fresh **19:59:51UTC** snapshot. Diagram includes ESXi/all11VMs, EDGE/transit, reported physical/virtual link rates, network services/ports, public routes/checks and storage. Full listener/process/service tables remain companion private CSVs. Unknown switch/router/throughput values remain labelled; ROOTCA stays offline. Rendering source: [build-poster.py](../scripts/network-map/build-poster.py).

Disabled ChatGPT01's **SkyGrid Network Map Refresh** task, surgically removed the added backend branch, and moved EDGE's atlas directory to protected recovery at /var/backups/skygrid/network-map-retired-20261116. Private JSON moved from Monitoring to UTIL01's NetworkMap-20261116 recovery directory. Existing authenticated monitoring works, the atlas is no longer served, and all five monitoring groups returned healthy at20:04:57UTC. No public DNS/Caddy routing/firewall/game/VM changes. The brief monitoring-task restart invalidates old monitoring sessions. Poster artifacts stay private in the administration workspace; no inventory or images committed.


## Network atlas ? deployed 16 November 2026 UTC

[Open the protected network atlas](https://starlink.skygridlab.com/network-map/) using the existing Domain Admin sign-in. Zoomable/exportable topology covers ESXi, all11VMs (10online; ROOTCA stays off), EDGE/WireGuard, link rates, exact listening ports/processes, services, containers, disks, configured public routes and public-DNS/HTTPS/TCP observations. Verified ESXi physical uplink1000Mb/s; guest10Gb/s rates are virtual. Snapshot access uses existing authenticated /monitoring/admin?network=1; anonymous/invalid/logged-out401 and non-GET405 tested. No inventory is embedded in public shell. No game/app/VM restart, DNS, firewall or Caddy routing change. Initial monitoring API task restart only; original script/task retained.

Automatic15minute refresh on ChatGPT01 runs under existing local hunte Interactive logon and requires that account to remain signed in; UI marks data older than30minutes stale. Physical router/switch model/port layout and WAN/tunnel throughput remain unknown; personal devices excluded. Old AI route exists in Caddy but has no public IPv4 DNS answer; it was not reactivated. [Source, deployment, validation and rollback](../scripts/network-map/README.md).


## Application updates ? completed 14 November 2026 UTC

Both Twitch miners now **2.5.0**, Pelican Panel **1.0.0-rc.3**, Wings **1.0.0-rc.2**. Both Minecraft processes stayed uninterrupted; authenticated Wings API and public Minecraft routes pass. Existing settings/plugins/environment, ATM10 12GiB heap, server/node budgets, schedules and six-backup retention preserved. Actual required SMTP TLS verified; post-update BRC backup31 succeeded. **Both miners still need Twitch sign-in**, already required before updating; container health does not establish mining. Root-private rollback retained. [Execution and recovery details](maintenance/2026-11-14-miners-pelican-update.md).


## 14 November 2026 (UTC)

- Applied the reviewed40GiB assigned RAM reduction with graceful offline resizing: APP01 8,DC01/DC02 12each,GAME01 24GiB. Verified actual guest memory,unchanged other allocations/vCPUs/boots,AD/DNS,APP applications and both public game routes. Persisted ATM10 12GiB heap/16384panel budget,node22528; measured~26.83GiB physical reclaim. Fresh backups29/30 and configuration recovery copies retained. Cleared a transient GRUB boot-status failure without recreating environment/installing GRUB. Recovered recurring Exchange RPC/Store access through HM-only restart; MAPI succeeds,8messages delivered,queues empty. [Execution and rollback](maintenance/2026-11-14-ram-resize.md).

- Completed read-only RAM sizing audit of all11ESXi VMs plus OCI EDGE, with guest memory/process/heap counters, Windows since-boot commit peaks and one hour ESXi history. Proposed40GiB assigned reduction across APP01,DC01,DC02 and conditionally GAME01; no allocation/service/restart changes made. Retain Exchange/security/backup/admin headroom. [Evidence and concrete resize plan](maintenance/2026-11-14-ram-audit.md).

## 12 November 2026 (UTC)

- Cloned ATM10's current world/full installation and tested Async only in network-isolated containers against a pristine baseline. Confirmed two Async workers; startup, save, saved-world reopen and structural region checks pass. Final-three tick median12.569ms baseline vs14.901ms Async: no measured speed benefit. Tests stopped; live process/public routes preserved, saving restored and Async absent from live mods. Offline copies/logs retained (~24GiB); SSD64/31/31 unchanged. [Test method, results and limits](maintenance/2026-11-12-async-clone-test.md).

## 11 November 2026 (UTC)

- Diagnosed reported Minecraft lag using live TPS, VM/host/storage/network checks and two bounded local Java profiles. ATM10 has intermittent2?4second stalls and near-budget overworld tick work; mobs, Builder quarry and Exchanger operations are observed contributors. BRC idle; no gameplay edits/restart. Profiles retained root-only. [Findings, limitations and controlled next comparison](maintenance/2026-11-11-minecraft-lag.md).

## 10 November 2026 (UTC)

- Completed BRC public TCP25566 forwarding and verified Minecraft26.3/protocol777 through129.213.59.247. Join **brc.skygridlab.com**. Recovered EDGE administration through Oracle managed SSH; created/tested source-restricted skygrid-admin SSH/sudo login and saved protected UTIL01 connection helper/records. Temporary recovery sessions deleted and keys removed from opc/ubuntu. Existing ATM10/public25565, container start times and games/git/mail HTTPS preserved. [Completed route, access instructions and rollback](maintenance/2026-11-10-brc-1-27.md).

- Applied and publicly verified BRC Cloudflare A/SRV, added dedicated OCI stateful TCP25566 ingress, and installed persistent scoped APP01 transit without changing existing containers. EDGE forwarding remains pending because Run Command lacks sudo and browser control became disabled during managed-SSH recovery preparation. Generated protected UTIL01 administrator key at user request; no new EDGE account/key installation yet. Bastion plugin enabled; service/session not created. Public25565 reachable,25566 still blocked. [Partial progress and exact resume order](maintenance/2026-11-10-brc-1-27.md).

- Added LAN **brc.skygridlab.com** A/SRV records for BRC server6/port25566 and set its Pelican display alias. Both DCs answer correctly, AD replication has zero failures, and hostname-based Minecraft26.3 status passes. Public forwarding/DNS remain unapplied because EDGE/OCI administrative access and a usable Cloudflare API credential are unavailable; browser access is disabled. Staged public DNS payload and asked user to restore management access. [Verified LAN name and pending public route](maintenance/2026-11-10-brc-1-27.md).

- Created and started **BRC 1-27**, separate vanilla Java26.3 server6 on GAME01/port25566 after explicit EULA acceptance. Official jar hash and Java25 verified;4GiB panel RAM,2-core CPU quota,20,000MiB disk limit. Fresh-world startup/LAN handshake and first127,437,091byte backup20 pass; daily03:20NewYork/6-backup rotation configured. ATM10 unchanged. Public25566 forwarding remains unavailable pending EDGE admin path; SSD64/31/31 unchanged. [Deployment and access limit](maintenance/2026-11-10-brc-1-27.md).

## 9 November 2026 (UTC)

- Updated Pelican to1.0.0-rc.2 with backup/email/plugin settings preserved; installed46 Linux userspace package updates, Defender definitions on five Windows hosts, EX01 UCMA KB3175339/Cloudflared2026.10.7, and ChatGPT01 Python3.15.2. Validated unchanged container processes, AD replication, MAPI/empty queue, CA, Minecraft and seven Wazuh agents. Recovered SEC01 initramfs sync failure with one targeted configure retry and boot-archive validation; no reboot. Recorded pending kernels/Tools and application updates, inaccessible EDGE/V28CM02, unsupported lifecycle paths and corrected monitoring probe. SSD counters64/31/31 stable during session, higher than5Nov. [Sweep, evidence, rollback and remaining order](maintenance/2026-11-09-domain-patch-sweep.md).

- Enabled Pelican SMTP with required, verified STARTTLS to active EX01 and manual/scheduled backup-result emails for the ATM10 owner. Changed existing schedule to daily03:00America/New_York, save-all flush then20seconds to native backup, retaining6total and preserving locked backups. Real backup19 succeeded (7,148,975,919bytes), oldest unlocked12/file pruned, locked13/17 retained, game stayed online. Recovered recurring Exchange Store/RPC delivery failure with Health Manager-only stop/start; MAPI Success and actual backup email DELIVER-confirmed. Permanent reboot-based RPC activation remains pending. [Configuration, validation and rollback](maintenance/2026-11-09-pelican-backups-email.md).

## 5 November 2026 (UTC)

- Expanded testing to ESXI01/all10 running VMs:615 bounded TCP probes, authenticated configuration audits, container-to-management reachability, SMB/LDAP/DNS/TLS and standard-user authorization checks. Confirmed management reachability from Nextcloud/Minecraft containers, ESXi7 past general support, legacy TLS on DC LDAPS/UTIL01 WinRM and credential/logging hardening gaps. Temporary ordinary user denied4 admin shares/4 remote shells/ESXi; both DCs rejected direct unsigned NTLM LDAP. Wazuh52 test-account events, including19 level8. Test account disabled onbothDCs; no test SMB sessions; encrypted vault record retained after automatic deletion review blocked it. SSD now27/24/1 (one new read vs prior sample), stable repeat. Apps/game remain online; no host/service settings patched. [Evidence, limits and next order](maintenance/2026-11-05-network-host-assessment.md).

- Ran the user-scoped unauthenticated public SkyGrid attack simulation: forced public-DNS HTTPS paths after detecting internal split DNS, 42 bounded requests plus selected EDGE ports/TLS/SMTP checks. No tested auth bypass or secret-file leak; confirmed mail Cloudflare endpoint accepts TLS1.0/1.1. Wazuh captured three public-pass GAME01 probe alerts, including level6 XSS-pattern detection. EDGE/app coverage and external notification remain unverified; SSH reachable from test source, allowlist scope unknown. No production configuration changes. [Evidence, limits and priorities](maintenance/2026-11-05-public-attack-simulation.md).

- Recovered GAME01 Minecraft to user-selected official ATM10 8.5: replaced mixed569-JAR active set with verified official468, preserving all original mods and stopped world/config recovery archive. Fixed obsolete Ars Polymorphia crash and panel-stop restart loop; cleaned stale quest definitions with prior copy retained. Two starts/status handshakes and normal all-dimension save/stop (exit0) passed. Corrected pack metadata and tested/deployed updater preservation/launcher repair. Clients require8.5. Physical-storage incident remains open. [Evidence and rollback](maintenance/2026-11-05-minecraft-modpack-recovery.md).

## 4 November 2026 (UTC)

- Read-only validation of all five SSDs: failure counters unchanged across 03:00?16:10 UTC. Correlated real AHCI reset/read-failure records for APP01 and a separate write-timeout/abort on another extent. Qualified earlier wear-score interpretation: direct vendor-ID verification remains pending; exact root component not isolated. Prepared a serial-checked/unmounted-only Linux SMART collector and optional one-drive short-test procedure; syntax checked, not executed on hardware. No cleanup, erase, firmware/driver change or outage. [Evidence and next diagnostic](maintenance/2026-11-04-drive-diagnostics.md).

- Restored APP01 on kernel 7.0.0-42 after boot-time fsck corrected journal/filesystem errors; eight containers, Nextcloud/database/LDAP/transit/public routes verified. GAME01 already on42; services and Minecraft1.21.1 status pass, no restart. Independent encrypted preboot recovery copy on V28CM02 passed all six ciphertext/plaintext hashes and archive-path checks. SSD fault persists: one new read failure, now26/23/1, stable final sample. No new packages, fallback removal or finding suppression; Wazuh unchanged23,952/884 Critical/7,011 High. [Evidence and next order](maintenance/2026-11-04-app01-game01-recovery.md).

## 3 November 2026

- APP01 booted42 but suffered two sda target-read failures, ext4 journal abort/read-only protection. SSD ...1EH now25 failed commands/22 reads/1 write (was23/20/1). APP01 shut down normally through OS; ESXi confirms PoweredOff, event4Nov00:22:34UTC. No forced power-off, mounted fsck, writable remount or data/image deletion. Public Git/drive/games/security502; APP01 auth/remote unavailable. Mail MAPI/queues pass; SEC01 central services active but public transit unavailable. Preboot application archive/SQL and runtime metadata hash-verified on SEC01 and ChatGPT01, same ESXi hardware domain; V28CM02 offline, user asked for independent destination. Offline storage/filesystem recovery is required for APP01; kernel batch not accepted complete. UTIL01 PostgreSQL batch remains verified:26 more findings cleared, evening cumulative54, last snapshot23,952 total/884 Critical/7,011 High. [Recovery incident](maintenance/2026-11-03-app01-kernel-activation.md).

- UTIL01 PostgreSQL 15.18 ?15.19-5 installed, actual SQL/new boot verified. Original Veeam services/schedules restored; fresh encrypted configuration backup and inventory rescan succeed. Logical/config backups and stopped-cluster archive hash-verified on UTIL01/ChatGPT01 (same ESXi domain). All seven agents Active; mail/bridge/monitoring/public checks pass. Wazuh: 26 more findings cleared (17 High /6 Medium /3 Low); total23,952, Critical884 /High7,011. Evening cumulative54 cleared, zero added. Fresh Ubuntu metadata offers no newer configured kernel; APP01 remains38 with42 installed pending activation. [Evidence](maintenance/2026-11-03-postgresql-security.md).

- Installed UTIL01 Python 3.15.2/.NET 8.0.33 and Tools 12.5.4 on DC02/DC01/UTIL01 serially; graceful restarts verified. Refreshed Wazuh: 23,978 total, 884 Critical /7,028 High; 28 findings cleared (18 High /9 Medium /1 Low), Critical unchanged. All seven agents Active; directory diagnostics/replication, monitoring, public routes, Exchange MAPI/queues and Veeam rescan pass. Existing SMTP listener restored after boot by refreshing IP Helper once WireGuard was ready; no routing changes. Wazuh slow stop recovered with normal start. Same-domain targeted rollback copies retained. Next: Veeam/PostgreSQL configuration/database backup and applicability batch, separate EX01/Exchange licensed path, Linux vendor-fix/pending activation and coverage work. User's SSD exception supersedes older blanket holds. [Deployment evidence](maintenance/2026-11-03-service-patches-deployed.md).

- Under the user's explicit SSD-risk exception, installed UTIL01 Python 3.15.2 and .NET 8.0.33; validation/dependent monitoring passed, no reboot. Fresh Wazuh confirms 16 findings cleared (9 High, 6 Medium, 1 Low). Protected targeted rollback copies hash-verified on UTIL01/ChatGPT01, sharing ESXi storage. [Deployment evidence](maintenance/2026-11-03-service-patches-deployed.md).

- Enabled SEC01/Wazuh-manager vulnerability self-scanning and verified 3,145 persistent findings (103 Critical), expanding totals to 884 Critical /7,046 High /24,006 findings. Backed up configuration, validated it and gracefully restarted manager service only; remote agents, indexer/dashboard and public route remain healthy. Agent 000 IT Hygiene package indexing is still unresolved. No package installation/host reboot or scanner suppression; [coverage evidence and rollback](maintenance/2026-11-03-sec01-self-scan.md). Storage/independent-recovery gates remain open.

- Resumed service-remediation readiness: live index 781 Critical /6,173 High /20,891 total findings; 97.4% of total are kernel-image detections. Fixed Veeam's verified ESXi certificate mismatch with the supported same-host connection refresh; fresh inventory/host rescan passed. Staged signature/hash-verified Python 3.15.2 and .NET 8.0.33 upgrade/rollback media. No new packages/reboots; storage and independent-recovery gates remain. User confirmed Exchange 2019 licensing only. Published [3?8 November execution order, evidence and blockers](maintenance/2026-11-03-service-patching.md) and public installer manifest; no scanner suppression or inventory falsification.

- Restored Exchange mailbox access and delivered all four original queued messages (DELIVER records, zero queues, MAPI and Test-Mailflow Success). EX01 matches Microsoft's KB5126655/RPC issue. Backed up the RPC setting, staged DWORD EpmapSavedContextCap=65536, and gracefully restarted Health Manager only; Store/Transport stayed running. No reboot/database repair. The vendor-required reboot and long-term mitigation validation remain pending storage/recovery readiness; [evidence, rollback and remaining activation](incidents/2026-11-03-mailbox-connectivity.md).

- Post-certificate checks found a separate mailbox-delivery incident: four queued messages, production database Mounted=true but MAPI connectivity failing, required services/worker running. Public/transport certificate identity remains unchanged. No database or Exchange recovery mutation was attempted; [incident and recovery boundary](incidents/2026-11-03-mailbox-connectivity.md) records the unresolved state.

- Completed the authorized domain TLS rollout begun on 1 November: private-CA RDP/WinRM certificates and tested automatic renewal on UTIL01/DC01/DC02/EX01, plus DC LDAP/GC TLS. Published domain trust/internal CA DNS and updated application/container LDAP trust without weakening verification. Authenticated Gitea API access for an LDAP-linked account and Nextcloud LDAP tests passed; public site certificates and Exchange bindings were retained. EX01 uses a native-CSR renewal service after PFX-import/new-task errors; its real renewal passed. No server reboot or package update. See [deployment, evidence and rollback](maintenance/2026-11-03-domain-certificates.md).
- Saved a consistent updated encrypted issuer snapshot on V28CM02; hash, decryption and required archive contents passed there. Root-key recovery/public-key matching passed previously; full isolated CA restore/portable recovery remain open. SSD counters stayed 23/20/1 and the patch/reboot hold remains.

## 1 November 2026

- Classified the new SSD write failure from the current vmkernel log: 1 November 19:19:33 UTC, command 0x2a, sense 0x4/0x44/0x0 (Hardware Error / Internal Target Failure). Root component and permanent data loss remain unestablished. Also found an older read error on the SSD ending 00CQ; all four extent counters are recorded in the [rollout evidence](maintenance/2026-11-01-kernel-rollout.md). ESXi SSH stayed off. Workload protection and shared-storage diagnosis/replacement now take priority over further patching.

- Continued GAME01/APP01 kernel maintenance under the user's explicit off-host-backup exception. GAME01 booted 7.0.0-42.42 and passed game/service checks (pre-stop save completion unconfirmed). APP01 installed the kernel but its reboot guard stopped on SSD serial PHYM816201EH1P9DGN increasing from 22/20/0 to **23 failed commands /20 failed reads /one failed write operation**. APP01 applications were restored and verified on kernel 7.0.0-38; Git/drive/Wazuh/mail routes responded. Further patching and kernel cleanup stopped for storage investigation/protection/replacement planning. Wazuh refreshed to 1,381 Critical package findings with installed/retained kernel detections; no blanket closure claimed. No forced VM shutdown or simultaneous reboot. See [rollout and shutdown limitations](maintenance/2026-11-01-kernel-rollout.md).

- Resumed authorized patching on 1 November afternoon: UTIL01 Node 24.22.0 ? 24.22.1 installed and fresh administration processes verified, with its Wazuh Node finding closed. TWITCH01 installed/booted 7.0.0-42; both miners, agents/tools and HTTP checks passed. Removed only obsolete linux-image-6.8.0-147-generic after boot validation; kept running 7.0.0-42 and known-working 7.0.0-38 fallback. Refreshed Critical package findings: 1,313 ? 1,135 (301 baseline entries closed, 123 new-kernel entries added). Canonical examples confirm residual kernel CVEs still vulnerable/work in progress; no blanket kernel-CVE resolution claimed. Encrypted targeted Node/TWITCH01 backups passed off-host decryption/content checks on V28CM02. GAME01/APP01 require usable off-host recovery: Veeam repository shares DATASTORE across the four SSDs and external G: is unavailable. Exchange/Veeam package changes remain separate validated batches. SSD counters unchanged at 22/20, dependent routes and mail bridge healthy. See [resumed maintenance evidence](maintenance/2026-11-01-vulnerability-resume.md).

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
