<?php
require '/var/www/pelican/vendor/autoload.php';
$app = require '/var/www/pelican/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
$owner=App\Models\User::where('email','hunter.adams@skygridlab.com')->firstOrFail();
$node=App\Models\Node::where('name','SKYGRID-GAME01')->firstOrFail();
foreach ([['SkyGrid Java','Vanilla Minecraft',25565,4096,200,20000],['SkyGrid Bedrock','Vanilla Bedrock',19132,2048,100,10000]] as [$name,$eggName,$port,$memory,$cpu,$disk]) {
    if (App\Models\Server::where('name',$name)->exists()) { echo "$name already exists\n"; continue; }
    $egg=App\Models\Egg::where('name',$eggName)->firstOrFail();
    $allocation=App\Models\Allocation::where('node_id',$node->id)->where('port',$port)->whereNull('server_id')->firstOrFail();
    $environment=$egg->variables->pluck('default_value','env_variable')->all();
    $server=$app->make(App\Services\Servers\ServerCreationService::class)->handle([
        'name'=>$name,'description'=>'SkyGrid Lab public survival server',
        'owner_id'=>$owner->id,'node_id'=>$node->id,'egg_id'=>$egg->id,
        'allocation_id'=>$allocation->id,'memory'=>$memory,'swap'=>0,'disk'=>$disk,
        'io'=>500,'cpu'=>$cpu,'threads'=>null,'backup_limit'=>2,'allocation_limit'=>1,
        'database_limit'=>0,'start_on_completion'=>false,'environment'=>$environment,
    ]);
    echo json_encode(['name'=>$name,'uuid'=>$server->uuid,'id'=>$server->id]).PHP_EOL;
}
