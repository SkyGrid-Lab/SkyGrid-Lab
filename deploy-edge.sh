#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y wireguard nftables fail2ban unattended-upgrades caddy curl jq

install -d -m 700 /etc/wireguard
install -m 600 /tmp/skygrid-edge01-wg.private /etc/wireguard/private.key
EDGE_PRIVATE_KEY="$(tr -d '\r\n' </etc/wireguard/private.key)"
{
  printf '%s\n' '[Interface]' 'Address = 10.90.0.1/24' 'ListenPort = 51820' 'MTU = 1420'
  printf 'PrivateKey = %s\n' "$EDGE_PRIVATE_KEY"
  printf '%s\n\n' 'SaveConfig = false'
  printf '%s\n' '[Peer]' '# SKYGRID-UTIL01' 'PublicKey = pNVBcolMbFMwVc/eWk1X0EdWEVmvXIFwtwBIXUr9XBA=' 'AllowedIPs = 10.90.0.2/32' 'PersistentKeepalive = 25'
} >/etc/wireguard/wg0.conf
chmod 600 /etc/wireguard/wg0.conf

cat >/etc/sysctl.d/99-skygrid-edge.conf <<'EOF'
net.ipv4.ip_forward=1
net.ipv6.conf.all.forwarding=1
EOF
sysctl --system >/dev/null

cat >/etc/nftables.conf <<'EOF'
#!/usr/sbin/nft -f
flush ruleset

table inet skygrid_filter {
  chain input {
    type filter hook input priority filter; policy drop;
    ct state invalid drop
    ct state established,related accept
    iifname "lo" accept
    ip protocol icmp accept
    ip6 nexthdr icmpv6 accept
    tcp dport { 22, 80, 443 } accept
    udp dport { 443, 51820 } accept
  }

  chain forward {
    type filter hook forward priority filter; policy drop;
    ct state invalid drop
    ct state established,related accept
    iifname "wg0" oifname "enp0s6" accept
    iifname "enp0s6" oifname "wg0" udp dport 443 ip daddr 10.90.0.2 accept
  }
}

table ip skygrid_nat {
  chain prerouting {
    type nat hook prerouting priority dstnat; policy accept;
    iifname "enp0s6" udp dport 443 dnat to 10.90.0.2:443
  }

  chain postrouting {
    type nat hook postrouting priority srcnat; policy accept;
    ip saddr 10.90.0.0/24 oifname "enp0s6" masquerade
    oifname "wg0" udp dport 443 ip daddr 10.90.0.2 masquerade
  }
}
EOF

cat >/etc/caddy/Caddyfile <<'EOF'
{
  email hunter@skygridlab.com
  servers {
    protocols h1 h2
  }
}

edge01.skygridlab.com {
  encode zstd gzip
  header {
    Content-Type "application/json"
    Strict-Transport-Security "max-age=31536000; includeSubDomains"
    X-Content-Type-Options "nosniff"
    X-Frame-Options "DENY"
    Referrer-Policy "strict-origin-when-cross-origin"
  }
  respond `{"service":"SKYGRID-EDGE01","status":"online","transport":"wireguard+quic"}` 200
}
EOF

caddy fmt --overwrite /etc/caddy/Caddyfile
caddy validate --config /etc/caddy/Caddyfile

cat >/etc/fail2ban/jail.d/skygrid.local <<'EOF'
[sshd]
enabled = true
bantime = 1h
findtime = 10m
maxretry = 5
backend = systemd
EOF

systemctl enable --now wg-quick@wg0
systemctl enable --now nftables
systemctl enable --now fail2ban
systemctl enable --now caddy
systemctl restart systemd-resolved

rm -f /tmp/skygrid-edge01-wg.private

echo '=== SKYGRID EDGE DEPLOYMENT ==='
systemctl is-active wg-quick@wg0 nftables fail2ban caddy systemd-resolved
wg show
nft list ruleset
ss -lntup | grep -E ':(22|80|443|51820)\\b' || true
getent hosts auth.us-ashburn-1.oraclecloud.com | head -1
