# Current architecture and access

Base topology reconciled: **20 October 2026**; Wazuh access verified **31 October 2026**.

Application HTTPS reaches Oracle EDGE at `129.213.59.247`. EDGE exposes selected services and forwards private traffic across the infrastructure tunnel. Public browser users do not need a client VPN. Administrative routes retain their own authentication requirements.

Mail and Autodiscover HTTPS use the separate Cloudflare connector on EX01. Wazuh at `security.skygridlab.com` uses EDGE Caddy and the scoped APP01 private transit to SEC01 HTTPS443, with the private CA and origin certificate name verified. Public and internal DNS point this hostname to EDGE; Wazuh authentication remains required.

## Active systems

| System | Address | Current role |
| --- | --- | --- |
| SKYGRID-DC01 / DC02 | `192.168.1.150` / `.151` | Active Directory and DNS |
| SKYGRID-EX01 | `192.168.1.152` | Sole active Exchange server |
| SKYGRID-UTIL01 | `192.168.1.154` | File/storage services, monitoring API, administrative automation and service bridges |
| SKYGRID-APP01 | `192.168.1.155` | Files/Git application services and authentication integrations |
| SKYGRID-GAME01 | `192.168.1.157` | Pelican and Minecraft workloads |
| TWITCH01 | `192.168.1.35` | Two Twitch miner instances |
| ESXI01 | `192.168.1.137` | Current standalone hypervisor and direct management interface |
| SKYGRID-SEC01 | `192.168.1.158` | Wazuh manager, indexer and dashboard; only the authenticated dashboard is published through EDGE |
| EDGE01 | public `129.213.59.247` | HTTPS gateway, mail edge and private tunnel endpoint |

## Unavailable, retired or unverified components

- VCSA01 at `.135` and its public route did not answer during the 20 October live audit.
- SKYGRID-EX02 at `.153` is retired from mail flow; recovery data is preserved and its remaining Exchange object must be removed only through supported Exchange procedures.
- Colibri AI is retired from APP01 and its public DNS/service route is no longer part of the active service set.
- VBR01 and historical multi-host vSphere references remain in older scripts, but current backup protection must not be inferred from those files.

## Access model

- Public service links terminate at EDGE and traverse only their configured private routes.
- Internal DNS names may resolve to private addresses that are usable only on the management LAN or an approved private connection.
- APP01, GAME01 and TWITCH01 use key-only SSH and deny root login.
- Windows servers use domain authentication, NLA, SMB signing and the security baseline recorded in [security-hardening.md](security-hardening.md).
- Never reuse old certificate pins or private keys from historical migration artifacts.
