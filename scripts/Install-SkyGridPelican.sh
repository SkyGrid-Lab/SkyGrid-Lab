#!/bin/bash
set -euo pipefail
cloud-init status --wait
test ! -e /var/www/pelican/artisan || { echo 'Panel already present; inspect before rerunning'; exit 1; }
install -d /var/www/pelican /etc/pelican /var/lib/pelican/volumes /var/lib/pelican/backups /var/run/wings /root/skygrid-pelican
cd /root/skygrid-pelican
curl -fL --retry 3 -o panel.tar.gz https://github.com/pelican/panel/releases/download/v1.0.0-beta38/panel.tar.gz
curl -fL -o checksum.txt https://github.com/pelican/panel/releases/download/v1.0.0-beta38/checksum.txt
sha256sum -c checksum.txt
tar -xzf panel.tar.gz -C /var/www/pelican
cd /var/www/pelican
COMPOSER_ALLOW_SUPERUSER=1 composer install --no-dev --optimize-autoloader --no-interaction
cp .env.example .env
python3 - <<'PY'
from pathlib import Path
p=Path('.env');s=p.read_text()
values={'APP_NAME':'"SkyGrid Games"','APP_URL':'https://games.skygridlab.com','APP_ENV':'production','APP_DEBUG':'false','DB_CONNECTION':'sqlite','DB_DATABASE':'/var/www/pelican/database/database.sqlite','CACHE_STORE':'file','SESSION_DRIVER':'file','QUEUE_CONNECTION':'database','SESSION_SECURE_COOKIE':'true','TRUSTED_PROXIES':'192.168.1.155'}
import re
for k,v in values.items():
 s=re.sub(r'^'+k+r'=.*$',k+'='+v,s,flags=re.M) if re.search(r'^'+k+'=',s,re.M) else s+'\n'+k+'='+v+'\n'
p.write_text(s)
PY
touch database/database.sqlite
php artisan p:environment:setup --no-interaction
php artisan migrate --seed --force
chmod 640 .env
chown -R www-data:www-data /var/www/pelican
cp .env /root/skygrid-pelican/panel.env.backup
chmod 600 /root/skygrid-pelican/panel.env.backup
cat >/etc/nginx/sites-available/pelican.conf <<'CONF'
server {
 listen 80;
 server_name games.skygridlab.com;
 root /var/www/pelican/public;
 index index.php;
 client_max_body_size 100m;
 add_header X-Content-Type-Options nosniff;
 location / { try_files $uri $uri/ /index.php?$query_string; }
 location ~ \.php$ {
  include fastcgi_params;
  fastcgi_pass unix:/run/php/php8.3-fpm.sock;
  fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
  fastcgi_param HTTPS on;
  fastcgi_param HTTP_PROXY "";
  fastcgi_param PHP_VALUE "upload_max_filesize=100M \n post_max_size=100M";
 }
 location ~ /\. { deny all; }
}
CONF
unlink /etc/nginx/sites-enabled/default
ln -s /etc/nginx/sites-available/pelican.conf /etc/nginx/sites-enabled/pelican.conf
nginx -t
systemctl reload nginx
cat >/etc/systemd/system/pelican-queue.service <<'UNIT'
[Unit]
Description=SkyGrid Pelican queue
After=network.target
[Service]
User=www-data
Group=www-data
WorkingDirectory=/var/www/pelican
ExecStart=/usr/bin/php /var/www/pelican/artisan queue:work --sleep=3 --tries=3
Restart=always
RestartSec=5
[Install]
WantedBy=multi-user.target
UNIT
echo '* * * * * www-data /usr/bin/php /var/www/pelican/artisan schedule:run >> /dev/null 2>&1' >/etc/cron.d/skygrid-pelican
systemctl daemon-reload
systemctl enable --now pelican-queue
curl -fL --retry 3 -o /usr/local/bin/wings https://github.com/pelican/wings/releases/latest/download/wings_linux_amd64
chmod 755 /usr/local/bin/wings
/usr/local/bin/wings version
echo 'Panel files, database, queue and Wings binary ready; admin/node configuration pending.'
