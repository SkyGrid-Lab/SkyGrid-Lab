# ESXi physical cutover handoff — 2026-12-26

The owner authorized a graceful ESXI01 shutdown. All 11 production VMs were already powered off and there were no running ESXi tasks. The first shutdown request was rejected because the host was not in maintenance mode. No force was used. ESXI01 then entered maintenance mode and the graceful shutdown task succeeded.

Receipt: `esxi-graceful-shutdown-raid5-20261226-030817.json`. The latest read-only check could no longer reach ESXi HTTPS on port 443. This supports the completed shutdown task, but does not independently prove the chassis is electrically isolated.

No SATA cables were moved and no RAID or VMFS initialization occurred. Before touching a cable, verify the host fans and indicators have stopped and switch off or disconnect AC power to remove standby power.

The four intended DATASTORE serials are `PHYM8162006C1P9DGN`, `PHYM816200CQ1P9DGN`, `PHYM816200E61P9DGN` and `PHYM816201EH1P9DGN`. The boot SSD and F: recovery drive are excluded. After the physical cable move, identify the same four serials in MegaRAID and verify supported drive/controller compatibility before initialization. One source SSD exceeded its recorded error baseline. Preserve the old datastore and replace the affected drive before RAID creation if feasible.

Current recovery scope is 11 of 11 VMs. Full native packages are 10 of 11. UTIL has its current system and selected data recovery. Full-domain boot, real domain permissions and Veeam configuration import remain unverified. Migration readiness remains false.
