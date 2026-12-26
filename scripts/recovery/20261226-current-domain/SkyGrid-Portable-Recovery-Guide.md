# Portable SkyGrid recovery

## Package and access

The portable package is an additional encrypted recovery envelope for the existing native and UTIL recovery sets. It contains the native and UTIL age identities, the selected-file overlay and the latest Veeam configuration backup. It does not contain a second copy of the VM disks.

The package uses AES-256-GCM with a 256-bit random salt, a 96-bit random nonce and PBKDF2-SHA256 with 600,000 iterations. The owner chooses the passphrase in the local setup dialog and stores it separately in an approved password manager. The passphrase cannot be recovered from the package. Keep the original V28-protected records and all encrypted payloads.

Check `portable-recovery-setup-status.json` at the backup root. A completed setup reports `created-and-authenticated` and the package is `SkyGrid-Portable-Recovery-v1.json`. Verify independent access to the passphrase before relying on it. Never paste the passphrase into chat, command arguments, logs or Git.

## Recovery on another Windows machine

Use PowerShell 7.4 or newer with the packaged Tools folder and the complete backup tree. Supply the backup drive's current path as `-BackupRoot` if its drive letter changed. The following commands prompt privately in the terminal.

```powershell
& 'F:\SkyGrid-Recovery-20261224\Tools\Restore-SkyGridCurrentDomain.ps1' -PortableRecovery -PreflightOnly
& 'F:\SkyGrid-Recovery-20261224\Tools\Restore-UTIL01CurrentFiles.ps1' -PortableRecovery -PreflightOnly
& 'F:\SkyGrid-Recovery-20261224\Tools\Restore-UTIL01CurrentVeeamConfig.ps1' -PortableRecovery -PreflightOnly
```

After preflight, follow the main domain runbook and UTIL addendum. Select a private encrypted NTFS working folder for actual restoration. Native restoration requires `-VM` or `-Name` and `-OutputRoot`. UTIL file and configuration restoration require `-PrivateOutputRoot`. The permissions helper accepts `-PortableRecovery` and prompts again before encrypting its rollback receipt. Applying permissions requires the restored domain and explicit target selection.

The helpers reconstruct data and check hashes. They do not import VMs, create RAID, start production services or verify a whole-domain boot. The Veeam configuration import remains a separate supported operation.

## Physical cutover

The four DATASTORE SSDs are currently connected to the motherboard. Zero MegaRAID device paths is expected until the cables are moved. The observed DATASTORE serials were `PHYM816201EH1P9DGN`, `PHYM8162006C1P9DGN`, `PHYM816200CQ1P9DGN` and `PHYM816200E61P9DGN`. The boot SSD and F: backup drive are excluded.

Coordinate a powered-down host and verify compatible cabling and the exact physical serials. The affected SSD exceeded its recorded error baseline. Preserve the source and plan replacement. Verify controller discovery and the intended virtual-disk layout before any initialization. Creating the new RAID virtual disk can destroy the existing VMFS data. Do not treat cable reconnection as a rollback once initialization has occurred.
