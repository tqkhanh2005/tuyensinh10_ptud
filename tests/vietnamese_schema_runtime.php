<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli') exit(2);
require_once __DIR__.'/../includes/core/db.php';
require_once __DIR__.'/../includes/maintenance/mysql_tools.php';
require_once __DIR__.'/../includes/maintenance/test_data_cleanup_service.php';
$options=getopt('', ['dump:', 'suite:']);
$dump=realpath($options['dump'] ?? '');
if(!$dump || !is_file($dump)) throw new RuntimeException('Supply --dump with the Vietnamese SQL export.');
$source=(string)file_get_contents($dump);
if(preg_match('/^\s*(?:USE\s|(?:CREATE|DROP|ALTER)\s+DATABASE\b)/mi',$source)) throw new RuntimeException('Dump must not select or modify another database.');
$root=dirname(__DIR__);
$server=db();
$temp=sys_get_temp_dir().'/ts10_schema_'.bin2hex(random_bytes(8));mkdir($temp,0700);
$suites=isset($options['suite'])?explode(',',$options['suite']):['vietnamese_schema_contract_runtime','vietnamese_backup_runtime','school_batch_runtime','school_edit_runtime','school_delete_runtime','batchUnifiedPeriod_runtime','batchCouncilLifecycle_runtime','batchF_runtime','selection_routes_runtime','statistics_routes_runtime'];
$failed=false;
foreach($suites as $suite) {
    if(!preg_match('/^[A-Za-z0-9_]+$/',$suite) || !is_file(__DIR__.'/'.$suite.'.php')) throw new RuntimeException('Unknown suite');
    $clone=($suite==='role_matrix_runtime'?'ts10_rbac_':'ts10_workflow_').date('YmdHis').'_'.bin2hex(random_bytes(4));$created=false;$pdo=null;
    try {
        $server->exec("CREATE DATABASE `$clone` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");$created=true;
        $env=getenv();$env['MYSQL_PWD']=getenv('DB_PASS')?:'';$env['DB_NAME']=$clone;
        $command=[mysql_tool('mysql'),'--host='.(getenv('DB_HOST')?:'127.0.0.1'),'--port='.(getenv('DB_PORT')?:'3306'),'--user='.(getenv('DB_USER')?:'root'),'--default-character-set=utf8mb4',$clone];
        $log=$temp.'/'.$suite.'.log';
        $process=proc_open($command,[0=>['file',$dump,'r'],1=>['file',$log,'w'],2=>['redirect',1]],$pipes,$root,$env);
        if(!is_resource($process) || proc_close($process)!==0) throw new RuntimeException('Import failed: '.$log);
        $pdo=new PDO('mysql:host='.(getenv('DB_HOST')?:'127.0.0.1').';port='.(getenv('DB_PORT')?:'3306').';dbname='.$clone.';charset=utf8mb4',getenv('DB_USER')?:'root',getenv('DB_PASS')?:'',[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,PDO::ATTR_EMULATE_PREPARES=>false]);
        $fingerprint=static function(PDO $p): array {
            $hashes=[];
            foreach($p->query('SHOW FULL TABLES WHERE Table_type="BASE TABLE"')->fetchAll(PDO::FETCH_COLUMN) as $table) {
                $rows=$p->query("SELECT * FROM `$table`")->fetchAll(PDO::FETCH_NUM);
                $hashes[$table]=hash('sha256',serialize($rows));
            }
            return $hashes;
        };
        $before=$fingerprint($pdo);
        database_compatibility_install($pdo,true);
        $again=database_compatibility_install($pdo,true);
        if($again['pending_views'] || $before!==$fingerprint($pdo)) throw new RuntimeException('Installation was not idempotent or changed data.');
        $snapshot=cleanup_snapshot($pdo);
        if(count($snapshot['rows'])!==count($before)) throw new RuntimeException('Snapshot duplicates or loses tables.');
        foreach(database_schema_map() as $logical=>$mapping) {
            $pdo->query("SELECT * FROM `$logical` LIMIT 1")->fetch();
            $column=array_key_first($mapping['columns']);
            $pdo->exec("UPDATE `$logical` SET `$column`=`$column` WHERE 1=0");
            $pdo->exec("DELETE FROM `$logical` WHERE 1=0");
        }
        $process=proc_open([PHP_BINARY,'-d','output_buffering=65536','-d','session.save_path='.$temp,__DIR__.'/'.$suite.'.php'],[0=>['pipe','r'],1=>['file',$log,'w'],2=>['redirect',1]],$pipes,$root,$env);
        if(!is_resource($process)) throw new RuntimeException('Could not start suite');
        fclose($pipes[0]);$code=proc_close($process);$output=(string)file_get_contents($log);
        preg_match_all('/^(?:(?:PHP )?(?:Fatal error|Warning):|FAIL(?:ED)?(?: TEST|:|\s)).*$/mi',$output,$errors);
        $ok=$code===0 && !$errors[0];$failed=$failed || !$ok;
        echo $suite,': ',$ok?'PASS':'FAIL',PHP_EOL;
        if(!$ok) { echo implode(PHP_EOL,array_slice($errors[0],0,5)),PHP_EOL,'Log: ',$log,PHP_EOL; }
    } finally {
        $pdo=null;
        if($created && preg_match('/^ts10_(?:workflow|rbac)_[0-9]{14}_[a-f0-9]{8}$/',$clone)) $server->exec("DROP DATABASE `$clone`");
    }
}
echo 'Logs: ',$temp,PHP_EOL;
exit($failed?1:0);
