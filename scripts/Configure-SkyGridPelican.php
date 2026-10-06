<?php
// Run locally as root after installing Panel; secrets arrive only through stdin.
require '/var/www/pelican/vendor/autoload.php';
$app = require '/var/www/pelican/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
config(['panel.email.send_account_created_notification'=>false]);
$input = json_decode(stream_get_contents(STDIN), true, 512, JSON_THROW_ON_ERROR);
$user = App\Models\User::where('email', 'hunter.adams@skygridlab.com')->first();
if (!$user) {
    $user = $app->make(App\Services\Users\UserCreationService::class)->handle([
        'email' => 'hunter.adams@skygridlab.com', 'username' => 'hunter.adams',
        'password' => $input['password'], 'root_admin' => true,
    ]);
}
$node = App\Models\Node::firstOrCreate(['name' => 'SKYGRID-GAME01'], [
    'fqdn'=>'game-node.skygridlab.com', 'scheme'=>'https', 'behind_proxy'=>true,
    'memory'=>12288, 'memory_overallocate'=>0, 'disk'=>150000, 'disk_overallocate'=>0,
    'cpu'=>400, 'cpu_overallocate'=>0, 'upload_size'=>100,
    'daemon_base'=>'/var/lib/pelican/volumes', 'daemon_sftp'=>2022,
    'daemon_listen'=>8080, 'daemon_connect'=>443, 'public'=>false,
]);
$configuration = $node->getConfiguration();
$configuration['api']['host'] = '192.168.1.157';
file_put_contents('/etc/pelican/config.yml', Symfony\Component\Yaml\Yaml::dump($configuration, 6, 2, Symfony\Component\Yaml\Yaml::DUMP_EMPTY_ARRAY_AS_SEQUENCE));
chmod('/etc/pelican/config.yml', 0600);
foreach ([25565,19132] as $port) {
    App\Models\Allocation::firstOrCreate(['node_id'=>$node->id,'ip'=>'192.168.1.157','port'=>$port], ['ip_alias'=>'play.skygridlab.com']);
}
foreach (['java','bedrock'] as $edition) {
    $content = file_get_contents('/root/skygrid-pelican/egg-'.$edition.'.json');
    $name = json_decode($content, true)['name'];
    if (!App\Models\Egg::where('name',$name)->exists()) {
        $app->make(App\Services\Eggs\Sharing\EggImporterService::class)->fromContent($content, App\Enums\EggFormat::JSON);
    }
}
$env = file_get_contents('/var/www/pelican/.env');
$env = preg_replace('/^APP_INSTALLED=.*$/m', 'APP_INSTALLED=true', $env);
if (!str_contains($env, 'APP_INSTALLED=')) $env .= "\nAPP_INSTALLED=true\n";
file_put_contents('/var/www/pelican/.env', $env);
echo json_encode(['admin'=>$user->email,'node_id'=>$node->id,'eggs'=>App\Models\Egg::count()]).PHP_EOL;
