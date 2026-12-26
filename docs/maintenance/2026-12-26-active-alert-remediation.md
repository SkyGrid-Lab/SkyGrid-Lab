# Active-alert investigation and repairs — 26 December 2026

Verified from ChatGPT01 at 16:05–16:06 UTC. The owner's screenshot contained ten alerts. The authenticated monitoring response now contains six; the four resolved conditions were BRC's stopped container and unavailable port, TWITCH's failed maintenance service, and SEC's failed network startup check. Remaining alerts are retained.

## Verified repairs

- **BRC 1-27:** Its container exited cleanly during the migration on December24; there was no OOM or startup crash. The original world, server JAR, accepted EULA and port25566 configuration were present. Started this exact existing server through Wings' normal power API. Current log reports Minecraft26.3 and successful world startup. A Minecraft status handshake on25566 returned26.3; the modded server on25565 independently returned1.21.1. No world, modpack, allocation or firewall change.
- **SEC01:** The guest was already routable at192.168.1.158 with the expected NIC and default route. A normal start of systemd-networkd-wait-online.service succeeded, Result=success/ExecMainStatus=0. No failed units remained and wazuh-manager/indexer/dashboard were active. No network configuration was changed.
- **TWITCH01:** The owner explicitly approved repairing its restored NIC mapping and restarting maintenance. Its only Ethernet interface has MAC00:0c:29:ba:5b:b5; the netplan selector still named00:0c:29:d6:d6:29. Changed only that selector, retaining192.168.1.35/24, gateway192.168.1.1 and DC DNS. Netplan generation/application, address/default-route checks and both DC TCP636 checks passed. Both miner containers remained healthy without restart and HTTP8080/8081 returned200. Maintenance is active/listening on8090; no failed units remain. Both public Twitch names pass TLS and return the expected authentication-required401. Full authenticated browser workflows were not tested.
- **Storage alert:** Reworded the permanent incident to “Pre-RAID SSD fault remains open; current RAID member health is unverified.” Kept its critical severity and existing recent-event timestamp comparison. Added lsi_mr3 and the verified new RAID logical-device identifier to the error matcher. This is an accuracy/coverage improvement, not closure of the SSD incident.
- **Live Network view:** The collector now reports TWITCH's restored LAN address. Corrected its configured-port catalog from the inaccurate5000/5001 to the observed8080/8081/8090.

## Remaining alerts and concrete blockers

| Alert | Verified finding / next requirement |
|---|---|
| EX01: no recent report | Still isolated pending a working existing administrator credential and the previously approved internal-address recovery. The owner is away and cannot enter the prepared local prompt. No password reset, public DNS or mail-flow change. |
| Starlink telemetry | The live monitoring API still reports telemetry unreachable. This is dish telemetry coverage, not proof that the Spectrum internet connection is down. |
| ESXI01 physical storage | Earlier same-day logical RAID/boot counters were stable without failed reads/writes. The affected Intel SSD's prior incident remains unresolved because physical RAID member health/events are not exposed by current tooling. Keep recovery sources and arrange controller/member assessment. |
| CA01 certbot | The isolated guest's renewal attempts fail for skygrid-pki-pilot; its inspected leaf remains valid until January19. Restore verified issuer connectivity and test renewal rather than clearing the failed state. |
| CA01 wait-online | Expected networking failure while the virtual NIC remains deliberately disconnected. The approved temporary .177 cutover still needs router DHCP allocation confirmation. Issuer loopback health previously passed; this does not establish LAN issuance or revocation availability. |
| UTIL01 nightly backup | The nightly Veeam schedule is disabled and its eight listed VM objects refer to pre-import identities. Both configured repositories are on UTIL's D:; only60,829,224,960bytes were free. Do not enable/start this stale job. Review exact current VM objects, an independent destination, available capacity and retention first. |

SaveDaWorld on V28 was online/Healthy with587,577,950,208bytes free (about547GiB). Existing selected recovery sets and original sources are preserved. Their existence does not make the nightly-job warning false or establish new post-restore protection.

## Evidence, rollback and operational handoff

- TWITCH's successful root-only backup/receipt: /var/backups/skygrid-twitch-network-20261226T160434Z. Original netplan SHA256666f56e3ae70a44484b4a9928a81bd090ec4094cbd8dd85ef81e54e9c6a7af39; resulting63bb1169f240859db61665402a66097a4c5d21d78420a38af4c4498fce1a5541. A first strict immediate service-port probe triggered rollback; a read-only follow-up established a listener-startup race, and the bounded readiness check then passed. Both original and successful receipts were retained.
- Observer original: C:\Program Files\SkyGridPushObserver\source\host_observer.py.before-20261226. New SHA256AFBB6F6DB1587CE9EB666C7838FB81BA1DBA22A5CF7A2B029B1F824ECFA9BD8B. Parsed before atomic replacement; an actual observer run published the revised incident and removed the resolved alerts.
- Local sanitized evidence: resume-20261224/alert-live-audit-20261226.json, alert-live-audit2-20261226.json, fix-sec-wait-20261226.json, minecraft-status-20261226.json and verified-alerts-20261226.json. Selected receipts copied into the current protected handoff evidence folder.
- Preserved the original live collector before correcting its port catalog. The next scheduled inventory refresh carries the corrected metadata.
- Updated the sole scheduled controller's prompt with verified repairs, owner approval and remaining gates; preserved its previous prompt. Production repairs held the existing controller lock. No second controller, VM/host reboot, new backup/import, destructive storage operation, trust bypass or credential export.
- The separate UTIL certificate-binding query still awaits Desktop Commander Run review; it was not retried through another route. EX01 access and CA DHCP confirmation remain blockers.
