# ATM10 lag investigation — 11 November 2026 UTC

Checked00:49–00:54UTC (10November19:49–19:54America/New_York), following owner report of severe Minecraft lag. Both server processes were checked because the report did not identify which one. No gameplay settings, machines, entities, allocation limits, or player permissions were changed; no restart.

## Findings

ATM10 server3 shows genuine intermittent server-tick stalls: five warnings00:39:40–00:42:09UTC,2191–4074ms /43–81ticks behind. Later live queries recovered to20TPS,39.048 then46.760ms/tick; the20TPS budget is50ms. Overworld34.124 then39.392ms accounts for most work. This establishes real game-thread pressure; the exact earlier spike was not captured in the later profiles.

Two bounded45second local Java Flight Recorder profiles were taken without uploading world/player data to a third-party profiler. The second contains2454 Server-thread samples. Inclusive stack categories: entity ticking45.2%, RFTools Builder13.2%, loot modification11.0%, Building Gadgets3.0%. Categories overlap and are not additive. Full stacks show RFTools Builder shape-card quarryBlock/commonQuarryBlock/clearOrDirtBlock, and Building Gadgets Exchanger use/exchange plus loot calculation. These are observed contributors, not proof of a single defective mod. Entity AI, collision and fluid checks are prominent. Overworld contained319 entities at00:52:55UTC, including31chickens,7cows,9sheep,5bats,15zombies,15skeletons and40item entities. No entities were removed.

Java heap~2.7GiB used of7.5GiB committed at the sample; GAME01~20GiB available RAM, no swap/ballooning, no OOM. ATM10 cgroup has no CPU quota/throttling. CPU use~79–96% of one logical core during initial checks; VM has4vCPUs. Host CPU40–56%; GAME01 CPU-ready aggregate262–388ms per20s (about0.33–0.49% per vCPU); no co-stop. Extra general RAM/vCPU capacity is not the indicated immediate remedy.

Profile GC pauses were~20–126ms, not multi-second stop-the-world pauses. Concurrent G1Old duration5–6s is not equivalent to a5–6s game freeze. Code cache compilation enabled, full_count0. No available JFR recordings remained after automatic completion.

Storage: GAME01 filesystem37% used,123GiB free; sampled sda writes0.5–4ms and0%iowait. Known ESXi SSD1EH64failed commands/31reads/31writes unchanged. Hardware concern persists, but these samples do not link it to current lag.

Network: eight actual Minecraft ping/pong probes per route, zero failures. LAN pong median0.34ms (0.19–0.48); public gateway median61.95ms (54.23–68.03). TCP public median62.41ms, status response72.85ms. These are workstation-to-gateway samples, not an independent off-site ISP measurement and not evidence about a particular player's Wi-Fi. They do not explain the logged2–4s server stalls.

BRC server6 was idle/paused empty with~714MiB memory,0.16%CPU and no keep-up warnings. Its tick-query response was not emitted while paused; do not claim measured BRC TPS. No evidence that the second server is consuming substantial resources.

## Practical next steps

The strongest current diagnosis is ATM10 overworld main-thread workload with limited tick headroom, including mobs, active Builder quarrying and Exchanger operations. Confirm the reported server/player symptoms if they differ.

For a controlled comparison, pause the active RFTools Builder quarry and avoid large Exchanger operations, then remeasure ticks while the same players remain in place. Reduce simultaneous loaded mob/farm work or forced chunks based on a measured comparison. A lower simulation distance may reduce entity work if needed, but affects gameplay and should be a deliberate scoped change. Do not kill entities, disable mods, edit machine blocks or restart a live server merely to hide the symptom. No claim of a completed lag fix.

Root-only profiles retained at /var/backups/skygrid/lag-20261111/first.jfr (7,791,407bytes) and second.jfr (8,430,365bytes) on GAME01. No secrets or raw recordings committed.
