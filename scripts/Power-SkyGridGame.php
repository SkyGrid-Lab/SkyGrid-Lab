<?php
require '/var/www/pelican/vendor/autoload.php';
$app=require '/var/www/pelican/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
$server=App\Models\Server::where('name',$argv[1])->firstOrFail();
if (!in_array($argv[2],['start','stop'],true)) throw new RuntimeException('Unsupported action');
$response=$app->make(App\Repositories\Daemon\DaemonServerRepository::class)->setServer($server)->power($argv[2]);
echo $server->name.' '.$argv[2].' HTTP '.$response->status().PHP_EOL;
