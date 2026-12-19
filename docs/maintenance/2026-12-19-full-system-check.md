# SkyGrid system check — December 19, 2026

The check ran from 12:20 to 12:28 p.m. Eastern. All five dashboard groups reported healthy. Native checks confirmed directory, mail, game and application services. The affected ESXi storage path, the age of the VM backups, and the internal certificate renewal are the main issues.

## Items requiring attention

| Priority | Finding | Current evidence |
| --- | --- | --- |
| Urgent | Recurring ESXi storage errors | Intel SSD/path `PHYM816201EH1P9DGN` recorded **24 failed commands, five failed reads and 17 failed writes** since the 11:39 a.m. Eastern host boot. The first sample after that boot was 23/5/16. The latest matching vmkernel error sampled was 11:50:09 a.m. Eastern, in a burst that included AHCI resets. The counters held at 24/5/17 on the 12:27 p.m. sample. The drive returned SMART **OK**, with 16 raw reallocated sectors and a temperature reading of 30. The drive, cable, power and controller path still need physical diagnosis. |
| Urgent | VM backup gap | Veeam Backup, Mount and PostgreSQL are running. The most recent recorded nightly VM backup succeeded **December 15 at 2:11 a.m. Eastern**, with all eight VM tasks successful. The job is enabled and the next run is scheduled for **December 20 at 2:00 a.m. Eastern**. V28CM02 is offline, there are no recovery SMB sessions, and the scoped transfer account has expired. The newer independent recovery chains are incomplete. |
| Time sensitive | Internal certificate renewal | Live TLS connections verified the two DC LDAPS listeners and four Windows HTTPS management listeners. Their served certificates expire **December 27 at about 8:01 p.m. Eastern**. The issuing CA VM, CA01, is off. ROOTCA01 remains intentionally offline. |
| Service access | Files hostname fails | Both DCs resolve `files.skygridlab.com` to UTIL01, where the HTTPS connection timed out. Public DNS resolves it to EDGE, where the TLS handshake failed. The inspected EDGE config has a route for `drive.skygridlab.com`, which returned HTTP 200 on the Nextcloud status endpoint. APP01's native Nextcloud status reports 34.0.6, maintenance off and no database upgrade required. [Working Nextcloud URL](https://drive.skygridlab.com/) |
| Open remediation | Critical findings remain | Authenticated Wazuh inventory at 12:20 p.m. Eastern counted **163 critical findings across 22 CVEs** and 3,794 high findings. The 19,503 total also includes 5,274 medium, 1,156 low and 9,116 unrated records. All eight enrolled records were active. Linux kernel activation and package presence remain separate evidence. Exchange licensing, the Veeam vendor fix, ESXi support and independent recovery are still open. |

## Platform and workload checks

| System | Observed state |
| --- | --- |
| ESXI01 | Connected on **ESXi 7.0.3 build 24784741**. Nine guests are running with VMware Tools. CA01 and ROOTCA01 are off. Host sample showed about **77% CPU and 113 of 128 GiB RAM** in use. VMFS was accessible with about **5,166 GiB free**. The VM query returned no snapshots or disks needing consolidation. The snapshot describes one moment of utilization. |
| DC01 and DC02 | Both on Windows build **20348.6019**. AD DS, DNS, Netlogon and DFSR are running. Both expose SYSVOL and NETLOGON, return LDAP SRV records and show zero consecutive failures for the queried inbound domain replication. Both tested restart indicators are clear. |
| EX01 | Windows **20348.5870** and Exchange executable **15.02.1748.039**. Information Store, Transport and IIS are running. MailboxDatabase01 is mounted and the returned transport queue had zero messages. The public OWA path returned the expected redirect. |
| UTIL01 | Windows **26100.34034**. Monitoring API, Veeam and PostgreSQL are up. The backup volume reports about **726 GiB free**. The local gateway answers on management HTTPS and the EDGE tunnel interface is present. |
| APP01 | Running kernel **7.0.0-48** with the restart flag clear. All eight expected containers are running. Database, access and remote desktop components passed their configured container health checks. Git and auth HTTPS routes responded. |
| GAME01 | Running kernel **7.0.0-48** with the restart flag clear. Wings is running and both Minecraft servers answered over LAN and through EDGE. **ATM10** returned Java 1.21.1 with 6 ms LAN and 254 ms EDGE status responses. **BRC 1-27** returned Java 26.3 with 61 ms LAN and 235 ms EDGE responses. Both were empty at the sample. These are status response timings from the admin workstation. |
| Pelican backups | Today's application backups succeeded. **ATM10** completed at 11:52 a.m. Eastern, 8.56 GB. **BRC 1-27** completed at 11:48 a.m. Eastern, 233 MB. Both are game backup records on the running system. |
| TWITCH01 | Running kernel **7.0.0-48**. Both **2.8.0** miner containers now report healthy after the earlier startup checks. Both public endpoints responded with the expected authentication requirement. |
| SEC01 | Running kernel **6.8.0-155**. Wazuh manager, indexer and dashboard are running, and the authenticated index query succeeded. Restart flag clear. |
| EDGE01 | Running kernel **7.0.0-1016-oracle**. Caddy, Postfix, Rspamd, Redis and the WireGuard unit are active. The push observer timer is active, and the last observed service execution succeeded. Root filesystem is 78% used. |
| Windows protection | Normal mode and real-time protection were confirmed on DC01, DC02, EX01, UTIL01 and ChatGPT01. Definitions were **1.467.75.0**. |
| Public HTTPS | Valid TLS and expected HTTP responses for portal, mail, Git, Pelican, auth, security, both Twitch endpoints and the public Drive endpoint. The earliest certificate expiry in that successful public set is January 29, 2027 UTC. The Files alias failed separately as described above. |

The check used live service queries, status requests and inventory reads. The next recovery checkpoint is a successful nightly VM backup followed by verification of the independent copies. See the ongoing [maintenance report](2026-11-22-comprehensive-patching.md).
