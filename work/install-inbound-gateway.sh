#!/bin/bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
printf 'postfix postfix/mailname string edge01.skygridlab.com\npostfix postfix/main_mailer_type string No configuration\n' | debconf-set-selections
apt-get update -qq
apt-get install -y -qq postfix rspamd redis-server
install -d -m 700 /root/skygrid-inbound-backup
cp -a /etc/postfix/main.cf /root/skygrid-inbound-backup/main.cf.original 2>/dev/null || true
cp -a /etc/nftables.conf /root/skygrid-inbound-backup/nftables.conf.original
cat >/etc/postfix/main.cf <<'EOF'
compatibility_level = 3.6
myhostname = edge01.skygridlab.com
mydomain = skygridlab.com
myorigin = $myhostname
inet_interfaces = all
inet_protocols = ipv4
mydestination = localhost
mynetworks = 127.0.0.0/8
relay_domains = skygridlab.com
relay_recipient_maps = hash:/etc/postfix/relay_recipients
relay_transport = relay:[10.90.0.2]:2526
smtp_fallback_relay = [10.90.0.2]:2527
smtpd_relay_restrictions = reject_unauth_destination
smtpd_recipient_restrictions = reject_non_fqdn_recipient, reject_unknown_recipient_domain, reject_unlisted_recipient
smtpd_helo_required = yes
smtpd_sender_restrictions = reject_non_fqdn_sender
smtpd_tls_security_level = may
smtpd_tls_cert_file = /etc/postfix/tls/fullchain.pem
smtpd_tls_key_file = /etc/postfix/tls/privkey.pem
smtpd_tls_protocols = >=TLSv1.2
smtp_tls_security_level = verify
smtp_tls_CAfile = /etc/ssl/certs/ca-certificates.crt
smtp_tls_verify_cert_match = mail.skygridlab.com
smtp_tls_loglevel = 1
smtpd_tls_loglevel = 1
smtp_tls_protocols = >=TLSv1.2
smtpd_milters = inet:127.0.0.1:11332
milter_default_action = tempfail
milter_protocol = 6
message_size_limit = 26214400
maximal_queue_lifetime = 3d
bounce_queue_lifetime = 1d
disable_vrfy_command = yes
smtpd_client_connection_count_limit = 20
smtpd_client_message_rate_limit = 60
EOF
cat >/etc/postfix/relay_recipients <<'EOF'
administrator@skygridlab.com OK
hunter.adams.da@skygridlab.com OK
hunter.adams@skygridlab.com OK
hunter.riddle@skygridlab.com OK
hunter@skygridlab.com OK
postmaster@skygridlab.com OK
EOF
postmap /etc/postfix/relay_recipients
install -d -m 700 /etc/postfix/tls
cat >/usr/local/sbin/skygrid-smtp-certificate <<'EOF'
#!/bin/bash
set -euo pipefail
source=/var/lib/caddy/.local/share/caddy/certificates/acme-v02.api.letsencrypt.org-directory/edge01.skygridlab.com
if ! cmp -s "$source/edge01.skygridlab.com.crt" /etc/postfix/tls/fullchain.pem; then
 install -m 644 "$source/edge01.skygridlab.com.crt" /etc/postfix/tls/fullchain.pem
 install -m 600 "$source/edge01.skygridlab.com.key" /etc/postfix/tls/privkey.pem
 if systemctl is-active --quiet postfix; then postfix reload; fi
fi
EOF
chmod 700 /usr/local/sbin/skygrid-smtp-certificate
/usr/local/sbin/skygrid-smtp-certificate
printf '17 * * * * root /usr/local/sbin/skygrid-smtp-certificate\n' >/etc/cron.d/skygrid-smtp-certificate
printf 'bind_socket = "127.0.0.1:11332";\nmilter = yes;\n' >/etc/rspamd/local.d/worker-proxy.inc
printf 'servers = "127.0.0.1";\n' >/etc/rspamd/local.d/redis.conf
rspamadm configtest
systemctl enable --now redis-server rspamd postfix
postfix check
postfix reload
python3 - <<'PY'
from pathlib import Path
p=Path('/etc/nftables.conf')
s=p.read_text()
marker='tcp dport { 22, 80, 443 } accept'
if marker not in s: raise SystemExit('Unexpected firewall config; no change made')
s=s.replace(marker,'tcp dport { 22, 25, 80, 443 } accept')
Path('/tmp/skygrid-nft-inbound.conf').write_text(s)
PY
nft -c -f /tmp/skygrid-nft-inbound.conf
nft add rule inet skygrid_filter input tcp dport 25 accept
install -m 644 /tmp/skygrid-nft-inbound.conf /etc/nftables.conf
ss -lnt 'sport = :25'
postconf myhostname relay_domains relay_recipient_maps smtp_tls_security_level smtp_tls_verify_cert_match smtp_fallback_relay
