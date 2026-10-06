<?php
require '/var/www/pelican/vendor/autoload.php';
$app=require '/var/www/pelican/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
foreach (App\Models\Server::all() as $server) {
 if ($server->status !== null) throw new RuntimeException($server->name.' installation is not complete');
 $base='/var/lib/pelican/volumes/'.$server->uuid;
 if ($server->name==='SkyGrid Java') {
  file_put_contents($base.'/eula.txt',"# Accepted by owner approval 2026-10-05\neula=true\n");
  if (!file_exists($base.'/server.properties')) file_put_contents($base.'/server.properties',"motd=SkyGrid Lab - Your lab, one signal away\nonline-mode=true\nmax-players=20\nview-distance=8\nsimulation-distance=6\nserver-port=25565\nenable-rcon=false\ngamemode=survival\n");
 }
 $response=$app->make(App\Repositories\Daemon\DaemonServerRepository::class)->setServer($server)->power('start');
 echo $server->name.' start request HTTP '.$response->status().PHP_EOL;
}
