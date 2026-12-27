# Architecture and access

[Home](../README.md) · [Services](services.md) · [Operations](operations.md)

Last reconciled 27 December 2026 UTC. The diagram shows logical routes. The gateway and public services are outside the ESXi guest count.

```mermaid
flowchart TD
  Client[Internet clients] --> Edge[Oracle EDGE01]
  Client --> CF[Cloudflare Tunnel]
  CF --> EX[EX01 mail and Autodiscover]
  Edge -->|Private tunnel| APP[APP01 application transit]
  APP --> SEC[SEC01 Wazuh]
  APP --> GAME[GAME01 Minecraft]
  Edge -->|SMTP| UTIL[UTIL01 bridge]
  UTIL -->|SMTP| EX
  subgraph Host[ESXI01 on RAID 5]
    APP
    SEC
    GAME
    UTIL
    EX
    AD[DC01 and DC02]
    PKI[CA01 and offline ROOTCA01]
    TW[TWITCH01]
    CTRL[ChatGPT01]
  end
```

## Inventory

The LAN uses 192.168.1.0/24. Verify DHCP leases and MAC addresses before changing DNS or routes.

| System | Last observed LAN address | Role |
| --- | --- | --- |
| ESXI01 | .137 | Standalone hypervisor with direct management |
| ChatGPT01 | .149 | Scheduled controller and live inventory |
| DC01 and DC02 | .150 and .151 | Active Directory and authoritative internal DNS |
| UTIL01 | .154 | SMB, Veeam, monitoring and SMTP bridge |
| APP01 | .155 | Files, Git, authentication and private transit |
| GAME01 | .157 | Pelican, Wings and two Minecraft servers |
| SEC01 | .158 | Wazuh manager, indexer and dashboard |
| EX01 | .214 via DHCP | Sole active Exchange server |
| CA01 | .219 via DHCP | Issuer and private certificate services |
| TWITCH01 | .35 | Two miners and maintenance service |
| ROOTCA01 | Disconnected | Offline root CA |

## Storage

A MegaRAID SAS 9341-8i presents a four-drive RAID 5 volume to ESXi. The boot SSD is separate. UTIL01 has four virtual disks on the VMFS datastore.

| Disk | Size | SCSI | Purpose |
| --- | ---: | --- | --- |
| C: | 120 GiB | 0:0 | Windows |
| D: | 180 GiB | 0:1 | Restored data and rollback copy |
| E: | 2 TiB | 0:2 | Active Share Drive |
| F: | 2 TiB | 0:3 | BACKUP, excluded from UTIL01 snapshots and backups |

Thin provisioning allocates storage as data grows. Track VMFS space alongside free space in Windows. The RAID controller masks individual member counters. See the [storage report](maintenance/2026-12-26-util-share-disk-and-nightly-backups.md).

## Routes and retirement

The Exchange connector handles mail HTTPS independently of EDGE. The SMTP bridge listens on UTIL01 at `10.90.0.2:2526` and forwards to `192.168.1.214:25`. Confirm both DCs agree on mail and Autodiscover before changing any route. Two additional internal aliases were last seen at .152 and need dependency review.



- VCSA01 at `.135` and its public route did not answer during the 20 October live audit.
- SKYGRID-EX02 at `.153` is retired from mail flow; recovery data is preserved and its remaining Exchange object must be removed only through supported Exchange procedures.
- Colibri AI is retired from APP01 and its public DNS/service route is no longer part of the active service set.
- VBR01 and historical multi-host vSphere references remain in older scripts, but current backup protection must not be inferred from those files.

## Access model

- EDGE publishes selected services over the private tunnel. Wazuh uses APP01 transit and retains its own authentication.
- Internal DNS names may resolve to private addresses that are usable only on the management LAN or an approved private connection.
- APP01, GAME01 and TWITCH01 use key-only SSH and deny root login.
- Windows servers use domain authentication, NLA, SMB signing and the security baseline recorded in [security-hardening.md](security-hardening.md).
- Never reuse old certificate pins or private keys from historical migration artifacts.
