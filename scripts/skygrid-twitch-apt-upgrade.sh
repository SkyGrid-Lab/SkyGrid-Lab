#!/bin/sh
set -eu
export DEBIAN_FRONTEND=noninteractive
exec 9>/run/skygrid-apt-maintenance.lock
flock -n 9 || exit 0
apt-get -o DPkg::Lock::Timeout=600 update
apt-get -y -o DPkg::Lock::Timeout=600 -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold upgrade
