#!/bin/sh
set -eu
iptables -C DOCKER-USER -i wg0 -p tcp -m conntrack --ctorigdstport 13082 ! -s 10.90.0.1 -j DROP 2>/dev/null || iptables -I DOCKER-USER 1 -i wg0 -p tcp -m conntrack --ctorigdstport 13082 ! -s 10.90.0.1 -j DROP
