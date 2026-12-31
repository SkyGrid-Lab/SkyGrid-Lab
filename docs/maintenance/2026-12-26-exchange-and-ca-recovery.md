# Exchange, CA and dashboard recovery — 26 December 2026

**31 December 2026 | Internal DNS discrepancy under review**

Both DCs directly list ex01.skygridlab.com at 192.168.1.152 in the internal skygridlab.com zone. Both resolve SKYGRID-EX01.ad.skygridlab.com, mail.skygridlab.com and autodiscover.skygridlab.com to 192.168.1.214 and SKYGRID-CA01.ad.skygridlab.com to 192.168.1.219. Replication returned zero errors. Confirm the purpose and consumers of the separate .152 record before any change. No DNS or mail changes made. Automatic recovery remains read-only. GitHub only, mirror unverified.

Verified from ChatGPT01 during 21:03–21:54 UTC. **Email service and CA connectivity are restored.** The authenticated dashboard now reports three remaining alerts: Starlink telemetry, the unresolved physical SSD incident, and missing recent nightly backups. Patching/remediation is still incomplete.

## Exchange access and network

The entered recovery prompt used the prefilled local Administrator account. Its validation failed and no EX01 credential was saved. The existing DOMAINADMIN record works through VMware's interactive-session method, but initially produced a UAC-filtered medium token. The owner opened EX01's console and approved the prepared Windows administrator helper. No password reset, new administrator account, credential export or authentication weakening occurred.

The helper preserved the original .152/24 configuration, gateway and DC DNS, then prepared DHCP while the original NIC was disconnected. EX01 now has the router-assigned **192.168.1.214/24**, gateway .1 and explicit DC DNS .150/.151. Normal noninteractive DOMAINADMIN guest operations now have a full administrator token. The extra-adapter experiment was removed after no usable address was observed; only the original adapter remains. A transient receipt-read race caused a brief defensive disconnect; after reading the completed validation, connection was restored successfully.

| Guest | VMware ID | Original NIC MAC | Current address |
|---|---|---|---|
| SKYGRID-EX01 |24|00:0c:29:e5:75:b3|192.168.1.214|
| SKYGRID-CA01 |23|00:0c:29:70:71:dc|192.168.1.219|

Both original NICs are connected with startConnected=true. No VM/host reboot, virtual hardware upgrade or ESXi VM autostart change was performed. **These are DHCP leases, not verified permanent gateway reservations.** Do not apply the older proposed .177/.178 static addresses over this working recovery.

## Mail repair and validation

- Updated existing private EX01, mail and autodiscover A records to .214. Removed the old .152 and retired .153 mail/autodiscover destinations. Both DC DNS servers now return .214; existing TTLs were preserved. Public DNS/MX and Exchange URL settings were unchanged.
- Updated UTIL's existing10.90.0.2:2526 SMTP bridge from .152:25 to .214:25. Its listener remains present. An EHLO/STARTTLS test through that bridge validated mail.skygridlab.com's existing certificate, expiring12March2027. **No messages were sent.**
- Started the stopped MSExchangeTransport normally. AD topology, Information Store, frontend transport, IIS and cloudflared are running. The mailbox database mounted automatically after connectivity returned; no manual mount/data-loss recovery was needed. MAPI connectivity passed and the observed submission queue was empty.
- Public OWA now returns302 to its sign-in page, replacing the earlier Cloudflare530. Autodiscover returns the expected authentication-required401 with valid public TLS. Cloudflared's existing token-managed configuration was retained; no Cloudflare API or origin configuration change was necessary.
- EX01's monitoring was blocked because8091 still allowed its old source IP. Replaced old EX01 .152 with verified .214 and removed the retired EX02 .153 source. Retained the existing DC/UTIL/EDGE sources and listener; no subnet-wide allowance or new listener. EX01 now reports fresh metrics.
- Test-ServiceHealth passes mailbox/client-access required services. Its hub-role check flags stopped MSExchangeEdgeSync; there are zero Microsoft Edge subscriptions and the existing Linux EDGE architecture was retained. This was not papered over by starting an unused service.
- Actual user web sign-in and message delivery were not tested; mailbox access and SMTP TLS tests establish server-side recovery without reading mailbox contents or sending mail.

## CA and certificate recovery

CA01 already had DHCP enabled, with its restored MAC correctly matched by netplan. Connected that original NIC; the router assigned **192.168.1.219/24**. Validated the issuer's existing-root TLS and HTTP200 /health on9443, plus active step-ca/nginx. No netplan configuration change.

Changed only the existing private CA/PKI A records from .176 to .219. Both DCs now agree. A separate /etc/hosts entry still pinned pki and pki-pilot to .176, overriding DNS. After validating local issuer TLS, moved those two self-hosted aliases to127.0.0.1. Kept the standard127.0.1.1 local-host entry and preserved the original hosts file.

Normal starts of wait-online and certbot succeeded; CA01 has no failed units. The pilot certificate was actually renewed on26December and now expires **25January2027 21:46:45 UTC**, SHA256143361990cc81c4f5f8a55946f0cd49e5a9e33f4df4d4261e96e069606a7d4fd.

EX01's active managed leaf6C56970012A566C559D02B23B3A05C8C7812C510 expires18January2027 and its online chain/revocation validation now passes; RDP selects that leaf. IIS443 and the configured frontend/internal transport selections use the valid public mail leafAD9614A243799FF19E4676B7E62EFD366584FB04 through12March2027. The Exchange Auth certificate remains valid through2031. Superseded expired leaves were preserved. No private keys were exported. The separate UTIL certificate-binding query remains subject to its existing Desktop Commander review; it was not bypassed.

Queried replication metadata showed zero failures for the returned domain/configuration/schema partitions. Independent DNS queries against both DCs agreed for all five changed names; this is not a claim that every directory partition or every certificate on every device was exhaustively tested.

## Dashboard findings and publication

The screenshot's extended-observer gap had recovered by the live check. The protected SYSTEM observer has enabled time/startup triggers and fresh observations. Missing telemetry was treated as unknown rather than as resolved hardware problems.

Published Sites version50, source1e89be840b4cedcfb2a740804d1c8b5b4d5b9e5a, deployment appgdep_6b30374bff048191a5959c7fbf262062, succeeded21:53:20UTC. Preserved the public audience and existing administrator gate at https://skygridlab.com. Backup summary now distinguishes Current/Stale/Report unavailable; missing rich reporting no longer says Not configured. Removed static wording that implied nightly protection was currently running. JavaScript syntax check and native publication passed; no private browser sign-in test was performed.

The environment collector is fresh/connected but all three shelf sensors report offline. Their physical/device connectivity is not restored in this pass.

## Remaining work

1. **Nightly backup protection:** Veeam job remains disabled/stopped, with eight configured job objects. Latest success20December2026 07:27:57UTC. Destination remains UTIL D:\VeeamBackups, with60,829,224,960bytes free (about56.7GiB). Current VM-reference reconciliation, complete scope and independent destination/capacity/retention review remain necessary before enabling or starting it. No new VM backup/import was started; original independent recovery sources were preserved.
2. **Physical SSD incident:** Individual RAID-member health/controller events remain unverified. The earlier affected-SSD fault was not cleared because logical RAID counters appeared stable. No firmware/driver/storage initialization or member removal.
3. **Starlink telemetry:** Still unreachable; no evidence here establishes a Spectrum internet outage.
4. **Address stability and UniFi telemetry:** Reserve the two verified current MAC/IP pairs through trusted gateway administration. The local gateway presents SHA25668eba06a6cfc347a746d98b0d475767dcf6c7ed09991417ced45251db8e23343, differing from enrolled934df2c202bada7e50f7fda82cadaee79b437cf1d75a846d8db835a4606f20f5. Windows strict TLS also rejects its current chain. The inspection sent no HTTP credentials; no replacement certificate was silently trusted. A trusted administrator session is still needed.
5. **Shelf sensors:** Three report offline despite current collector reporting. Source/device connectivity requires follow-up.
6. **Broader remediation:** Guest upgrades, package maintenance, hardware assessment and backup protection remain open. No vulnerability-free claim.

## Rollback and evidence

- EX01 network: C:\ProgramData\SkyGrid\Recovery\EX01Network-20261226T212724Z on EX01.
- EX01 DNS: C:\ProgramData\SkyGrid\Recovery\EX01Dns-20261226T2133 on DC01.
- SMTP bridge: C:\ProgramData\SkyGrid\Recovery\EX01SmtpBridge-20261226 on UTIL01.
- Monitoring source filter: C:\ProgramData\SkyGrid\Recovery\EX01MonitoringSource-20261226 on UTIL01.
- CA DNS: C:\ProgramData\SkyGrid\Recovery\CA01Dns-20261226T2143 on DC01.
- CA hosts: /var/backups/skygrid-ca-hosts-20261226T214645Z.
- Sanitized network/approval/observer/dashboard receipts copied into ChatGPT01's current handoff evidence folder; implementation/receipts are under local resume-20261224 with the20261226-evening suffix.
- The sole periodic controller was paused during interactive writes, given the verified current state and conservative read-only gates, then re-enabled and observed Ready. V28's previous continuation was not reactivated. Disruptive automated work remains gated on independent protection/current backup review and physical member-health assessment. GitHub is canonical; no Gitea mirror update was claimed.
