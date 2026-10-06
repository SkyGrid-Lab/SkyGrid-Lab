<?php
require '/var/www/pelican/vendor/autoload.php';
$app=require '/var/www/pelican/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
foreach (App\Models\Server::all() as $server) {
    if ($server->status !== null) {echo $server->name." still installing; left untouched\n";continue;}
    $changed=false;
    foreach ($server->serverVariables as $value) {
        if ($value->variable_value==='') {
            $value->variable_value=$value->variable->default_value;
            $value->save();$changed=true;
        }
    }
    if ($changed) {
        $server->refresh();
        $daemon=$app->make(App\Repositories\Daemon\DaemonServerRepository::class)->setServer($server);
        $daemon->sync();
        $server->status=App\Enums\ServerState::Installing;$server->save();
        $daemon->reinstall();
        echo $server->name." default environment repaired; reinstall started\n";
    }
}
