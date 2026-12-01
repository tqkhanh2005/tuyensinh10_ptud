<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli' || !preg_match('/^ts10_workflow_[0-9]{14}_[a-f0-9]{8}$/', getenv('DB_NAME') ?: '')) exit(2);
require_once __DIR__.'/../includes/core/auth.php';
require_once __DIR__.'/../ky-thi/services/exam_service.php';
require_once __DIR__.'/../hoi-dong/services/council_service.php';

$pdo=db(); $checks=0;
$assert=static function(bool $ok,string $label)use(&$checks):void {
    if(!$ok)throw new RuntimeException($label);
    echo 'PASS TEST ',++$checks,': ',$label,PHP_EOL;
};
$reject=static function(callable $op,string $label)use($assert):void {
    $caught=false;try{$op();}catch(Throwable $e){$caught=true;}
    $assert($caught,$label);
};
$actor=(int)$pdo->query("SELECT ur.user_id FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE r.code='so_gdtd' LIMIT 1")->fetchColumn();
$tag='LIFE_'.bin2hex(random_bytes(5));
$periods=[];$credentials=[];$dataByPeriod=[];
foreach([0,1] as $i){
    $period=period_configuration_save($pdo,0,['name'=>$tag.' TP.HCM '.$i,'academic_year'=>'2026-2027','mode'=>'simulation'],$actor);
    $periods[]=$period;
    // Fixture setup only, in the disposable database: two independent periods.
    $pdo->prepare("UPDATE admission_periods SET status='published' WHERE id=?")->execute([$period]);
    $pdo->prepare("INSERT INTO exam_sites(admission_period_id,site_code,name,capacity,status) VALUES(?,?,?,30,'ready')")->execute([$period,$tag.$i,'Điểm thi mô phỏng TP.HCM']);
    $site=(int)$pdo->lastInsertId();
    $pdo->prepare("INSERT INTO exam_subjects(admission_period_id,subject_code,name,max_score,status) VALUES(?,'TOAN','Toán',10,'scheduled')")->execute([$period]);
    $subject=(int)$pdo->lastInsertId();
    $members=[];
    foreach(['council_chair','paper_officer','score_officer','appeal_officer'] as $role){
        $pdo->prepare("INSERT INTO staff(full_name,workplace,staff_role,active) VALUES(?,'TP.HCM',?,1)")->execute([$tag.' Nguyễn An '.$role,$role]);
        $members[$role]=['staff_id'=>(int)$pdo->lastInsertId(),'role_name'=>$role];
    }
    foreach(['invigilation'=>['council_chair'],'grading'=>['paper_officer','score_officer'],'appeal'=>['appeal_officer']] as $type=>$roles){
        $data=['admission_period_id'=>$period,'council_type'=>$type,'name'=>$tag.' '.$type.' '.$i,
            'exam_site_id'=>$type==='invigilation'?$site:0,'exam_subject_ids'=>$type==='invigilation'?[]:[$subject],
            'members'=>array_map(static fn($r)=>$members[$r],$roles)];
        if($type==='grading'){
            $counts=static fn()=>[$pdo->query('SELECT COUNT(*) FROM councils')->fetchColumn(),$pdo->query('SELECT COUNT(*) FROM users')->fetchColumn()];
            $beforeInvalid=$counts();
            foreach([[],[$members['paper_officer']],[$members['score_officer']]] as $invalidMembers){
                $invalid=$data;$invalid['members']=$invalidMembers;
                $message='';
                try{council_create($pdo,$invalid);}catch(InvalidArgumentException $e){$message=$e->getMessage();}
                $assert($message==='Hội đồng chấm thi phải có ít nhất một Cán bộ nhập phách và một Cán bộ nhập điểm.','Missing grading role is rejected with a specific message');
            }
            $invalid=$data;$invalid['members'][1]['staff_id']=$invalid['members'][0]['staff_id'];
            $reject(fn()=>council_create($pdo,$invalid),'One staff member cannot fill both grading roles');
            $assert($counts()===$beforeInvalid,'Invalid grading councils create no council or account');
        }
        council_create($pdo,$data);
        foreach($GLOBALS['council_created_credentials'] as $credential){
            $credentials[$i][]=$credential;
            $assert(str_starts_with($credential['username'],['invigilation'=>'CT','grading'=>'CHT','appeal'=>'PK'][$type]),'Account prefix matches '.$type);
        }
        if($type==='grading')$dataByPeriod[$i]=$data;
    }
}
[$period,$other]=$periods;
$credential=$credentials[0][0];
$assert(auth_login($credential['username'],$credential['password']),'Council account can log in before closure');
$before=$pdo->query('SELECT * FROM council_member_accounts ORDER BY council_member_id')->fetchAll();
$revision=(int)period_configuration($pdo,$period)['revision'];
$reject(fn()=>period_configuration_transition($pdo,$period,'closed',$actor,$revision+1),'Stale close request is rejected');
$assert(auth_actor()==='council_chair','Rejected close preserves access');
period_configuration_transition($pdo,$period,'closed',$actor,$revision);
$assert(auth_actor()===null,'Existing council session loses authorization immediately');
foreach($credentials[0] as $credential){
    $assert(!auth_login($credential['username'],$credential['password']),'Closed-period account cannot log in');
}
$assert($before===$pdo->query('SELECT * FROM council_member_accounts ORDER BY council_member_id')->fetchAll(),'Account references remain available for audit history');
foreach($credentials[1] as $credential){
    $assert(auth_login($credential['username'],$credential['password']),'Other-period account remains usable');
}
$q=$pdo->prepare('SELECT active FROM users WHERE id=?');$q->execute([$actor]);
$assert((int)$q->fetchColumn()===1,'Department account remains active');
$reject(fn()=>council_create($pdo,$dataByPeriod[0]),'Closed period cannot create new council accounts');
$q=$pdo->prepare("SELECT detail FROM admission_period_events WHERE admission_period_id=? AND action='closed' ORDER BY id DESC LIMIT 1");
$q->execute([$period]);$event=json_decode((string)$q->fetchColumn(),true);
$assert(count($event['revoked_council_accounts'] ?? [])===4,'Closure audit records all four revoked accounts');
echo 'COMPLETE: council lifecycle verified.',PHP_EOL;
