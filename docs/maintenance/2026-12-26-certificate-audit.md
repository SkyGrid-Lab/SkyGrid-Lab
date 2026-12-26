# Certificate audit — 26 December 2026

Checked live public TLS with public DNS destinations and SNI, ESXi, domain-controller LDAP/GC/WinRM TLS, Windows certificate stores and selected Linux certificate/renewal metadata. No validation bypass, private-key export, certificate deletion, CA rotation, force renewal or service restart was performed.

## Active certificates observed

| Service / certificate | Expiry UTC | Evidence |
| --- | --- | --- |
| Main portal skygridlab.com | 26 February 2027 15:40:34 | Public DNS172.66.3.26, strict TLS passed |
| Mail / Autodiscover public Cloudflare TLS | 24 February 2027 22:50:26 | Strict TLS passed; application HTTP530/error1033, origin unavailable |
| drive.skygridlab.com / git.skygridlab.com | 2 March 2027 21:06:09 | Strict public TLS passed |
| starlink.skygridlab.com | 2 March 2027 15:06:09 | Strict public TLS passed |
| games.skygridlab.com | 4 March 2027 17:26:09 | Strict public TLS passed |
| auth.skygridlab.com | 4 March 2027 18:36:09 | Strict public TLS passed |
| security.skygridlab.com | 29 January 2027 23:49:07 | Strict public TLS passed |
| twitch.skygridlab.com | 4 March 2027 23:56:09 | Strict public TLS passed |
| twitch2.skygridlab.com | 5 March 2027 07:36:09 | Strict public TLS passed |
| ESXI01 management | 3 February 2029 16:28:25 | Strict TLS/name/trust passed |
| DC01 active management / LDAPS / GC | 18 January 2027 22:24:25 | Store/current.json/RDP binding and live636/3269/5986 agree |
| DC02 active management / LDAPS / GC | 18 January 2027 22:22:51 | Store/current.json/RDP binding and live636/3269/5986 agree |
| UTIL01 active RDP/management selection | 18 January 2027 22:21:43 | Store/current.json/RDP binding agree; remote monitoring times out |
| UTIL01 newest files public leaf in store | 12 March 2027 21:43:05 | Exists with private key; actual HTTP/SMB binding still pending review |
| Issuer-host ACME pilot | 19 January 2027 22:22:17 | Guest certbot metadata reports valid |
| Production issuing CA | 31 October 2031 17:26:41 | Live public certificate metadata/fingerprint matches established issuer |
| Root CA | 29 October 2036 17:26:41 | Live public certificate metadata matches established root |
| Inspected Wazuh root/indexer certificates | 19 October 2036 | Public certificate metadata read over pinned authorized SSH |
| ChatGPT01 RDP leaf in store | 18 April 2027 00:26:37 | Local store; self-signed trust not independently checked |

None of the above active/selected certificates is expired or requires immediate expiry-driven replacement. Existing expired and superseded certificates remain in Windows stores for rollback; their existence is not evidence of an expired active service. They were not deleted.

## Files hostname distinction and pending binding approval

The service catalog's browser files endpoint is **drive.skygridlab.com**, which passes strict public TLS. **files.skygridlab.com** is also the identity used by UTIL monitoring8091 and SMB/QUIC. A probe to its public DNS129.213.59.247 on443 returned TLSV1_ALERT_INTERNAL_ERROR, not an observed expired certificate. EDGE443 for this name has not been established as a supported configured endpoint. Do not replace certificates or change routes based on that probe alone.

UTIL's local store retains both the old files leaf expiring29December and its replacement expiring12March. A read-only Desktop Commander query of HTTP SSL and SMB certificate mappings plus renewal tasks was held for user confirmation. It was placed in the review panel using review_device_call; **not executed and not retried through another path**. Active mapping, local served leaf and renewal hook checks remain pending that confirmation. Remote8091 from ChatGPT01 timed out, a reachability result rather than a certificate-validation failure.

## Renewal continuity and coverage limits

Windows management renewal tasks exist on DC01/DC02/UTIL01 but their latest reported result is4294967295. CA01 is still network-isolated, so enrollment/renewal reachability and future unattended renewal are not validated. Their current January18 leaves remain valid. Do not force renew against the unavailable issuer or weaken validation. Restore issuer connectivity under the existing reviewed recovery gates, then check the renewal logs and perform the normal renewal validation.

CA01's CRL publication timer and certbot timer are scheduled; end-to-end CRL retrieval/revocation checks were not established in this audit. ROOTCA01 stays offline. Recovery encryption certificates/keys were not rotated or replaced.

EX01's private management, Exchange IIS/SMTP/Auth and cloudflared-origin certificates remain unverified because the VM is isolated and usable guest-admin access is unavailable. Public Cloudflare TLS success does not establish Exchange origin health. The separate secure administrator-entry prerequisite remains open.

APP01/GAME01 SSH rejects password authentication; independent VMware Tools inventory with the existing credentials succeeded. The bounded conventional host certificate paths reported no additional certificates. TWITCH's bounded inventory likewise returned no host certificate entries. This is not an exhaustive container/client-certificate scan or proof that every internal TLS identity has been examined. Wazuh inventory covered the selected conventional paths, not every application credential.

No second controller or polling schedule was started. Canonical recovery controller and backup originals remain unchanged.

## Evidence

Administration workspace resume-20261224: certificate-audit-20261226.json, certificate-origin-audit-20261226.json and reviewed audit scripts. The raw inventory contains only selected public certificate metadata and task results, not private keys/passwords. Current URI/hostname and SAN validation were retained.
