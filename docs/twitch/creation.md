# TWITCH01: two-account Twitch Drops Miner

VM: TWITCH01 on HOMELAB / vsanDatastore / VM Network.
Ubuntu 24.04 LTS, 2 vCPUs, 2 GB RAM, 24 GB disk.

Each account has its own persistent data and log volumes. Open http://192.168.1.35:8080 for account 1 and http://192.168.1.35:8081 for account 2. Sign into a different Twitch account in each miner. If Twitch automatically selects the same account, use separate browser profiles or a private window for the second authorization.

Administration: open the VM console in vCenter, log in as ubuntu using the password you set, and change the initial password when prompted.

Run these commands inside the Linux VM:

```sh
cd /opt/twitch-drops-miner
# Status
sudo docker compose ps
# Restart both miners
sudo docker compose restart
# Update both miners
sudo docker compose pull
sudo docker compose up -d
# Restart one account
sudo docker compose restart account1
# Stop both (until manually started or VM reboot)
sudo systemctl stop twitch-drops-miner
# Start both
sudo systemctl start twitch-drops-miner
# Inspect initial setup if needed
sudo cloud-init status --long
sudo journalctl -u twitch-drops-miner --no-pager -n 50
```

The system service starts the miners on VM boot. Docker restart policies recover containers after failures. Account data survives updates and VM reboots; avoid docker compose down -v because it deletes the volumes.

The miner interfaces listen on ports 8080 and 8081 on the VM network. Keep them on your trusted home network; no router port forwarding is needed.

The original miner on the Windows PC has been stopped. Its data remains intact, but its saved login has not been migrated. Sign into each VM miner separately.

The VM received 192.168.1.35 through DHCP. Reserve that address in your DHCP server/router to keep these links stable.


## Current remote access

Miner 1: https://twitch.skygridlab.com. Miner 2: https://twitch2.skygridlab.com. Both gateways require Domain Admin MFA; the original private ports remain 8080/8081. The protected update button is not deployed yet.


## Automatic OS maintenance

skygrid-apt-maintenance.timer runs daily at 03:30 America/New_York plus up to 10 minutes jitter, with catch-up after downtime. It runs apt-get update and apt-get upgrade -y noninteractively, preserves existing configuration files, waits for apt locks, and does not automatically reboot. Inspect systemctl list-timers skygrid-apt-maintenance.timer and journalctl -u skygrid-apt-maintenance.service. Docker miner updates are separate.


Single protected update control: https://twitch.skygridlab.com/maintenance/ . Requires Domain Admin MFA and explicit confirmation; fixed both-account operation, duplicate guard, persistent-data archive and health checks. No automatic volume removal. Initial production update has not been triggered during deployment validation.

Reverse-proxy origin fix: compose.override.yaml sets PUBLIC_BASE_URL separately to https://twitch.skygridlab.com and https://twitch2.skygridlab.com. Retain this override during updates; it permits correct-origin Socket.IO and rejects other origins.
