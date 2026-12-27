# Controller handoff

Updated 27 December 2026 UTC • [Current state](current-state.md) · [Operations](../operations.md)

1. Confirm ChatGPT01 holds the active controller role. Inspect the transition receipt, last result, scheduled task and lock under `C:\ProgramData\SkyGrid\Recovery\ControlHandoff-20261226`. V28CM02 is the previous controller. Keep its schedule paused.
2. Check the existing 30-minute interactive task before beginning maintenance. Coordinate exclusive changes through the controller lock. Keep the designated Windows user logged in for scheduled checks.
3. Verify the [inventory](../architecture.md), both DCs, Exchange, CA01 and the original share path. ROOTCA01 should be off. The earlier import and isolation steps are historical.
4. Check the active Veeam session and current restore points on UTIL01 F: before starting any backup. Keep independent recovery copies intact. Follow the [backup report](../maintenance/2026-12-26-util-share-disk-and-nightly-backups.md).
5. Check RAID member health, DHCP reservations, two old EX01 aliases and monitoring gaps. Record verified changes in the [change log](../changes.md). Use the approved credential store on the controlling machine.


<details>
<summary>Earlier records and procedures, retained for reference</summary>

### Exchange and CA restored — 26 December 2026 21:54 UTC

EX01 now uses verified router DHCP192.168.1.214; CA01 uses192.168.1.219. Original NICs are connected/startConnected=true. The owner approved EX01's UAC helper; existing DOMAINADMIN now works normally with full guest privileges. No password reset/new credential export. Do not apply the older .177/.178 proposals over this working recovery; permanent gateway reservations still need verification.

Private DNS, UTIL's existing SMTP bridge and EX01's narrow monitoring-source rule were repaired. Both DCs agree on the updated names. Exchange Transport is running, mailbox database mounted, MAPI passed, queue empty; public OWA reaches sign-in, Autodiscover correctly requests authentication, and bridge STARTTLS validates the current mail certificate through12March2027. EX01 reports fresh metrics. No message was sent or user mailbox read.

CA issuer TLS/health passed. Corrected its stale self-hosts override, preserving rollback; normal wait-online/certbot runs succeeded and pilot certificate renewed through25January2027. No failed CA units remain. EX01's active managed leaf through18January now passes online chain/revocation validation. Expired superseded leaves retained.

Three active dashboard alerts remain: Starlink telemetry, unresolved physical SSD assessment, and no recent nightly Veeam success. Veeam remains disabled with last success20December and only60.8GB free at its local destination; current scope/references and independent destination still need review. All three shelf sensors report offline despite a fresh collector. Gateway pin differs and strict TLS fails, so reservations/UniFi telemetry remain blocked on trusted administration. Sites version50 fixes misleading backup wording. The sole scheduled controller was re-enabled with current-state/read-only gates; disruptive work remains held. [Full evidence and rollback](../maintenance/2026-12-26-exchange-and-ca-recovery.md).

### Active-alert repairs verified — 26 December 2026 16:06 UTC

Ten screenshot alerts reduced to six in a fresh authenticated response. Started the existing BRC1-27 through Wings; its original world loaded and Minecraft status25566 returns26.3 (modded25565 also responds). SEC01's normal wait-online retry passed; Wazuh services active/no failed units. With the owner's explicit approval, repaired TWITCH01's stale netplan MAC selector while retaining.35, gateway and DC DNS. Both miners healthy/HTTP200, maintenance active on8090, no failed units; public routes correctly require authentication. Root-only original network configuration and receipts preserved.

The ESXi incident remains critical but now accurately describes the open pre-RAID SSD fault and unverified physical member health; matcher includes the new controller. Live Network collector port catalog corrected to8080/8081/8090. Fresh observer output confirms the four resolved conditions are gone. No timestamp-comparison bug was found or changed.

Remaining six alerts: EX01 missing report, Starlink telemetry, unresolved physical SSD assessment, CA01 certbot/wait-online, and no recent nightly backup. Veeam job is disabled, still lists pre-import VM identities, and targets UTIL D: with only60.8GB free. SaveDaWorld is online with587.6GB free; existing recovery sources preserved. Do not enable/start the stale job. EX01 credential and CA DHCP allocation remain blocked; held UTIL certificate query still awaits review. Sole-controller prompt updated. [Evidence, remaining work and rollback](../maintenance/2026-12-26-active-alert-remediation.md).

## SkyGrid controller handoff

Prepared 26 December 2026 on V28CM02. This is the operational handoff for ChatGPT01. Read the controller-transition receipt before any changes. The canonical repository is `SkyGrid-Lab/SkyGrid-Lab` on GitHub. Read `AGENTS.md`, `docs/handoff/current-state.md`, `docs/handoff/takeover-checklist.md`, `docs/services.md`, `docs/operations.md` and the latest `docs/changes.md` first. The local V28 folder was a reference snapshot, not a Git checkout.

### Transfer evidence

At 14:44 UTC, the ChatGPT01 local Codex acceptance session passed strict ESXi TLS, RAID5 identity, all 11 VM identities, and privileged CA01 guest access. V28CM02's local continuation schedule was paused and its controller guard changed. ChatGPT01 registered `SkyGrid-Controller-ChatGPT01` with 30-minute repetition and single-instance protection. The first scheduled run was observed running. The task uses the current interactive user and requires that user to remain logged on. Check the latest task result and `controller-run-receipt.json` before relying on subsequent runs. The source schedule API was inaccessible, so its local status was changed and verified directly. The old ChatGPT01 automation remains paused. No credentials were transferred.

The first scheduled run exited successfully after its agent mistook the launcher’s own lock for a competing controller. It made no production changes. The launcher now supplies its parent PID and a launch marker, and the prompt directs the child to recognize the existing lock. Check the latest run receipt and result for actual progress.

The second run also made no production changes. It confirmed the vault has no EX01 record and identified a possible UTIL01 SMTP bridge dependency on EX01’s original address. Verify the live bridge target read-only before moving EX01. Keep mail flow unchanged without separate authorization. CA01 has verified privileged access and can be handled independently after the approved address and rollback checks. The scheduled task is ready for its next run.

The third run also made no production changes. CA01’s live NIC matches ESXi at `00:0c:29:70:71:dc`, while its historical DHCP reservation names a different MAC. Its live netplan uses DHCP, `step-ca` was inactive and nginx active. The approved `.177` had no observed ARP owner or PTR. The reviewed static-address reference needs adaptation after a fresh unique-interface and route check, with a root-only rollback and validation. UTIL01’s live SMTP proxy maps `10.90.0.2:2526` to `192.168.1.152:25`, so EX01 requires an explicit mail-flow decision before moving. AD replication and time checks passed. UTIL01 monitoring returned local HTTPS 200 and timed out remotely. TWITCH01’s guest reported only a Docker address, and its expected LAN IP did not answer ARP. See the third-run blocker receipt in the local evidence folder.

### Ownership and acceptance

- ChatGPT01 is the intended sole controller. Verify the local hostname is CHATGPT01 and the local account can use `C:\ProgramData\SkyGrid\CredentialVault\Get-SkyGridCredential.ps1 -Name <record>` in memory. Never display, export, copy or log passwords, keys, tokens, decrypted archives or credential records. DPAPI records are bound to their original account and machine.
- The original ChatGPT01 vault includes CA01, DOMAINADMIN and ESXI01. On this machine the three records were successfully opened without displaying secrets. A strict-TLS ESXi connection and read-only CA01 guest privilege probe succeeded. Revalidate before using them. GitHub access and Codex CLI ChatGPT sign-in were verified on ChatGPT01.
- V28CM02 was the sole active recovery controller. Its independent backup is complete for the selected scope. The old ChatGPT01 automation was paused. Check the new transition receipt and scheduler status. Never run two controllers or reactivate historical automation with its old prompt. If ownership is ambiguous, stop writes and reconcile.
- The restored ChatGPT01 VM is `[DataStore] ChatGPT01-Recovery-20261226/ChatGPT01-Recovery-20261226.vmx`, with MAC `00:0c:29:37:24:20` and observed IP `192.168.1.149`. Original partial VM was retained powered off and disconnected. Verify identity and current network before changes. Preserve both and all source files.
- A bounded local Codex CLI session may accept the handoff. For recurring operation, establish a supported local continuation schedule in the accepted ChatGPT01 thread, or record that monitoring is manual. Do not claim a recurring scheduler exists until verified on this host.

### Recovery completed and evidence

- The owner moved the four data SSDs to the LSI MegaRAID 9341-8i and created RAID5. ESXi sees `DataStore`, device `naa.600605b00b778aa032c1f14a0c19d38b`, VMFS UUID `6b2f367a-a5803aa6-e7d8-b04f130cfbbe`. The separate Samsung boot disk remains separate. Verify the current controller and datastore read-only.
- Eleven of eleven selected VM imports completed with verified receipts. Import completion alone does not establish application recovery. ROOTCA01 is intentionally powered off and disconnected. The original source packages and partial imports remain preserved.
- DC01 and DC02 are running. AD replication previously passed. Recheck replication, DNS and time on both after any identity or DNS change.
- UTIL01 is running with a new 180 GiB data disk containing the selected 171 files, 132,321,347,485 bytes. The full historical 2 TB disk was deliberately excluded. The 297/297 DACL readbacks passed, 32 inherited anchors were protected, and temporary-share cleanup was verified. The encrypted rollback snapshot is `UTIL01-acl-repair-before-20261226-135451.cms` on V28 F:. Local Veeam queried one job and two repositories, and local monitoring HTTPS returned 200. Remote monitoring from V28 timed out under the existing allowlist. Check from an authorized network and validate application logs, services and backup jobs without changing schedules.
- APP01, GAME01 and SEC01 were connected with their expected MACs and public HTTPS routes responded. Validate authenticated application functions and logs. TWITCH01 is powered on but its expected LAN address remains unconfirmed. Diagnose with its existing authorized SSH/vault method and check services. Do not equate a public login page with full application health.
- EX01 and CA01 are powered on with NICs disconnected as of the last V28 check. Their original IPs `.152` and `.176` conflicted with other MACs on the current LAN. The owner approved temporary EX01 `192.168.1.178` and CA01 `192.168.1.177` plus matching internal DNS updates. No address changes had been made at the last receipt. Public DNS and mail flow must remain unchanged.
- The owner approved sequential graceful shutdown and hardware version 18 / Server 2022 guest ID for DC02, DC01 and EX01 after recovery validation. No hardware upgrades were performed. UTIL01 runs Server 2025 and the host has no exact Server 2025 identifier. Leave its truthful supported generic identifier until the host supports it. Verify actual OS for other guests before changing identifiers.
- ESXi autostart was planned and remains unapplied. Configure after service validation. Sequence DC01 180 s, DC02 120 s, CA01 120 s, UTIL01 180 s, EX01 300 s, APP01 150 s, SEC01 180 s, GAME01 240 s, TWITCH01 90 s. Keep ROOTCA01 off. Include ChatGPT01 only after ownership is reconciled, with a 120 s delay. Verify host settings and retain a before snapshot.

### Next actions

1. Run the read-only handoff probe in this folder on ChatGPT01. Confirm local identity, strict ESXi TLS, RAID datastore identity, VM inventory and CA01 guest access. Verify the new controller receipt and the V28 scheduler is paused. If a check fails, stop and record the specific blocker.
2. For EX01 and CA01, use only existing authorized credentials in the local vault. Inspect guest network settings by matching the ESXi NIC MAC and confirm target IPs have no ARP owner or conflicting DNS/PTR records. Check the original gateway, prefix and DNS. Preserve a rollback of the existing guest network settings. For CA01, the reviewed V28 reference script uses a root-only netplan backup and restores the original file if generation/application fails. For Windows, capture the original adapter configuration before changing it. Connect each NIC only after the intended address is confirmed, and verify the live MAC. Update matching internal A records only, preserve TTL and verify both DC DNS servers. Stop on any ambiguity or conflict.
3. Validate EX01 Exchange services, queues, internal and public HTTPS endpoints and relevant event logs. Do not change mail flow or public DNS. Validate CA01 step-ca and nginx, certificate chain and the internal PKI route. Keep ROOTCA01 offline. Verify DC replication and DNS. Check UTIL monitoring from an authorized source, Veeam and selected files, and TWITCH01 network and application services. Record any remaining limitations.
4. When the domain is validated, set the guest IDs and perform the approved hardware upgrades one VM at a time. Before each change capture configuration and verify backups, compatibility, graceful shutdown, successful boot and dependent service health. Recheck AD replication after each DC and Exchange service health after EX01. Stop on failure. Do not force power off.
5. Apply the reviewed autostart sequence only after all planned guests pass. Verify the actual ESXi configuration and preserve the prior configuration for rollback. Complete service and public-route checks. Resume patching only after recovery and storage prerequisites pass.
6. Update canonical handoff, changes and operations documentation with dated verified evidence. Check GitHub and Gitea refs before any deliberate dual push. Gitea authentication was unavailable at the last check, so only GitHub was updated. Record unresolved mirror status. Never commit secrets.

### Evidence locations and reference code

- V28 recovery media `F:\SkyGrid-Recovery-20261224` contains encrypted sources, import and validation receipts, controller transition, UTIL rollback and recovery tools. Preserve it. It is not portable credential storage.
- V28 working folder `C:\ProgramData\SkyGrid\Recovery\ControlHandoff-20261225` holds the reviewed scripts. Copies in the `reference` subfolder here are for inspection. Their V28 hostname and F: guards intentionally prevent direct execution on ChatGPT01. Adapt only after verifying the current target, using the local vault and a new local receipt path. Never remove safety checks to make a script run.
- `restore-guest-id-approval.json` records the approved upgrade scope. `restore-temporary-network-20261226-135406.json` records the failed domain-credential attempt before any network changes. `restore-util-acl-repair-20261226-135451.json` records verified ACL repair. `restore-import-*.json` and `restore-eta-live.json` in the V28 working folder record import progress and completion. Retrieve receipts read-only when needed.
- The known storage incident remains open. The affected SSD serial `PHYM816201EH1P9DGN` previously had 63 failed commands and 29 failed reads after the original baseline 22/20. RAID masks physical counters. Monitor controller health, preserve backups and plan replacement if errors rise. Do not treat RAID as a backup.
- Preserve the older UTIL repository history, detached TWITCH disk, all source packages and partials. The selected current restore does not cover all historical data. No full domain application validation or vulnerability-free claim has been made.

### Stop conditions and rollback

Do not start another backup, import or retry loop. Do not delete or rebuild VMs, datastores or recovery media, force power-off, rotate credentials, change public DNS or mail flow, or enable retired EX02. Do not alter the independent EDGE alerting or broaden firewall allowlists without authorization. If an action fails, preserve its receipt and restore only the exact recorded pre-change configuration after checking dependencies. Escalate decisions that exceed the recorded approvals.


</details>
