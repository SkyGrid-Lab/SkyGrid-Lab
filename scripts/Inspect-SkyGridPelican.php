<?php
require '/var/www/pelican/vendor/autoload.php';
$app=require '/var/www/pelican/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
foreach (App\Models\Server::all() as $server) {
 echo json_encode(['name'=>$server->name,'id'=>$server->id,'uuid'=>$server->uuid,'status'=>$server->status,'skip_scripts'=>$server->skip_scripts,'egg'=>$server->egg->name]).PHP_EOL;
}
echo 'failed_jobs='.Illuminate\Support\Facades\DB::table('failed_jobs')->count().PHP_EOL;
