# Archived SkyGrid hardware migration package

> Historical record only. This package describes the October 2026 preparation state before the completed Dell Precision 5820 consolidation. It includes retired EX02 and Colibri assumptions and must not be used as the current recovery runbook without a fresh inventory.

Destination: **V28CM02 F:\SkyGrid-Migration-2026-10-08**. Existing drive contents are preserved.

## Read this first

This package uses Veeam recovery files, not OVF/OVA appliances. It is a preparation copy of verified backups from October 8, 2026. A final backup and service cutover are required to capture changes made after those restore points. Do not erase or retire the existing hosts until migration files, recovery passwords and a test restore have been independently checked.

## Package layout

| Folder | Contents |
|---|---|
| backups | Complete VBK/VIB/VBM chains for DC01/DC02, EX01/EX02, UTIL01, APP01, GAME01, TWITCH01 and VCSA01; encrypted native VBR configuration backups |
| services | Encrypted EDGE01 configuration archive and portable credential/key escrow; excludes live SMTP queue, Redis runtime database and OCI infrastructure |
| inventory | VM disks, network mappings, hosts, power and snapshot inventory; copy/verification reports |
| source | SkyGrid-Lab documentation and source archive |
| tools | Archive decryption and checksum scripts |

## Recovery credentials

Retain the **Veeam configuration recovery password** independently in your password manager before moving the provisioning VM. The EDGE configuration archive uses the same password. The local DPAPI file C:\ProgramData\SkyGrid\Credentials\skygridlab-veeam-config-encryption.clixml alone cannot be decrypted by a different Windows account or replacement computer. Passwords and private keys are not included in the public source archive. Portable recovery-credentials.sgenc includes 21 decrypted credential records and the local automation keys inside authenticated encryption. Unlock it with the separately retained recovery password; do not place decrypted secrets on an unprotected shared drive. OCI console recovery and service licensing may still require your account access.

## Restore order

1. Prepare the replacement hypervisor, datastore and network port groups. Use the inventory to size disks and map networks. Preserve licensing/installation media separately. The virtual disks total approximately 6.6 TB provisioned; that is distinct from the compressed recovery package size. Thin provisioning still needs sufficient growth capacity.
2. Install a fresh compatible Veeam Backup & Replication server (currently 12.3.2.4854) on Windows. Restore the encrypted native configuration backup with its password, or import the copied backup chains. Resolve old repository paths and vCenter identity deliberately.
3. Restore VCSA01 onto a standalone ESXi host, keeping its canonical name vcsa01.skygridlab.com and its certificates. Never operate the old and restored appliances with the same identity simultaneously. Reconnect hosts only after confirming the target environment.
4. Restore DC01/DC02 using Veeam's supported Active Directory recovery procedures, then verify DNS, replication and time. Never boot exported domain controllers beside their live originals with duplicate identities.
5. Restore UTIL01 and APP01; verify file permissions, share data, Nextcloud/Gitea databases and uploads, Guacamole, Authelia/MFA and Colibri. Restore both Exchange servers using the supported Exchange recovery procedure and validate the DAG, databases, inbound/outbound mail and certificates.
6. Restore TWITCH01 and GAME01. Preserve Docker volumes, account/session data, Pelican database/Wings identity and Minecraft worlds. Validate both miner origins and Java TCP25565/Bedrock UDP19132 forwarding.
7. EDGE01 stays an Oracle ARM64 machine. Its archive restores configuration only; recreate/verify OCI boot volume, networking, security rules, public IP, WireGuard peers, certificates, SMTP/Redis state as needed. It is not an x86 Veeam VM image.
8. Validate HTTPS, portal sign-in/MFA, VMware SSO and console, telemetry, Govee, files, Git, mail, games and backups. Verify that backup schedules run again on the replacement infrastructure.

## Final cutover

Shutdown was authorized by the owner, but no shutdown occurs during this preparation copy. Schedule the final window, pause user writes, capture application-consistent backups and record their timestamps, then copy updated complete chains. Export any standalone appliance or physical workstation data separately if required. Keep the old environment available for rollback until checks pass.

## Scope and limitations

- Nine SkyGrid VMs have current successful Veeam backup jobs. VBR is recovered by reinstalling Windows/Veeam and restoring its native configuration, rather than snapshotting its own repository. There is no VBR OS image in this package.
- Legacy DC01/DC02/EX01/EX02/UTIL01/PXE01/MGMT01 and the provisioning ChatGPT01 VM are inventoried but are not included in these nine backup jobs. Their migration scope requires a separate decision. V28CM02 is the destination workstation, not a protected VM in this package.
- Existing snapshot history is not exported as a snapshot tree by these backup files. Do not remove snapshots without a separate review.
- The previously completed restore validation was a DC01 file checksum test only. No full VM boot, AD or Exchange application recovery has been validated.
- An encrypted EDGE configuration archive does not prove complete gateway recovery. Cloud-side settings and live runtime state are separate.

## Completion evidence

Use inventory/copy-status.json and inventory/SHA256SUMS.json. A staged folder or a successful file transfer alone does not prove a successful VM/application restore. The preparation is incomplete until the copy and its file verification finish.

