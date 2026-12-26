# Live network website — 26 December 2026

Published to **https://skygridlab.com/#network**. Sites project appgprj_6abd286749088191865e213581072d86 retained its public audience and existing custom domain. Version49, source commit34b00458002286d1645ac0195cba3fdc54803115, deploymentappgdep_6b2fe120d7c481919c6d1875a24fe5d9 succeeded. The native platform URL is https://skygrid-lab-portal.hunter-adams-0112.chatgpt.site. Custom-domain GET independently returned200 and contained the new module/card without the obsolete December20–23 maintenance window.

## Behavior

The Network tab now shows authenticated live ESXi topology above the retained UniFi and Starlink panels: all11 expected SkyGrid VMs, actual power state, NIC connection state, MAC-matched guest-reported LAN IPv4, configured role/ports, CPU/RAM allocation, negotiated host uplink rate and RAID datastore capacity/free space. The measured uplink is1Gbps. Public and private data are not conflated.

EX01 and CA01 are correctly shown as network-isolated despite being powered on. TWITCH's unconfirmed LAN IPv4 is not marked connected. ROOTCA's intentional offline state is labelled separately. Configured ports are expressly inventory, not proof of listening services. The RAID card reports logical availability and explicitly says physical-member health is unavailable.

The old dated maintenance banner was replaced by current recovery status. Missing reports no longer become maintenance automatically or imply network health simply because the API responds. Existing service-status monitors remain authoritative for their own checks.

Observations collect every minute and the page refreshes every30seconds while visible. Times are displayed. Reports older than3minutes, invalid/future times, fetch failures and sign-out do not show a current healthy snapshot. Sign-out clears private DOM/data. Sessions/credentials are not embedded in the static bundle or stored by the new module.

## Backend and collector

Existing UTIL01 HTTPS listener8091 and Domain Admin session gate were retained. Added only GET /admin?network=1, serving C:\ProgramData\SkyGrid\Monitoring\NetworkLive\status.json. Anonymous access returns401; an authenticated GET returned200/11VMs; authenticated POST returned405. The new route was inserted inside the existing session authorization branch and outside the separate push-read bridge. No new listener, public raw inventory file, firewall/DNS/mail/IP setting or broad access grant.

Monitoring's exact pre-change server source and task XML are under C:\ProgramData\SkyGrid\Maintenance\NetworkLive-20261226 on UTIL. Parser and local strict-TLS /status checks passed after the one normal monitoring-task restart. Public /status and administrator sign-in remained operational afterwards.

ChatGPT01 task **SkyGrid Live Network Inventory** uses single-instance execution, a minute trigger and logon trigger. It runs as the existing hUnte interactive account; ChatGPT01 must remain awake with that account logged on. It uses the original user-bound protected vault only in memory and strict ESXi TLS. The existing ESXi and DOMAINADMIN records are not copied into task arguments or files. The DOMAINADMIN credential is used only for the selected own guest report-file upload through VMware Tools. New collector source/output lives in restricted C:\ProgramData\SkyGrid\NetworkLive, with only the current owner, Administrators and SYSTEM granted access. It is a read-only telemetry task, not another model/administration controller.

Live SDK guards require the expected11 named VMs and exact new RAID extent. It reads only host/VM metadata and writes its own small status file; no disks are exported, VMs restarted, settings changed or personal devices probed. If collection fails, the last observation ages stale rather than acquiring a false fresh timestamp. Source last-error.json records sanitized error types. Several actual collector runs and scheduled runs returned0; the authenticated endpoint received fresh updates.

## UniFi limitation

The restored UniFi task is running but its last saved metrics are from December20. Read-only pinned TLS verification of gateway192.168.1.1 fails with SSLCertVerificationError/self-signed certificate; the enrolled public certificate file itself expires25June2027. The live gateway does not currently validate with that enrolled trust. Authentication was not attempted through weakened TLS, and no new certificate was silently trusted.

The UI now hides old usage numbers/charts while stale and states the last saved timestamp. Verifying gateway identity/certificate trust is required before bandwidth graphs can become live. No gateway reboot, update, configuration change, credential rotation or statistics reset was performed.

## Validation and preservation

- Native Sites source opened from a fresh canonical checkout; original older local checkout edits were preserved untouched.
- JavaScript syntax checks passed. Focused state tests cover stale/invalid/future times, isolated NICs and intentionally offline ROOTCA.
- Browser preview showed the new card and sign-in boundary. Phone390px and desktop layouts fit their viewports. No authenticated private browser-session sign-in was performed; the authenticated API and state model were verified independently.
- Source helper committed/pushed and packaged19 files; no credential/private inventory snapshot was put into dist. Existing site audience/access/identity retained. Deployment and custom-domain content verified.
- Temporary local preview server stopped. No duplicate primary controller, backup, import or VM power change.
- Exchange access remains blocked pending a working administrator credential; the owner is away from home. Existing certificate binding review and gateway trust verification remain separate open items.

## Rollback

Disable the new named collector task first. Restore Sites version48 if the frontend must roll back, preserving audience. For the backend, verify live source still matches the deployment receipt's afterHash before restoring the exact before source; if later unrelated changes exist, remove only the reviewed network branch instead. Restart only SkyGrid Monitoring API normally and recheck strict TLS/status/auth. Preserve all other monitoring/UniFi/push features and before evidence. Do not delete recovery data or alter network/security settings as rollback.

Sanitized implementation files: network-live-collector.py, Start-NetworkLiveCollector.ps1 and Install-NetworkLiveBackend.ps1 in the administration workspace. Frontend is in the Sites source commit above.
