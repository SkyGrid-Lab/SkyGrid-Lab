# SkyGrid physical-drive verification — 4 November 2026

## What is verified online

ESXI01 is a Dell Precision 5820 Tower, ESXi 7.0.3 build 24784741. All five SATA SSDs use vmhba0, Intel Union Point-H AHCI, driver vmw_ahci 2.0.11. The four Intel SSDs use firmware DL5C. All paths currently report active.

Between 03:00:48 and 16:10:31 UTC, failed-command/read/write counters did not increase on any of the five drives. The affected PHYM816201EH1P9DGN remains 26 failed commands /23 failed reads /one failed write. This is a cumulative observation, not a clean bill of health.

Actual VMkernel records confirm the affected port reset and command failures at 00:11:52, 00:12:36 and 01:37:58 UTC on 4 November. The driver reports PORT_IRQ_IF_NONFATAL, COMRESET, failure to retrieve the ATA error log and failed READ(10), with sense 0x4/0x44/0x0. These events correlate with APP01's guest read failures. Another drive, PHYM8162006C1P9DGN, has a separate 2 November write-timeout/abort sequence. These are actual I/O events, not merely a SMART display count. The faulty component is not isolated: SSD, SATA signal/power path, controller and driver remain possibilities.

## SMART interpretation boundary

The previous 99/100 and 100/100 readings are ESXi-reported normalized scores, not independently established remaining-life percentages. ESXi's current output exposes labels but not full vendor attribute IDs. All four Intel drives return identical raw values for the displayed Media Wearout Indicator and Write Sectors TOT Count, including changing values between samples. This warrants direct vendor-ID validation; it does not by itself prove a parser bug.

The Intel S4500/S4600 specification defines E9h (233) as media wearout, E8h (232) as reserved space, F1h (241) as host writes and C7h (199) as SATA CRC errors. Read those actual attribute IDs, full-width raw counters, ATA error/device-statistics logs and self-test logs before accepting a precise wear or reallocation interpretation.

The installed ESXi remote SMART namespace exposes only get. No packaged smartmontools utility was found. smartpqi is a controller driver, not a SMART test program. Shell and SSH remain disabled. No third-party VIB, acceptance-level change, firmware change, controller reset, disk detach or host reboot was performed.

## Cleanup boundary

Secure erase, sanitize, format, diskpart clean, write-mode badblocks and zero-fill are destructive. They are not authorized by the request to validate health. All four Intel disks are extents of one live VMFS volume; wiping/removing one can destroy access to the entire datastore. TRIM/UNMAP reclaims unused space; it is not a diagnostic repair for port resets or failed reads. Resetting a counter would remove evidence, not fix the problem. No cleanup or error-counter clearing was performed.

## Concrete next diagnostic

Independent direct SMART collection requires a Linux live session on the physical host, using its existing SATA connections. This entails a planned outage for the VMs and a physical boot action. An offline collection/test is not authorized merely by this plan; do not reboot or alter boot settings automatically.

1. Confirm current recovery coverage. The verified APP01 preboot application/SQL copy on V28CM02 is targeted recovery, not a full backup/restore test for every VM.
2. Record VM states and shut down workloads gracefully in the established domain shutdown order. Do not force power operations or remove any datastore extent.
3. At the physical host, boot a trusted Linux live/rescue environment that supplies smartmontools. Keep the five existing SSDs and their partitions unmounted; do not initialize/import/repair filesystems or accept a data-wipe option.
4. Run the prepared [offline collector](../../scripts/security/offline-smart-verify.py) as root. It checks the physical model, requires all five exact serials and refuses mounted devices or active holders. Default operation only collects full smartctl -x JSON. Logs go to /run in RAM, not to the SSDs.
5. Review the actual E9/E8/F1/C7 values and full logs. If appropriate, run the script with --start-short followed by ONE exact serial. It starts only a background short self-test, then exits. Wait the drive-reported interval and rerun collection to read the result. Do not start the next drive's test until the preceding result is assessed. No extended scan or write test is part of this plan.
6. Copy the reports from RAM to V28CM02 before leaving the live session. Retain all original disks. If errors persist, inspect/reseat or replace SATA data/power connections during the maintenance window and isolate by port/cable before attributing every failure to NAND wear. Physical changes require their own recorded mapping and follow-up checks.
7. Boot the original ESXi installation, verify all original extents and VMs, and recheck application, directory, mail, backup and game dependencies.

Prepared command after the host has been put into the approved offline diagnostic session:

```sh
sudo python3 offline-smart-verify.py
```

Optional one-drive short test (after reviewing collection):

```sh
sudo python3 offline-smart-verify.py --start-short PHYM816201EH1P9DGN
```

References: [Intel S4500/S4600 specification](https://media.s-bol.com/mY0xM82pMvkr/original.pdf), [smartctl manual](https://manpages.debian.org/trixie/smartmontools/smartctl.8.en.html), [Broadcom SMART interface](https://knowledge.broadcom.com/external/article?legacyId=2040405), [Dell SSD erase behavior](https://www.dell.com/support/kbdoc/en-us/000150908/data-removal-processes-for-a-solid-state-hard-drive).