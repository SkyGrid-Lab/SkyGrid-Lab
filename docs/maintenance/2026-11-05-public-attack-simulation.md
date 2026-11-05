# SkyGrid public attack simulation — 5 November 2026 UTC

Authorized scope: **SkyGrid lab only; unauthenticated Internet-attacker perspective**. Executed 04:19–04:23 UTC (4 November evening, America/New_York). This was a bounded initial external-surface exercise, not a full penetration test or proof that the network cannot be compromised.

## Outcome

No authentication bypass or sensitive-file disclosure was demonstrated in the tested requests. One concrete transport weakness was confirmed: **mail.skygridlab.com's public Cloudflare endpoint negotiated TLS 1.0 and TLS 1.1**. Wazuh detected the benign XSS-pattern probe against GAME01, but equivalent visibility at EDGE and the other application paths remains unverified.

No service configuration, credentials, firewall rules, DNS, mail flow, files or game data were changed. The only effects were ordinary request/connection logs and security alerts. No passwords were tried, no exploit code was executed on a server, no mail was sent, and no persistence or lateral movement was attempted.

## Method and evidence

The first pass revealed split DNS: mail/autodiscover resolved internally to private Exchange addresses. Its results are not used to claim public-mail validation. The authoritative second pass used Google public DNS answers, connected directly to the resulting public IPv4 addresses, retained the real hostname for SNI/Host, and validated certificates normally. Shared Cloudflare addresses received only hostname-specific HTTPS requests; port checks targeted only the documented dedicated SkyGrid EDGE address.

The source was the administrative workstation's normal Internet egress, **not an independent off-network host**. Source-IP allowlists could therefore affect results. IPv6, other DNS answers, alternate origins and other ports were not comprehensively tested.

[Sanitized evidence](evidence/2026-11-05-public-attack.json): run `SKYGRID-RT-20261105T042041Z`, 42 anonymous HTTPS requests across 12 named services, 15 selected EDGE TCP connections, TLS handshakes, SMTP EHLO/QUIT and read-only defender-log checks. Response bodies and cookie values were not retained; CSP nonces were redacted.

## Findings and priorities

| Priority | Finding | Evidence and next step |
| --- | --- | --- |
| 1 — Medium | Legacy TLS accepted by public mail front end | mail.skygridlab.com negotiated TLS1.0 and TLS1.1 using ECDHE-ECDSA-AES128-SHA. TLS1.2/1.3 also work. This is the Cloudflare visitor-facing connection, not proof of Exchange origin settings. Review legacy client compatibility, then set Cloudflare minimum TLS to1.2 and retest mail plus autodiscover. Autodiscover's legacy-TLS handshake was not independently tested. |
| 2 — Coverage validation | Detection demonstrated only for the GAME01 test path | Three exercise-marker alerts: two level5 web400 errors and one level6 XSS attempt. No EDGE agent appeared among the seven active remote Wazuh agents. APP01's inspected local configuration had no application access-log input; inspected container stdout had no exercise matches at that sampling time. This does not prove all EDGE/app events are absent from every logging system. Verify gateway access-log collection, client-IP integrity, route-specific rules and external alert delivery. |
| 3 — Access review | EDGE SSH is reachable from the tested Internet egress | TCP22 open and OpenSSH banner returned. Whether public access is broadly open or restricted to the administrator's source is unknown. No authentication was attempted. Verify cloud and host source restrictions while retaining recovery access. |
| 4 — Low / hardening | Some sampled public responses lack browser security headers | Portal/mail/autodiscover initial responses lacked HSTS in this sample; portal also lacked CSP in its initial response. These are response-specific observations, not demonstrated exploitation. Review the complete redirect/login path and platform capabilities before changing headers. |

The main EDGE TLS endpoint, tested via auth and games hostnames, explicitly rejected TLS1.0/1.1 and accepted TLS1.2/1.3. This provides a useful contrast to the confirmed mail setting.

## Controls that held

- Anonymous monitoring admin/accounts and remote-console requests returned401. Spoofed localhost/forwarded-user headers did not change the admin401 result.
- Pelican admin/application API redirected to login; Wings, Nextcloud user API and Wazuh API required authentication; Gitea admin API returned403. These tests used specific read-only routes and do not establish authorization correctness everywhere.
- Ten /.env and /.git/config requests revealed no sampled dotenv, repository-config or private-key signatures. Starlink returned200 because its SPA fallback served the same page hash as /; this was not a secret-file leak.
- An unrecognized telemetry API path returned403. No actual dish-control command was invoked.
- Public monitoring status returned a small services/observedUtc payload without sampled private-network addresses. No attacker-origin CORS permission was observed on the tested monitoring response.
- On the dedicated EDGE address, 22/25/80/443 were reachable. The sampled SMB, RDP, PostgreSQL, Redis, monitoring, Wazuh and alternate web ports timed out; timeout is not proof of a specific firewall rule.
- SMTP offered STARTTLS and did not advertise AUTH before encryption. Open-relay behavior was not tested.
- All seven remote Wazuh agents and central manager/indexer/dashboard were active. Wazuh recorded the harmless XSS-pattern URL probe; this does not establish whether a browser XSS vulnerability exists.

## Service checks and limits

APP01's eight application containers remained running; configured health checks passed. Minecraft still answered its status handshake after the exercise. The public telemetry /api/status returned502 with and without an attacker Origin header; this is an unresolved availability observation, not evidence of a successful attack. No repair was attempted under the assessment scope.

No authenticated user testing, password spraying, rate-limit exhaustion, MFA validation, phishing, RCE exploitation, denial of service, data exfiltration, lateral movement or recovery exercise was performed. The earlier shared-storage incident remains open. A missing HttpOnly flag on a framework CSRF cookie was not treated as a session-cookie vulnerability. Banner versions alone were not used to assert unpatched CVEs.

Next order: remediate/retest mail's minimum TLS; verify EDGE/app detection and notification delivery; confirm SSH allowlists; repeat from a genuinely separate Internet source. A later account-based exercise should use a dedicated least-privileged test account.

## Primary references

The testing approach follows the [OWASP Web Security Testing Guide](https://owasp.org/www-project-web-security-testing-guide/). Cloudflare documents [minimum TLS configuration and version-specific testing](https://developers.cloudflare.com/ssl/edge-certificates/additional-options/minimum-tls/), including zone/per-hostname scope and compatibility implications. Wazuh explains [log collection and analysis](https://documentation.wazuh.com/current/user-manual/capabilities/log-data-collection/how-it-works.html); agent health alone does not demonstrate application-log coverage.
