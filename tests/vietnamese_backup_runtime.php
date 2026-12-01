<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli' || !preg_match('/^ts10_workflow_[0-9]{14}_[a-f0-9]{8}$/',getenv('DB_NAME')?:'')) exit(2);
$root=dirname(__DIR__);
$temp=sys_get_temp_dir().'/ts10_vietnamese_backup_'.bin2hex(random_bytes(8));mkdir($temp,0700);
try {
    $run=static function(array $command)use($root,$temp): void {
        $p=proc_open($command,[0=>['pipe','r'],1=>['file',$temp.'/command.log','w'],2=>['redirect',1]],$pipes,$root,getenv());
        if(!is_resource($p))throw new RuntimeException('Cannot launch backup check');
        fclose($pipes[0]);
        if(proc_close($p)!==0)throw new RuntimeException('Backup check failed: '.file_get_contents($temp.'/command.log'));
    };
    $run([PHP_BINARY,$root.'/database/backup_database.php',$temp,'before_workflow_checks']);
    $files=glob($temp.'/*.sql');
    if(count($files)!==1)throw new RuntimeException('Missing backup');
    $sql=(string)file_get_contents($files[0]);
    if(preg_match('/\bVIEW\s+`(?:users|schools|candidates)`/i',$sql))throw new RuntimeException('Backup must not persist compatibility view definitions');
    $run([PHP_BINARY,$root.'/database/verify_database_backup.php',$files[0]]);
    $meta=json_decode((string)file_get_contents($files[0].'.json'),true,512,JSON_THROW_ON_ERROR);
    if(empty($meta['restore_verified']) || count($meta['table_counts'])!==47 || count($meta['fingerprints'])!==47)throw new RuntimeException('Restored native tables and reconstructed views did not match');
    echo "Passed native backup, isolated restore and reconstructed-view fingerprint checks.\n";
} finally {
    foreach(glob($temp.'/*')?:[] as $file)if(is_file($file))unlink($file);
    rmdir($temp);
}
