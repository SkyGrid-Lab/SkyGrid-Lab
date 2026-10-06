# Service directory

All public administration requires the protection configured for that service. Internal names can resolve to private addresses and are not necessarily usable directly from a home network.

| Service | Entry point | Implemented state | Source |
| --- | --- | --- | --- |
| Portal | https://skygridlab.com | v24; public read-only telemetry and protected administration | `skygridlab-portal/dist/` |
| vCenter | https://vcsa01.skygridlab.com | Actual VCSA UI, canonical PNID, Domain Admin MFA; user confirmed login works | `scripts/Publish-SkyGridAccessGate.py` |
| Authentication | https://auth.skygridlab.com | Authelia with AD LDAPS, Domain Admin policy and user TOTP; Remember me disabled | `scripts/Install-SkyGridAccessGate.py` |
| Veeam | Portal Administration | Protected Guacamole Windows desktop; three nightly jobs/14 restore points | `scripts/SkyGrid-VeeamCollector.ps1` |
| Files / Git | https://drive.skygridlab.com / https://git.skygridlab.com | Domain-authenticated embedded services | Portal and service tooling |
| Games | https://games.skygridlab.com | Pelican; separate local admin account, no AD SSO | `scripts/Install-SkyGridPelican.sh` |
| Java Minecraft | skygridlab.com | Public Java connection; separate Java world | Game routing sources |
| Bedrock Minecraft | play.skygridlab.com:19132 | Public Bedrock connection; separate world, no crossplay bridge | Game routing sources |
| Twitch miner | https://twitch.skygridlab.com | Domain Admin MFA proxy to private miner; interactive browser test not separately demonstrated | `scripts/Publish-SkyGridTwitch.py` |
| Colibri AI | https://ai.skygridlab.com | Qwen3.6 inference tested, MFA protection and portal link; CPU very slow (223 seconds for 8 tokens) | `scripts/Install-SkyGridColibri.py` |
| Mail | hunter.adams@skygridlab.com | Exchange outbound SMTP2GO and inbound EDGE gateway tested | Mail scripts |
| Monitoring / Govee | Portal Operations | 12 systems; three sensors with real private history | Collector sources |
| Starlink | Portal telemetry | Public read-only; controls Domain Admin restricted | Starlink access sources |

## Limits and deferred work

- Existing six initial VM backups and DC01 file checksum recovery passed. This does not prove isolated VM boot or AD/Exchange application recovery.
- Repository is on the same vSAN cluster. A separate off-cluster copy is deferred.
- GAME01 was added to the Services backup job; its first restore point and metrics inclusion have not been verified.
- Colibri user MFA browser chat, Twitch interaction and VCSA VM web console were not separately validated.
- External alert delivery is not configured. V28CM02 branding result remains awaiting user confirmation.

Twitch installation and manual maintenance: [original creation guide](twitch/creation.md).

