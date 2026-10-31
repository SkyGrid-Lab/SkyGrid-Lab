# SSH host fingerprint register

Verified: 31 October 2026 (America/New_York).

This register contains public host keys only. It is a trust baseline, not permission to accept changed keys automatically. Keep StrictHostKeyChecking enabled.

| Host | Address | ED25519 SHA256 fingerprint | Verification |
| --- | --- | --- | --- |
| APP01 | 192.168.1.155 | d0NDn03eoWkh7lwG5Yrf+cC7VKKDjlfpuOipA4sHIns | Matches UTIL01 saved key; local fingerprint read over SEC01's existing strictly verified management SSH session |
| GAME01 | 192.168.1.157 | TGMSM8VuTyOOwxXAxflP3zS5HrcCG9cHbAwuUIKip+I | Matches UTIL01 saved key; local fingerprint read over SEC01's existing strictly verified management SSH session |
| TWITCH01 | 192.168.1.35 | GR5QDOKjnRjYaMc9HN38RjrxQVW8/yukCDjxFsuI98A | Matches UTIL01 saved key; local fingerprint read over SEC01's existing strictly verified management SSH session |
| SEC01 | 192.168.1.158 | xHFiImHLDoyznHj45yi19XgG63MzHZy0xSJrWagoG1c | Independently read in ESXi VM 15 recovery console; matches network presentation and authenticated SSH |

SEC01 additional host keys read through the verified ED25519 SSH session:

- ECDSA: SHA256:MtZd+rlddfuXiww69YkxzzgGLClSAbvKD/3VLXpmYuM
- RSA: SHA256:KPz0C7oEnPHQlM6XJ6ehim5uftEnvHyjiuqlG0kH1LA

## Installed trust records

The four verified ED25519 records, including IP, short hostname and ad.skygridlab.com hostname aliases, are installed in the active administrator's ~/.ssh/known_hosts on UTIL01 and ChatGPT01. Existing unrelated entries are retained; pre-change backups are alongside each file with a 20261031 suffix.

A dedicated verified-only copy is on both workstations at C:\\ProgramData\\SkyGrid\\SSH\\known_hosts. Use it with -o UserKnownHostsFile=... and -o StrictHostKeyChecking=yes where an explicit baseline is preferable. Repository copy: [config/ssh_known_hosts.verified](../config/ssh_known_hosts.verified).

SEC01's existing automation trust for APP01, GAME01 and TWITCH01 was tested successfully and required no changes.

## Pending verification

- EDGE01 (129.213.59.247): a network scan observed ED25519 SHA256:0KVpaXGp5ZGBmqXmUAFiLZQUeDanK7+0XQAeAqyPHww. This remains UNVERIFIED and is deliberately excluded from installed trusted records. Read its public-key fingerprint through the authenticated Oracle instance Run Command service or console before enrollment.
- ESXI01 (192.168.1.137): SSH port 22 actively refused connections. No SSH key was enrolled or service enabled. The HTTPS certificate was not verified by this SSH audit.
- Windows domain servers are administered through Windows authentication; this audit does not certify WinRM/HTTPS/RDP certificate fingerprints.

## SEC01 recovery findings

The original provisioning seed configures username skygrid with its password explicitly locked and SSH password authentication disabled. The VM's Domain Admin login notes are not a valid documented Linux login. The SEC01 key on disk is dated 22 October 2026; that timestamp alone does not establish why UTIL01 retained a different key.

An authorized graceful restart and read-only recovery-console inspection verified the public fingerprint without changing any account password, authorized key, or SSH daemon configuration. Normal startup was resumed; authenticated SSH from ChatGPT01 succeeded, and wazuh-manager, wazuh-indexer and wazuh-dashboard were all active. UTIL01-to-SEC01 subsequently timed out; the cause is not yet established. Do not clear security bans or weaken protections without diagnosis.

UTIL01's Windows ssh-keyscan failed with an unsupported KEX method; an isolated Paramiko runtime under C:\\ProgramData\\SkyGrid\\Diagnostics\\ssh-fingerprint-runtime was used for key observation. A scan alone is never independent identity verification.

## Future handovers and changed-key procedure

1. Retrieve this register and the verified known_hosts file from canonical GitHub over the approved connection.
2. Preserve existing trust records before merging only the verified host entries.
3. Test with strict checking; stop on a mismatch. Do not delete all known_hosts entries, disable checking, or automatically trust ssh-keyscan output.
4. Verify changed keys through an independently authenticated console, compare host/IP/MAC identity, and record dated evidence before replacing that host's entry.
5. Reconcile hostname/IP aliases and the automation host's own known_hosts file. Legitimate rotations still require a verified update.
