# ATM10 Async clone test — 12 November 2026

Owner explicitly requested cloning the current world and testing Async. Completed22:17–22:37UTC (17:17–17:37America/New_York). **Test completed; Async was not installed on the live server. No performance benefit was demonstrated.**

## Snapshot and isolation

Live Pelican server3 / UUID94bae58b-8e5f-488c-9e25-8bc26872f0d4: Minecraft1.21.1, NeoForge21.1.265,468mod jars. Copied the complete~8.2GiB installation, including~6.6GiB current world. Initial rsync ran while online; final synchronization followed confirmed save-off and save-all flush. Live automatic saving was disabled22:22:03UTC and restored22:22:09UTC. A finally block and recovery timer protected save restoration. Live process StartedAt2026-11-12T03:43:06.891823514Z remained unchanged.

Root-only working directory on GAME01: **/var/backups/skygrid/async-test-20261112**:
- seed/: pristine cloned installation.
- baseline/: independent copy without Async.
- async/: independent copy with Async, retained after its save/reopen tests.
- baseline.console.log, async.console.log, reopen.console.log, results.json, comparison.json, validation.json, mod-metadata.json and run-tests.py.

Approximately24GiB retained; filesystem95/193GiB used,98GiB available afterward. These copies share the host/storage and are not an independent hardware recovery backup. No world, private player data or raw recordings uploaded to an external service or Git.

Standalone test containers skygrid-async-test-baseline, skygrid-async-test-async and skygrid-async-test-reopen ran sequentially, **network none, no published ports**, no restart policy, all capabilities dropped, no-new-privileges, non-root997:988. Each used the same cached Java image as production (sha256:248df18fb3db7882ed65edb0c7e7b0151c5143332bd90d6ccf2d29566eb8a75d),2CPU quota,10GiB memory/swap ceiling, Java-Xms512M-Xmx8G and ActiveProcessorCount2. No live files were mounted. Test server-port25567 was confined to its isolated network namespace.

## Candidate and test procedure

Official [Async0.2.0+alpha-1.21.1 NeoForge build](https://modrinth.com/mod/async/version/pP8zrgTu),339,507bytes, downloaded from Modrinth and checked against published SHA512:
73ebe65ddc0ef6e2a6cbbaeee91b7beada7e70f45f334cde8fad9f6fe88b1489244747577c31d1ebb804cf5383e0b87e845ad153e50362f9b74c1d3941c42161.

No Moonrise/OpenPartiesAndClaims declared incompatibility was present. Added only the Async jar to its clone (469jars). Generated config/async.toml: disabled=false,maxThreads=-1(auto),enableAsyncSpawn=true,enableAsyncRandomTicks=false; TNT,XP orbs,item entities and Create namespace remain synchronous. **Two Async-Tick-Pool workers were observed, both with accumulated CPU time**, confirming real parallel entity processing.

Both copies loaded the same two previously explored overworld regions around recent player positions using test-only forceload commands. Collected seven TPS queries over~90seconds, including initial load/warmup, and entity counts. Then save-all flush and graceful stop. Reopened the Async-saved world with Async still installed, ran another~30seconds and saved/stopped again. The reopened world retained test forceload data; it was not a second pristine baseline comparison.

## Results

| Check | Baseline | Async |
| --- | --- | --- |
| Full pack/world startup | Passed | Passed |
| Final three tick-time samples |14.834,12.569,12.079ms|19.966,14.901,14.400ms|
| Median of final three |**12.569ms**|**14.901ms**|
| TPS after warmup |20|20|
| Loaded-region entities |128–129|127–128|
| Initial load spike |146.171ms,6.841TPS|149.894ms,6.671TPS|
| Initial keep-up warnings |2|2|
| Save + graceful stop |Passed,exit0|Passed,exit0|
| Saved-world reopen |Not separately tested|Passed;second save/stop exit0|

Async's final-three median was~18.6%higher (slower) in this short shared-host comparison. This is **no demonstrated improvement**, not a statistically controlled prediction for every production workload. Initial zero-ms TPS readings were uninitialized warmup values and excluded from the final-three comparison.

No Async-specific runtime tick exception or crash report was observed in the first run. Both logs include the same pre-existing pack/data errors and failed internet-fetch requests due to network isolation; do not label the entire logs error-free. The initial broad async_errors collector included an informational "Waiting for Async tickPool to shutdown" line; that line is a normal shutdown message, not an error.

After reopen, the Async world had2195nonempty region files and576722allocated chunk records, with zero out-of-bounds region-header locations. level.dat decompresses as a valid gzip/NBT compound. The18731empty region files already existed in the seed and are not evidence of Async corruption; trailing partial sectors must be rounded up when validating allocated bounds. These structural checks and successful reopen do not validate every inventory, quest, machine interaction or mod behavior.

All three test containers are now **stopped,exit0**, still network-isolated with no published ports. Live ATM10/public25565 responds1.21.1 with one player; BRC LAN/public25566 responds26.3. Live start time unchanged; no Async jar in live mods; saving restored. Affected ESXi SSD1EH counters remain64failed commands/31reads/31writes.

## Decision and limits

**Retain the offline clone and evidence; do not deploy Async to production on these results.** It enables multithreaded entity work, but this sample provided no speed gain.

This was a short headless compatibility/performance smoke test with~128loaded entities and no connected test players. The live lag profile involved~319entities plus active machines/player block exchanges. Tests shared the GAME01 VM with production, so cache/JIT warmup, live activity and scheduling vary. It does not establish long-term safety, full ATM10 compatibility or behavior under actual player/farm/quarry load. Source-world machines, inventories, player permissions and public routes were not altered. No further installation or deletion is implied.

For any future test, preserve seed and verify live state first. Use the recorded isolated runner/settings; do not start a retained clone on public25565 or mount the live volume. Do not restore the whole test world over current player progress.
