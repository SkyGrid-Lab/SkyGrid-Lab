# Current-domain recovery tools

These are the source copies of the tools packaged on the SkyGrid recovery drive. Keep the scripts and `SkyGridUtilRestoreTar.cs` together. The recovery drive contains the encrypted payloads and protected recovery material.

Read the current handoff and the two recovery guides before use. Portable recovery requires PowerShell 7.4 or newer on Windows and the separately retained passphrase. The tools prompt for the passphrase locally. Never put it in a command, a log or Git.

Run the restore helpers with `-PreflightOnly` where supported before restoring data. The permission helper performs a syntax-only plan unless `-Apply` is explicitly supplied with the restored UTIL target and domain controller. The tools do not initialize RAID, import VMs or start production services.

The portable readback and synthetic restore tests passed. A full-domain boot, real domain permissions and Veeam configuration import remain unverified. Preserve the original recovery set and rollback dependencies.
