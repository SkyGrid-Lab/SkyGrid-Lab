#!/bin/bash
set -euo pipefail
install -d -m 700 /opt/skygrid
cd /opt/skygrid
umask 077
if [ ! -f /etc/wireguard/wg0.conf ]; then
  key=$(wg genkey)
  printf '%s\n' "$key" | wg pubkey > /opt/skygrid/wg.public
  cat > /etc/wireguard/wg0.conf <<EOF
[Interface]
Address = 10.90.0.3/24
PrivateKey = $key
MTU = 1420
[Peer]
PublicKey = eLKJDAywqHXRNDIWYCzKyHp/qwPWyU3O9WukOPBpjgk=
AllowedIPs = 10.90.0.1/32
Endpoint = 129.213.59.247:51820
PersistentKeepalive = 25
EOF
fi
systemctl enable --now wg-quick@wg0
if [ ! -f .env ]; then
  printf 'DB_PASSWORD=%s\nNEXTCLOUD_PASSWORD=%s\nGITEA_ADMIN_PASSWORD=%s\n' "$(openssl rand -hex 32)" "$(openssl rand -hex 32)" "$(openssl rand -hex 32)" > .env
fi
install -d -m 755 trust
cp /opt/skygrid/ldap-ca.pem trust/skygrid-ldaps.crt
cat > Dockerfile.nextcloud <<'EOF'
FROM nextcloud:stable-apache
RUN apt-get update && apt-get install -y --no-install-recommends smbclient ldap-utils libsmbclient-dev $PHPIZE_DEPS && pecl install smbclient && docker-php-ext-enable smbclient && rm -rf /var/lib/apt/lists/*
COPY trust/skygrid-ldaps.crt /usr/local/share/ca-certificates/skygrid-ldaps.crt
RUN update-ca-certificates
RUN printf 'TLS_CACERT /etc/ssl/certs/ca-certificates.crt\nTLS_REQCERT demand\n' >> /etc/ldap/ldap.conf
EOF
cat > Dockerfile.gitea <<'EOF'
FROM gitea/gitea:latest
USER root
COPY trust/skygrid-ldaps.crt /usr/local/share/ca-certificates/skygrid-ldaps.crt
RUN update-ca-certificates
EOF
cat > compose.yaml <<'EOF'
services:
  db:
    image: postgres:16-alpine
    restart: unless-stopped
    environment:
      POSTGRES_USER: nextcloud
      POSTGRES_DB: nextcloud
      POSTGRES_PASSWORD: ${DB_PASSWORD}
    volumes: ["./postgres:/var/lib/postgresql/data"]
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U nextcloud"]
      interval: 10s
      timeout: 5s
      retries: 10
  redis:
    image: redis:7-alpine
    restart: unless-stopped
  nextcloud:
    build:
      context: .
      dockerfile: Dockerfile.nextcloud
    restart: unless-stopped
    depends_on:
      db:
        condition: service_healthy
    ports: ["10.90.0.3:13080:80"]
    environment:
      POSTGRES_HOST: db
      POSTGRES_USER: nextcloud
      POSTGRES_DB: nextcloud
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      REDIS_HOST: redis
      NEXTCLOUD_ADMIN_USER: skygrid-recovery
      NEXTCLOUD_ADMIN_PASSWORD: ${NEXTCLOUD_PASSWORD}
      NEXTCLOUD_TRUSTED_DOMAINS: drive.skygridlab.com
      TRUSTED_PROXIES: 10.90.0.1
      OVERWRITEHOST: drive.skygridlab.com
      OVERWRITEPROTOCOL: https
      OVERWRITECLIURL: https://drive.skygridlab.com
      PHP_MEMORY_LIMIT: 1024M
      PHP_UPLOAD_LIMIT: 2G
    volumes: ["./nextcloud:/var/www/html"]
  cron:
    build:
      context: .
      dockerfile: Dockerfile.nextcloud
    restart: unless-stopped
    entrypoint: /cron.sh
    depends_on: [nextcloud]
    volumes: ["./nextcloud:/var/www/html"]
  gitea:
    build:
      context: .
      dockerfile: Dockerfile.gitea
    restart: unless-stopped
    ports: ["10.90.0.3:13000:3000"]
    environment:
      USER_UID: 1000
      USER_GID: 1000
      GITEA__DEFAULT__APP_NAME: SkyGrid Git
      GITEA__database__DB_TYPE: sqlite3
      GITEA__server__DOMAIN: git.skygridlab.com
      GITEA__server__ROOT_URL: https://git.skygridlab.com/
      GITEA__server__DISABLE_SSH: "true"
      GITEA__security__INSTALL_LOCK: "true"
      GITEA__security__REVERSE_PROXY_LIMIT: "1"
      GITEA__security__REVERSE_PROXY_TRUSTED_PROXIES: 10.90.0.1/32
      GITEA__service__DISABLE_REGISTRATION: "true"
      GITEA__service__REQUIRE_SIGNIN_VIEW: "true"
      GITEA__service__ENABLE_NOTIFY_MAIL: "false"
      GITEA__ui__DEFAULT_THEME: gitea-dark
      GITEA__session__COOKIE_SECURE: "true"
      GITEA__other__SHOW_FOOTER_VERSION: "false"
      GITEA__actions__ENABLED: "false"
    volumes: ["./gitea:/data"]
EOF
docker compose up -d --build > /opt/skygrid/install.log 2>&1
chmod 600 .env compose.yaml
ufw default deny incoming
ufw default allow outgoing
ufw allow from 192.168.1.0/24 to any port 22 proto tcp
ufw allow from 129.213.59.247 to any port 51820 proto udp
ufw --force enable
cat /opt/skygrid/wg.public
echo 'SkyGrid app containers started'
