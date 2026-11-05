# Minecraft modpack recovery — 5 November 2026 UTC

User selected ATM10 8.5 (4 November evening, America/New_York). Target: GAME01 Java server under Pelican, Minecraft 1.21.1 / NeoForge 21.1.265. Clients must also use ATM10 8.5.

## Cause and repair

The install record said 8.4, but /mods held 569 JARs from several releases. Ars Nouveau 5.13.4 could not load the leftover Ars Polymorphia 1.0.3 mixin. The official [8.4 → 8.5 changelog](https://github.com/AllTheMods/ATM-10/blob/main/changelogs/CHANGELOG-ATM10-8.4-8.5.md) upgrades Ars Nouveau and removes Ars Polymorphia. The update plugin skipped directory deletion when “Delete existing files” was off, overlaying the new pack onto old mods. The ATM launcher also restarted Java internally after it exited, obstructing normal panel stop/restore.

- Stopped only the affected container using SIGTERM, without forced termination. Preserved the full original mods directory and made a stopped world/config/state archive before changing pack files.
- Downloaded official [ServerFiles-8.5.zip, CurseForge file 9431427](https://www.curseforge.com/minecraft/modpacks/all-the-mods-10/files/9431427). Verified published SHA1 and MD5, then verified every installed JAR against the archive CRC. Installed its exact 468-JAR set; 101 stale extras removed from the active set but retained in recovery storage. The official pack itself contains two ComputerCraft versions; no claim of zero duplicate mod IDs.
- Applied pack-provided recipes/defaults/datapacks/quest changes. Preserved world, player data, server properties, access lists and custom mod settings. Preserved the previous quest-definition directory, then installed the official directory cleanly to remove stale migration collisions; quest progress in the world was not replaced.
- Set Pelican startup to `bash run.sh nogui`, with `exec java` in run.sh, so panel stop controls the actual Java process.
- Patched ModpackInstallService.php: overlay updates rename the previous /mods into a recovery directory before extraction, refusing to overwrite an existing recovery directory; ATM10 launchers receive ATM10_RESTART=false. Other launchers retain their prior behavior. PHP syntax and isolated tests passed for mods-only rename, no-mod no-op, collision refusal, HTTP error propagation and launcher selection. Gracefully recycled queue workers.
- Corrected panel install record and on-disk metadata to 8.5 after successful validation.

## Validation

First start reached Done at 02:34:04 UTC and answered a Minecraft status handshake (1.21.1 protocol 767, zero players). Normal Pelican stop saved all dimensions at 02:35:42 UTC and exited 0 at 02:35:44 UTC; no OOM or inner restart. Second start began 02:36:50 UTC. Second start reached Done at 02:39:08 UTC and again answered the status handshake (zero players); all 468 mod CRCs matched and there were zero quest migration collisions.

The aggregate monitoring API could not be validated: certificate trust failed from UTIL01 and the direct administrative request timed out. No TLS bypass or monitoring configuration change was made; this is a separate follow-up.

Panel HTTPS302 and Wings HTTPS401 (expected unauthenticated response) passed with certificate verification. Wings, queue, nginx, Docker and Wazuh agent active. Server readiness/status and graceful world saving are verified; an actual client gameplay login remains for the user.

## Recovery and limits

Root-only GAME01 directory: `/var/backups/skygrid/minecraft-recovery-20261105`. It contains original mods, prior quest definitions, startup/panel/plugin metadata and the world-state archive. Do not publish runtime config or the full container inspection.

- world-state.before.tgz: 5,397,357,931 bytes; SHA256 `0792342254899cb1be2839d03ddbaeb417a8810c5c30b9883f19e68986f59009`; archive listing passed.
- Official ZIP SHA1 `e902796543ff6dd96bc10fa240f98752784ad3e9`, MD5 `94fc225428c18a8b51a2367f0bef4245`, SHA256 `dfb34538715589f354c370101ffab3cbb2c3c8dcbc1dac6e382e8560b4a6db06`.
- World level.dat, properties and access-list hashes were unchanged across pack application. Later normal startup/saving naturally updates world data.
- This backup shares the ESXi storage failure domain; it is not independent hardware recovery. The existing physical-storage incident remains open.
- The deployed source patch is retained at [modpack-manager-atm-update-repair-20261105.patch](../../config/patches/modpack-manager-atm-update-repair-20261105.patch). Upstream plugin updates can overwrite the local patch. Recheck those behaviors after updating the plugin. Recovery mod directories consume space; review retention only after successful future updates.
- Rollback must be done with the Java server gracefully stopped. Preserve current world first; restore the matching original world/config/mods/startup together, since newer mods can migrate saved data. Never put old mods over a world already migrated to newer versions without its matching backup.
