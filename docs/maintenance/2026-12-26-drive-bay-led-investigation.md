## Owner-identified tray — 26 December 2026

The owner identified the installed trays using [eBay item298557725606](https://www.ebay.com/itm/298557725606). Its title/MPN identify a Precision T5820/T7820/T7920-compatible 1B51FK200-600 tray (item specifics also list1B51FK700-600), for2.5/3.5-inch drives. The listing includes one caddy and four screws; inspected product photos show the passive mechanical carrier with no visible LED circuit board or electrical connector. This identifies the tray style, not the installed rear bay/backplane electronics. No tray removal is needed just to establish this carrier model. Still require a photo of the stationary connectors/board behind the drive bays and any part labels to determine the LED hardware/signaling path. No hardware replacement, LED setting or hot-swap support has been verified.

# Drive-bay activity LED investigation — 26 December 2026

Status: **pending physical bay/backplane identification; LED function not enabled or verified**.

The owner requested functional activity lights on every hot-swappable drive bay and authorized the necessary work. Their corrected observation is that **none worked before RAID and none have been seen working after RAID**; the earlier “some bays work” answer was explicitly withdrawn.

## Live read-only findings at 16:10:53 UTC

- Host is a Dell Precision5820 Tower, ESXi build24784741, outside maintenance mode.
- MegaRAID9341-8i is the four-member RAID5 controller on vmhba2, using lsi_mr3 driver7.718.02.00. Logical device identity remains naa.600605b00b778aa032c1f14a0c19d38b.
- The current inventory exposes the RAID logical disk and separate Samsung boot disk; no enclosure/SES LUN is exposed in that inventory. This does not prove that the physical bays lack a backplane.
- RAID counters remain at5 failed commands and zero failed reads/writes/blocks, consistent with the earlier same-day checks.
- The installed-package inventory contains VMware's LSI drivers and lsuv2 plugin, but no StorCLI/PercCLI/MegaCLI management package. A separately staged executable was not ruled out. ESXi shell and SSH are off.
- ESXi's “IsRemovable=false” belongs to the **logical RAID volume**. It is not evidence that an individual physical bay does or does not support hot-swap.

## Hardware dependency

Dell's Precision5820 documentation describes carrier activity/status indicators as requiring the appropriate backplane. A matching [Dell community investigation](https://www.dell.com/community/en/conversations/precision-fixed-workstations/precision-5820-fixed-workstation-drive-carrier-status-lights-not-functioning/647fa3b0f4ccf8a8de9a129c) reports passive SATA carriers without an LED light source; a later contributor built a custom board to add the missing hardware. These community observations are not confirmation of this host's installed parts. Dell's [storage upgrade guide](https://www.dell.com/support/kbdoc/en-us/000146243/upgrading-storage-in-the-dell-precision-5820-7820-7920-tower-workstations) also distinguishes SATA/SAS and NVMe bay hardware and controller-specific cabling. An NVMe-only backplane must not be assumed suitable for these SATA RAID members.

Broadcom documents a controller drive-activity LED setting and separate locate functions in its [12Gb/s MegaRAID SAS Software User Guide](https://docs.broadcom.com/doc/pub-005681). The [Broadcom locate guidance](https://www.broadcom.com/support/knowledgebase/1211161497179/locate-and-identify-drives-in-an-enclosure-or-backplane-with-act) describes identifying a drive using enclosure/backplane lights. A controller setting cannot supply a missing light source or missing signal wiring. Activity, fault/status and locate are separate behaviors.

The existing card/breakout-cable photos do not show the backs of the installed drive bays or their board/part labels. The installed carrier/backplane electronics and activity/sideband path therefore remain **unknown**. No replacement part has been selected and no electrical modification is recommended from the present evidence.

## Next required evidence and implementation

Obtain clear photos of the rear connections behind the front drive bays, any backplane board/part labels, and the complete installed RAID-to-bay cable including any small sideband connector. Do not disconnect or pull an array member to gather this evidence.

Then establish whether the bays have actual LEDs and compatible SATA/SAS backplane signaling. If hardware is present, use a supported controller-management path to read existing LED/backplane settings, preserve them, and enable only the applicable activity function. Verify slot-to-serial mapping, each drive's visible activity during ordinary I/O, and timed locate/stop-locate behavior with an observer at the chassis. If hardware is missing, identify a mechanically/electrically compatible LED-equipped solution and its exact cabling before arranging installation. Independently validate hot-swap support; removable carriers alone are insufficient.

No controller/driver/firmware/BIOS/storage setting, service, array member, guest power state or host security setting changed during this investigation. No artificial write load or drive-removal test was run. Existing recovery and SSD-health gates remain in effect. Evidence: local resume-20261224/drive-led-preflight-20261226.json.
