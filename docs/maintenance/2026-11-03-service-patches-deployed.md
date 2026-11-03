# Service patches deployed — 3 November 2026

The user explicitly authorized continued patching despite the SSD incident. This supersedes the earlier blanket storage hold for this maintenance. Hardware is not repaired; targeted recovery copies on UTIL01 and ChatGPT01 share the ESXi failure domain.

## UTIL01 runtimes — verified

- Python upgraded **3.15.0 → 3.15.2** in C:\Python315. Official vendor SHA-256 and publisher signature verified. Installer exit 0, no reboot.
- ASP.NET Core, .NET Core and Windows Desktop runtimes upgraded **8.0.27 → 8.0.33**. Official release SHA-512 and publisher signatures verified. Both installers exit 0, no reboot; all three shared frameworks enumerate 8.0.33.
- Python stdlib imports, SQLite query, enabled default TLS verification and pip dependency check passed. An initial validation-command quoting error was corrected using a Python file; the installer itself succeeded.
- VeeamBackupSvc, WazuhSvc and IP Helper run. Normal verified TLS monitoring /status returns HTTP 200 and directory, mail, storage, Git and games all healthy. Exchange MAPI test passed again.
- Wazuh agent restarted gracefully for fresh inventory. Exact index export after refresh: **23,990 findings; 884 Critical /7,037 High /4,271 Medium /837 Low /10,961 unrated**. Before: 24,006. All **16 Python/ASP.NET package findings disappeared** (9 High, 6 Medium, 1 Low); no Critical reduction claimed.
- Protected baseline: /var/lib/skygrid-security/reports/service-patch-before-20261103T230033Z.json. After: service-patch-after-20261103T230954Z.json in the same directory.

## Rollback and coordination

UTIL01 protected C:\ProgramData\SkyGrid\Maintenance\UTIL01-Runtimes-20261103 contains prior complete Python/dotnet file archives, registry exports, product/package inventory and retained verified prior installers. Seven backup files, 141,223,933 bytes, were copied and hash-verified on ChatGPT01 under Maintenance\UTIL01-RuntimeRecovery-20261103. These are targeted rollback resources, not an independent VM backup or demonstrated restore.

No package transactions overlapped. The Windows Installer service remained running after Python, but its InProgress registry key was absent and execution mutex unheld; process existence alone was corrected as an overly broad concurrency guard. No installer process was killed.

## Next serial batch

DC02 VMware Tools 12.5.4 security pilot is prepared with configuration/registry/driver/network inventory, retained 12.5.1 installer and a ChatGPT01 backup copy. AD replication has zero failures; ESXi certificate validation remains Fail and authenticated guest operations work. A guest-local one-time task couples installation with a graceful reboot to handle possible VMXNET3 network interruption. Verify its completed result, running version, services, replication and fresh findings before any further host.

Exchange product upgrade remains separate: user has Exchange 2019 licensing only; SE entitlement is not established. Veeam component/inventory discrepancy and PostgreSQL service maintenance require their own applicability/backup checks.
