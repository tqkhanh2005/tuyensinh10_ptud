<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli') exit(2);
require_once __DIR__.'/../includes/core/role_policy.php';
$root = dirname(__DIR__);
$moves = json_decode((string)file_get_contents($root.'/docs/FUNCTION_DIRECTORY_MOVES.json'), true, 512, JSON_THROW_ON_ERROR);
$checks = 0;
$assert = static function(bool $ok, string $label) use (&$checks): void {
    if (!$ok) throw new RuntimeException($label);
    ++$checks;
};
foreach ($moves as $old => $new) {
    $assert(!is_dir($root.'/'.$old) && is_dir($root.'/'.$new), 'Directory moved: '.$new);
}
foreach (role_route_policy() as $route => $roles) {
    $assert(is_file($root.'/'.$route), 'Role policy targets existing controller: '.$route);
    $assert(!isset($moves[explode('/', $route)[0]]), 'Role policy uses new directory: '.$route);
}
$temp = sys_get_temp_dir().'/ts10_directory_routes_'.bin2hex(random_bytes(8));
mkdir($temp, 0700);
$server = null;
try {
    $socket = stream_socket_server('tcp://127.0.0.1:0', $errno, $error);
    $address = stream_socket_get_name($socket, false);
    fclose($socket);
    $server = proc_open([PHP_BINARY, '-d', 'session.save_path='.$temp, '-S', $address, 'router.php'],
        [0=>['pipe','r'], 1=>['file',$temp.'/server.log','w'], 2=>['redirect',1]], $pipes, $root, getenv());
    if (!is_resource($server)) throw new RuntimeException('Cannot start HTTP server');
    fclose($pipes[0]);
    for ($i=0; $i<40; $i++) {
        $ready = @fsockopen('127.0.0.1', (int)substr(strrchr($address, ':'), 1));
        if ($ready) { fclose($ready); break; }
        usleep(100000);
    }
    $http = static function(string $route) use ($address): array {
        $ch = curl_init('http://'.$address.'/'.$route);
        curl_setopt_array($ch, [CURLOPT_RETURNTRANSFER=>true, CURLOPT_TIMEOUT=>10]);
        $body = curl_exec($ch);
        $status = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $redirect = (string)curl_getinfo($ch, CURLINFO_REDIRECT_URL);
        curl_close($ch);
        return [$status, $redirect, $body];
    };
    foreach (array_merge(array_keys(role_route_policy()), ['truong/', 'ket-qua', 'ket-qua/']) as $route) {
        [$status, $redirect] = $http($route);
        $assert($status === 302 && str_contains($redirect, '/tai-khoan/login'), 'Guest sent to renamed login: '.$route);
    }
    foreach (['tai-khoan/login', 'tai-khoan/login.php', 'login', 'login.php'] as $route) {
        [$status, , $body] = $http($route);
        $assert($status === 200 && !preg_match('/Fatal error|Warning:/', (string)$body), 'Login renders: '.$route);
    }
    echo "Passed $checks directory, role policy and guest HTTP checks; no database writes.\n";
} finally {
    if (is_resource($server)) { proc_terminate($server); proc_close($server); }
    foreach (glob($temp.'/*') ?: [] as $file) if (is_file($file)) unlink($file);
    rmdir($temp);
}
