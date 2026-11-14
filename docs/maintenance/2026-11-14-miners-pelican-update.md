# Twitch miners, Pelican and Wings update — 14 November 2026

## Result

Updated both TWITCH01 miners from 2.3.0 to **2.5.0**, GAME01 Pelican Panel from 1.0.0-rc.2 to **1.0.0-rc.3**, and Wings from 1.0.0-rc.1 to **1.0.0-rc.2**. Verified through 21:33 UTC. Both Minecraft containers retained their original IDs and start times throughout; no game or VM restart was needed.

Both miners are healthy but **Login required** was present before the update and remains afterward. Mining is not verified until the user signs in at https://twitch.skygridlab.com and https://twitch2.skygridlab.com. Public dashboard access gates return expected HTTP401.

## Installation and preservation

- Miners use pinned image rangermix/twitch-drops-miner:2.5.0, image ID sha256:81c93729ab95135dc50264be49bbbc18d418f3563ff57b4e2e73345707f9346a. Added upstream-recommended init, 30-second graceful stop and 256MiB shared memory. Existing ports, public URLs, timezone, volumes, sessions and all 16 settings were preserved. Sequential recreation, healthy checks, zero restarts/OOM at rollout verification. Latest memory approximately 376/533MiB on the unchanged 2GiB VM.
- Panel artifact SHA256 a2666a1219dfff4853412cac2882d1578f7ec13c382d8f2c9d9955d7367edfd9. Tested isolated bootstrap and migration preview before maintenance, installed locked Composer dependencies, migrated/seeded, rebuilt caches and restarted the queue worker. Production environment and all existing plugin file content hashes are unchanged.
- Wings artifact and running process executable SHA256 985189bc692d18f5f6761716b0bdb96cd331927eb01e2401ce05b7cb579ccd12. Graceful daemon restart, protected existing configuration unchanged. Running binary reports v1.0.0-rc.2.
- Preserved ATM10 panel memory16384MiB, unlimited CPU, bash run.sh nogui and persistent JAVA_TOOL_OPTIONS=-Xmx12G. BRC remains4096MiB/CPU200. Node budget22528MiB. Both backup limits6, schedules/owner notifications retained.

## Validation

Panel public HTTPS200, Wings/nginx/PHP8.4/queue active and no failed systemd units. Authenticated Panel-to-Wings API reports both servers running. LAN/public Minecraft status returned ATM10 Java1.21.1 and BRC Java26.3.

Required-TLS mail hook reapplied to the new core mail configuration. Actual authenticated SMTP connection negotiated TLSv1.2/ECDHE-RSA-AES256-GCM-SHA384 with peer and hostname verification enabled; no standalone test message sent. Implicit-TLS mode flags do not establish STARTTLS state; socket crypto metadata was checked directly.

Executed the existing BRC schedule once after updating: backup31 succeeded at21:28:10UTC,233240737bytes. Verified physical archive under /var/lib/pelican/backups/18a8958b-210c-4551-836b-11be21b3226b/a200aa15-be60-4121-b500-35d9eddda917.tar.gz, consistent with Wings' server-directory layout. ATM10 latest backup29 remains successful. This is a native backup write test, not a full restore test or independent-storage recovery.

## Recovery and limits

Root-private TWITCH01 recovery: /var/backups/skygrid/twitch-update-20261114 (compose originals, cleanly stopped data/log archives, result manifests). Old image retained as skygrid/tdm-rollback:20261114. Restore configuration/image with the preserved volumes; restore credential-bearing archives only if needed, never publish them.

Root-private GAME01 recovery: /var/backups/skygrid/pelican-update-20261114 (panel-files.before.tgz, consistent panel.before.sqlite, Wings/config originals, budgets/hash manifests and staged artifacts). Restore matching application and SQLite state together if necessary; do not overwrite later user changes blindly. These copies are on-host and do not resolve the existing independent recovery/storage gap.

An initial panel attempt automatically rolled back after an overly strict assertion rejected the existing TLS environment string "1" as non-boolean. Corrected boolean normalization, then repeated successfully; attempt1 records retained. Encryption was not disabled.

Existing plugin content remains unchanged, including the pre-existing invalid minecraft-modpack-installer manifest. No plugin upgrade or enablement was attempted. SSD remediation and remaining domain package work are outside this application update.

Upstream: [miner release](https://github.com/rangermix/TwitchDropsMiner/releases/tag/v2.5.0), [Panel release](https://github.com/pelican/panel/releases/tag/v1.0.0-rc.3), [Wings release](https://github.com/pelican/wings/releases/tag/v1.0.0-rc.2).
