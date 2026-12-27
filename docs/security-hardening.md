# Security hardening baseline

## Recovery review of 27 December 2026

The restored Share Drive requires SMB encryption and retains its original access groups. The BACKUP volume grants filesystem access to SYSTEM and Administrators. Veeam configuration backups are encrypted. The VM job has storage encryption and application-aware processing disabled. Verify those settings separately when assessing recovery.

The pre-migration SSD incident, gateway certificate mismatch and Veeam helper appliance advisory remain open. Verify the latest Wazuh agent reports and patch results before stating a vulnerability count. [Current handoff](handoff/current-state.md) · [Operations](operations.md)

## Baseline verified 23 October 2026

## Windows domain

- SMBv1 is disabled on SKYGRID-DC01, SKYGRID-DC02, SKYGRID-EX01, and SKYGRID-UTIL01.
- Windows Firewall, Microsoft Defender real-time protection, NLA, and the LLMNR-disable policy are active on all four Windows servers.
- NTLMv2-only authentication, disabled LM hash storage, SMB client/server signing, disabled WDigest credential caching, and restricted anonymous SAM/account enumeration are enforced.
- Success and failure auditing covers account logon, logon/logoff, account management, policy changes, and system events.
- Security event-log retention is 128 MiB; System and Application retention are 64 MiB.
- Defender cloud protection, safe sample submission, and potentially unwanted application protection are enabled.
- Print Spooler is stopped and disabled on both domain controllers.
- The domain password policy requires 14 characters, retains 24 prior passwords, and uses a 10-attempt lockout with a 15-minute duration and reset window.

## Linux service hosts

- APP01, GAME01, and TWITCH01 use key-only SSH and deny root SSH login.
- SSH authentication attempts, login grace time, idle sessions, concurrent sessions, agent forwarding, X11 forwarding, and tunneling are restricted.
- UFW, Fail2ban, and unattended upgrades are active on APP01, GAME01, and TWITCH01.
- TCP SYN-cookie protection is enabled; ICMP redirects and source routing are disabled; loose reverse-path filtering preserves VPN compatibility; kernel address/debug exposure is restricted.
- SSH configuration is syntax-validated before every reload.

## Validation evidence

- Active Directory replication completed with zero failures between DC01 and DC02.
- The monitoring API reported directory, mail, storage, Git, and game services healthy.
- The portal, Git, Pelican, Twitch proxy, and both private Twitch miner endpoints returned HTTP 200.
- Exchange required services were running, the transport queue was empty, and MailboxDatabase01 was mounted without copy or replay backlog.

## Recovery and deferred controls

- Windows registry snapshots from before the hardening pass are stored per host under `C:\ProgramData\SkyGrid\Security\hardening-before-*.json`.
- Existing Linux SSH hardening files are timestamp-backed-up before replacement when present.
- Exchange recovery databases and prior EX02 audit evidence remain preserved.
- LDAP signing/channel binding and legacy TLS removal require a compatibility audit before enforcement.
- The legacy SKYGRID-EX02 Exchange server object and regenerated EX02-named monitoring mailboxes should be removed only through a supported Exchange recovery/uninstall workflow.

## Patch governance

- Windows servers use staggered weekly security-update tasks so both domain controllers are not serviced simultaneously.
- SEC01 applies Linux security updates serially to APP01, GAME01, TWITCH01, and itself.
- Patch workflows do not reboot automatically; they record or expose reboot-required state for a controlled maintenance decision.
- Linux patching fails closed when connectivity, free-space, package-database, Wazuh, VMware guest-tools, or system-service checks fail.

This document records verified state and outcomes. It intentionally excludes passwords, private keys, tokens, and captured runtime logs.
