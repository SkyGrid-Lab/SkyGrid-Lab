# Architecture and access

Public HTTPS reaches Oracle EDGE `129.213.59.247`. EDGE forwards only the selected service paths over private connectivity. Authelia on APP checks Domain Admin membership and MFA for VCSA, Twitch and AI. Native RDP and private service ports are not published directly.

| System | Internal address | Role |
| --- | --- | --- |
| DC01 / DC02 | 192.168.1.150 / .151 | AD and DNS |
| EX01 / EX02 | .152 / .153 | Exchange |
| UTIL01 | .154 | Windows bridges and service utilities |
| APP01 | .155 | Portal integrations, authentication, Guacamole and Colibri |
| VBR01 | .156 | Veeam server and initial repository |
| GAME01 | .157 | Pelican / Minecraft |
| VCSA01 | .135 | vCenter; canonical vcsa01.skygridlab.com |
| ESXi01–03 | .132 / .133 / .134 | vSphere hosts |

APP and EDGE private transport remains infrastructure connectivity; public browser users need no client VPN. An optional laptop WireGuard profile remains available. ZeroTier was disabled only on that laptop, not every device.

Split DNS intentionally keeps the canonical appliance name private inside the lab. Public VCSA requests use the protected EDGE proxy. The existing VMCA trust changed during supported PNID migration; never reuse stale certificate pins. Preserve custom DNS/IP SANs on certificate renewal. Broad workstation VMCA trust deployment was not completed.
