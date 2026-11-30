<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli' || !preg_match('/^ts10_workflow_[0-9]{14}_[a-f0-9]{8}$/',getenv('DB_NAME')?:''))exit(2);
define('ADMISSION_BYPASS_PERIOD_PUBLICATION_CHECKS',false);
require_once __DIR__.'/../schools/services/school_admission_service.php';
require_once __DIR__.'/../admission/services/admission_selection_service.php';
$pdo=db();$checks=0;
$assert=static function(bool $ok,string $label)use(&$checks):void{
    if(!$ok)throw new RuntimeException($label);
    echo 'PASS TEST ',++$checks,': ',$label,PHP_EOL;
};
$actor=(int)$pdo->query("SELECT ur.user_id FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE r.code='so_gdtd' LIMIT 1")->fetchColumn();
$school=(int)$pdo->query("SELECT id FROM schools WHERE active=1 AND level='THPT' LIMIT 1")->fetchColumn();
$data=['name'=>'Kiểm thử kỳ TP.HCM','academic_year'=>'2026-2027','reviewed'=>1];
$now=new DateTimeImmutable();
foreach(['registration'=>[1,2],'adjustment'=>[3,4],'appeal'=>[5,6],'enrollment'=>[7,8]] as $stage=>[$start,$end]){
    $data[$stage.'_start']=$now->modify('+'.$start.' days')->format('Y-m-d H:i:s');
    $data[$stage.'_end']=$now->modify('+'.$end.' days')->format('Y-m-d H:i:s');
}
$period=period_configuration_save($pdo,0,$data,$actor);
$cfg=period_configuration($pdo,$period);
$assert(!array_key_exists('mode',$cfg['settings']),'Create period without choosing or storing a mode');
$assert(!period_publicly_visible($pdo,$period),'Draft remains hidden');
quota_save_all($pdo,$period,[$school=>20]);
$assert(!period_publication_errors($pdo,$period,$cfg['settings']),'Complete period passes publication checks without a mode');
$pdo->exec("UPDATE admission_periods SET status='closed' WHERE status='published'"); // Disposable fixture only.
period_configuration_transition($pdo,$period,'published',$actor,(int)period_configuration($pdo,$period)['revision']);
$assert(period_publicly_visible($pdo,$period),'Published period is visible without a mode');
$q=$pdo->prepare('SELECT published_at FROM admission_quotas WHERE admission_period_id=?');$q->execute([$period]);
$assert($q->fetchColumn()===null,'Publishing period does not automatically publish quotas');
quota_publish($pdo,$period);
$q->execute([$period]);$assert((bool)$q->fetchColumn(),'Quotas can be explicitly published without a mode');
$directory=require __DIR__.'/../data/quotas_published.php';
$assert(count($directory)===1 && str_contains($directory[0]['detail_url'],'period_id='.$period),'Public directory reads the published quota');
$pdo->beginTransaction();
try{$assert((bool)selection_lock($pdo,$period),'Selection lock accepts a period without a mode');}finally{$pdo->rollBack();}
foreach(['simulation','official'] as $legacyMode){
    $legacy=period_configuration($pdo,$period)['settings'];$legacy['mode']=$legacyMode;
    $pdo->prepare('UPDATE admission_period_configs SET settings=? WHERE admission_period_id=?')->execute([json_encode($legacy),$period]);
    $assert(period_publicly_visible($pdo,$period),'Legacy '.$legacyMode.' field does not restrict visibility');
}
period_configuration_transition($pdo,$period,'closed',$actor,(int)period_configuration($pdo,$period)['revision']);
$assert(period_publicly_visible($pdo,$period),'Closed period retains published information');
$caught=false;try{quota_publish($pdo,$period);}catch(RuntimeException $e){$caught=true;}
$assert($caught,'Closed period cannot publish quotas again');
