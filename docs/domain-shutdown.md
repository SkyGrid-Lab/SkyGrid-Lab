# Protected domain shutdown

The portal's **Shut down domain** action is visible only after the existing Domain Admin sign-in. It requires the exact phrase `SHUT DOWN DOMAIN` plus a second browser confirmation.

The monitoring API accepts the request only from the established EDGE proxy address and an unexpired Domain Admin session. It records the account, SID, source address, and UTC time before starting `Invoke-SkyGridDomainShutdown.ps1` outside the web request.

## Safety behavior

- The reviewed VM inventory is an allowlist. An unexpected powered-on VM aborts the sequence.
- Guests stop in configured dependency groups using VMware Tools.
- A timeout or missing VMware Tools aborts the sequence; no VM is force-powered off.
- UTIL01 stays up until every other configured guest is off.
- ESXI01 maintenance mode is queued before UTIL01 shuts down, allowing the host task to complete after the monitoring API goes offline.
- The ESXi credential is a DPAPI-protected record on UTIL01 and is never sent to the browser or committed to Git.

The action deliberately does **not** power off ESXI01. Starting the environment remains a manual recovery operation because the management service is unavailable while the host is down.

Before deployment, reconcile `config/domain-shutdown.config.example.json` with the exact current ESXi inventory. The live configuration belongs at `C:\ProgramData\SkyGrid\Monitoring\domain-shutdown.config.json`; do not commit the machine-scoped DPAPI credential it references. Restrict that credential file to `SYSTEM` and local Administrators because the monitoring task runs as `SYSTEM`.
