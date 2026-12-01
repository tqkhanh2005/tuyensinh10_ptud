<?php
declare(strict_types=1);
// This suite writes fixtures only to an explicitly disposable, migrated database.
if(PHP_SAPI!=='cli' || !preg_match('/^ts10_rbac_[a-z0-9_]+$/',getenv('DB_NAME') ?: ''))exit(2);
ini_set('session.save_path',sys_get_temp_dir());
require_once __DIR__.'/../includes/core/auth.php';
require_once __DIR__.'/../hoi-dong/services/council_service.php';
require_once __DIR__.'/../can-bo/services/staff_service.php';
require_once __DIR__.'/../thi-sinh/services/candidate_service.php';
require_once __DIR__.'/../includes/portal/portal_helper.php';
require_once __DIR__.'/../phuc-khao/services/appeal_service.php';

$pdo=db();$count=0;$tag='RBAC_'.bin2hex(random_bytes(5));
$assert=static function(bool $ok,string $message)use(&$count):void{if(!$ok)throw new RuntimeException($message);++$count;};
$reject=static function(callable $fn,string $label)use($assert):void{$caught=false;try{$fn();}catch(Throwable $e){$caught=true;}$assert($caught,$label);};
$insert=static function(string $table,array $row)use($pdo):int{$pdo->prepare('INSERT INTO `'.$table.'` (`'.implode('`,`',array_keys($row)).'`) VALUES ('.implode(',',array_fill(0,count($row),'?')).')')->execute(array_values($row));return (int)$pdo->lastInsertId();};
$user=static function(string $role)use($insert,$pdo,$tag):array{$username=$tag.'_'.$role.'_'.bin2hex(random_bytes(2));$password='Test1!'.bin2hex(random_bytes(5));$id=$insert('users',['username'=>$username,'password_hash'=>password_hash($password,PASSWORD_DEFAULT),'full_name'=>'Tài khoản kiểm thử TP.HCM','role'=>$role,'active'=>1]);$pdo->prepare('INSERT INTO user_roles(user_id,role_id) SELECT ?,id FROM roles WHERE code=?')->execute([$id,$role]);return compact('id','username','password','role');};
$schoolA=$insert('schools',['school_code'=>$tag.'A','name'=>'THCS mô phỏng A TP.HCM','level'=>'THCS','address'=>'TP.HCM','active'=>1]);
$schoolB=$insert('schools',['school_code'=>$tag.'B','name'=>'THCS mô phỏng B TP.HCM','level'=>'THCS','address'=>'TP.HCM','active'=>1]);
$schoolC=$insert('schools',['school_code'=>$tag.'C','name'=>'THPT mô phỏng TP.HCM','level'=>'THPT','address'=>'TP.HCM','active'=>1]);
$accounts=[];foreach(['so_gdtd','teacher_thcs','teacher_thpt','candidate'] as $role)$accounts[$role]=$user($role);
$staffA=$insert('staff',['user_id'=>$accounts['teacher_thcs']['id'],'school_id'=>$schoolA,'full_name'=>$tag.' Cán bộ THCS A','workplace'=>'THCS mô phỏng A TP.HCM','staff_role'=>'Tuyển sinh','active'=>1]);
$staffB=$insert('staff',['school_id'=>$schoolB,'full_name'=>$tag.' Cán bộ THCS B','workplace'=>'THCS mô phỏng B TP.HCM','staff_role'=>'Giáo viên','active'=>1]);
$staffC=$insert('staff',['user_id'=>$accounts['teacher_thpt']['id'],'school_id'=>$schoolC,'full_name'=>$tag.' Cán bộ THPT','workplace'=>'THPT mô phỏng TP.HCM','staff_role'=>'Tuyển sinh','active'=>1]);
$candidateA=$insert('candidates',['user_id'=>$accounts['candidate']['id'],'national_id'=>$tag.'HS1','full_name'=>'Học sinh mô phỏng A','middle_school_id'=>$schoolA,'status'=>'active','eligible'=>1]);
$candidateB=$insert('candidates',['national_id'=>$tag.'HS2','full_name'=>'Học sinh mô phỏng B','middle_school_id'=>$schoolB,'status'=>'active','eligible'=>1]);
$period=$insert('admission_periods',['name'=>$tag.' kỳ TP.HCM','academic_year'=>'2026-2027','status'=>'published']);
$periodOther=$insert('admission_periods',['name'=>$tag.' kỳ khác TP.HCM','academic_year'=>'2026-2027','status'=>'published']);
$site=$insert('exam_sites',['admission_period_id'=>$period,'school_id'=>$schoolC,'site_code'=>$tag.'SITE','name'=>'Điểm thi mô phỏng','capacity'=>30,'status'=>'ready']);
$siteOther=$insert('exam_sites',['admission_period_id'=>$periodOther,'school_id'=>$schoolC,'site_code'=>$tag.'OTHER','name'=>'Điểm thi khác','capacity'=>30,'status'=>'ready']);
$room=$insert('exam_rooms',['exam_site_id'=>$site,'room_code'=>$tag.'R','name'=>'Phòng 1','capacity'=>30,'status'=>'ready']);
$roomOther=$insert('exam_rooms',['exam_site_id'=>$siteOther,'room_code'=>$tag.'R2','name'=>'Phòng khác','capacity'=>30,'status'=>'ready']);
$subject=$insert('exam_subjects',['admission_period_id'=>$period,'subject_code'=>$tag.'V','name'=>'Ngữ văn','max_score'=>10,'component_count'=>1,'exam_date'=>date('Y-m-d',time()-86400),'start_time'=>'08:00:00','end_time'=>'10:00:00','status'=>'completed']);
$subjectOther=$insert('exam_subjects',['admission_period_id'=>$periodOther,'subject_code'=>$tag.'V2','name'=>'Ngữ văn','max_score'=>10,'component_count'=>1,'status'=>'draft']);
$councils=[];
foreach(['invigilation'=>[['staff_id'=>$staffA,'role_name'=>'council_chair']],'grading'=>[['staff_id'=>$staffA,'role_name'=>'paper_officer'],['staff_id'=>$staffB,'role_name'=>'score_officer']],'appeal'=>[['staff_id'=>$staffC,'role_name'=>'appeal_officer']],'question'=>[['staff_id'=>$staffA,'role_name'=>'ra đề']]] as $type=>$members){
    $councils[$type]=council_create($pdo,['name'=>$tag.$type,'council_type'=>$type,'admission_period_id'=>$period,'exam_site_id'=>$type==='invigilation'?$site:0,'exam_subject_ids'=>$type==='invigilation'?[]:[$subject],'members'=>$members]);
    $creds=$GLOBALS['council_created_credentials'];
    $assert(count($creds)===($type==='question'?0:count($members)),'Account count by council type');
    foreach($creds as $credential){$q=$pdo->prepare('SELECT * FROM users WHERE username=?');$q->execute([$credential['username']]);$u=$q->fetch();$assert(password_verify($credential['password'],$u['password_hash']) && (int)$u['must_change_password']===1,'Hashed temporary password and first-login flag');$accounts[$u['role']]=['id'=>(int)$u['id'],'username'=>$u['username'],'password'=>$credential['password'],'role'=>$u['role']];}
}
$assert(count($accounts)===8,'All eight actors created');
$reject(fn()=>council_validate_members($pdo,[['staff_id'=>$staffA,'role_name'=>'score_officer']],'invigilation'),'Reject mismatched member role');
$reject(fn()=>council_validate_members($pdo,[['staff_id'=>$staffA,'role_name'=>'paper_officer'],['staff_id'=>$staffA,'role_name'=>'score_officer']],'grading'),'Reject duplicate member with two roles');
$before=(int)$pdo->query('SELECT COUNT(*) FROM users')->fetchColumn();
$reject(fn()=>council_create($pdo,['name'=>$tag.'bad','council_type'=>'grading','admission_period_id'=>$period,'exam_subject_ids'=>[$subjectOther],'members'=>[['staff_id'=>$staffA,'role_name'=>'score_officer']]]),'Reject subject from another period');
$assert((int)$pdo->query('SELECT COUNT(*) FROM users')->fetchColumn()===$before,'Failed council creates no orphan accounts');
foreach($accounts as $role=>$account){
    $assert(auth_login($account['username'],$account['password']),'Login '.$role);
    $assert(auth_actor()===$role,'Exact actor '.$role);
    foreach(role_policy() as $other=>$definition)foreach($definition['permissions'] as $permission)$assert(auth_has_permission($permission)===in_array($permission,role_policy()[$role]['permissions'],true),'Permission cap '.$role.' '.$permission);
}
auth_login($accounts['teacher_thcs']['username'],$accounts['teacher_thcs']['password']);
$assert(count(array_filter(staff_list(),static fn($s)=>(int)$s['school_id']!==$schoolA))===0,'Staff list scoped to THCS');
$assert(count(array_filter(candidate_list(['middle_school_id'=>$schoolB]),static fn($c)=>(int)$c['middle_school_id']!==$schoolA))===0,'Candidate filter cannot widen scope');
$_SESSION=[];

$directory=sys_get_temp_dir().'/'.$tag;mkdir($directory,0700,true);$sessions=[];
foreach($accounts as $role=>$a){$id=bin2hex(random_bytes(16));$csrf=bin2hex(random_bytes(24));$auth=['user_id'=>$a['id'],'id'=>$a['id'],'username'=>$a['username'],'full_name'=>'Kiểm thử TP.HCM','role'=>$role,'roles'=>[$role]];file_put_contents($directory.'/sess_'.$id,'auth|'.serialize($auth).'csrf_token|'.serialize($csrf));$sessions[$role]=compact('id','csrf');}
$socket=stream_socket_server('tcp://127.0.0.1:0',$err,$message);$address=stream_socket_get_name($socket,false);fclose($socket);
$server=proc_open([PHP_BINARY,'-d','session.save_path='.$directory,'-S',$address,'router.php'],[0=>['pipe','r'],1=>['file',$directory.'/server.log','w'],2=>['redirect',1]],$pipes,dirname(__DIR__),getenv());fclose($pipes[0]);
$http=static function(string $route,string $role,array $post=[])use($address,$sessions):array{
    $headers='Cookie: PHPSESSID='.$sessions[$role]['id']."\r\n";
    if($post)$headers.="Content-Type: application/x-www-form-urlencoded\r\n";
    $ctx=stream_context_create(['http'=>['method'=>$post?'POST':'GET','header'=>$headers,'content'=>$post?http_build_query($post):'','ignore_errors'=>true,'follow_location'=>0,'timeout'=>15]]);
    $body=file_get_contents('http://'.$address.'/'.$route,false,$ctx);$responseHeaders=$http_response_header ?? [];preg_match('/\s(\d{3})\s/',$responseHeaders[0] ?? '',$m);
    return ['status'=>(int)($m[1] ?? 0),'body'=>(string)$body,'headers'=>implode("\n",$responseHeaders)];
};
try{
    for($i=0;$i<30;$i++){if(@fsockopen(explode(':',$address)[0],(int)explode(':',$address)[1],$err,$message,0.1))break;usleep(100000);}
    $r=$http('hoi-dong/dashboard.php','paper_officer');$assert($r['status']===302 && str_contains($r['headers'],'change-password'),'First login cannot bypass password change');
    $r=$http('tai-khoan/change-password.php','paper_officer',['csrf_token'=>$sessions['paper_officer']['csrf'],'current_password'=>$accounts['paper_officer']['password'],'new_password'=>'Changed1!Password','confirm_password'=>'Changed1!Password']);
    $assert($r['status']===200 && str_contains($r['body'],'Đổi mật khẩu thành công'),'First password change succeeds');
    $q=$pdo->prepare('SELECT must_change_password,password_hash FROM users WHERE id=?');$q->execute([$accounts['paper_officer']['id']]);$changed=$q->fetch();$assert(!(bool)$changed['must_change_password'] && password_verify('Changed1!Password',$changed['password_hash']),'Password flag cleared and hash changed');
    foreach($accounts as $a)$pdo->prepare('UPDATE users SET must_change_password=0 WHERE id=?')->execute([$a['id']]);
    $denied=0;
    foreach(role_route_policy() as $route=>$roles){if(in_array($route,['tai-khoan/logout.php','tai-khoan/change-password.php'],true))continue;foreach(array_keys($accounts) as $role)if(!in_array($role,$roles,true)){$r=$http($route,$role);$assert($r['status']===403,'Wrong-role denial '.$role.' '.$route.' got '.$r['status']);++$denied;}}
    foreach(['tuyen-sinh/create.php','tuyen-sinh/calculate.php','ky-thi/grading.php','ky-thi/organization_schedule.php','giao-vien/statistics.php','giao-vien/adjustments.php','quan-tri/audit.php'] as $route)foreach(array_keys($accounts) as $role)$assert($http($route,$role)['status']===403,'Unassigned function denied '.$route);
    foreach(['so_gdtd'=>'quan-tri/index.php','teacher_thcs'=>'giao-vien/index.php','teacher_thpt'=>'giao-vien/index.php','candidate'=>'thi-sinh/portal.php','council_chair'=>'hoi-dong/dashboard.php','paper_officer'=>'hoi-dong/dashboard.php','score_officer'=>'hoi-dong/dashboard.php','appeal_officer'=>'hoi-dong/dashboard.php'] as $role=>$route){$r=$http($route,$role);$assert($r['status']===200 && !preg_match('/Warning:|Fatal error/',$r['body']),'Role dashboard '.$role);}
    foreach(['can-bo/edit.php?id='.$staffB,'can-bo/delete.php?id='.$staffB,'thi-sinh/edit.php?id='.$candidateB] as $route)$assert($http($route,'teacher_thcs')['status']===403,'Cross-school IDOR '.$route);
    $assert($http('thi-sinh/delete.php','teacher_thcs',['csrf_token'=>$sessions['teacher_thcs']['csrf'],'id'=>$candidateB])['status']===403,'Cross-school deletion POST');
    $r=$http('can-bo/create.php','teacher_thcs',['csrf_token'=>$sessions['teacher_thcs']['csrf'],'full_name'=>$tag.' forged','school_id'=>$schoolB,'workplace'=>'TP.HCM','staff_role'=>'Giáo viên']);$assert($r['status']===403,'Reject cross-school create');
    foreach(['ky-thi/papers.php?period_id='.$periodOther,'ky-thi/papers.php?subject_id='.$subjectOther] as $route)$assert($http($route,'paper_officer')['status']===403,'Cross-council period/subject');
    $assert($http('ky-thi/invigilators.php?room_id='.$roomOther,'council_chair')['status']===403,'Cross-council room');
    foreach(['paper_officer'=>'ky-thi/papers.php','score_officer'=>'ky-thi/scores.php','appeal_officer'=>'phuc-khao/update_result.php','council_chair'=>'ky-thi/rooms_assign.php','teacher_thcs'=>'can-bo/index.php','teacher_thpt'=>'giao-vien/admitted.php','so_gdtd'=>'hoi-dong/create.php'] as $role=>$route){$r=$http($route,$role);$assert($r['status']===200 && !preg_match('/Warning:|Fatal error/',$r['body']),'Allowed screen '.$role.' '.$route.' '.$r['status']);}
    $pdo->prepare('UPDATE councils SET status="cancelled" WHERE id=?')->execute([$councils['grading']]);
    $assert($http('ky-thi/scores.php','score_officer')['status']===403,'Cancelled council revoked in existing session');
    echo "PASS: $count assertions; $denied cross-role HTTP denials; scoped data and first-login checks.\n";
}finally{
    if(is_resource($server)){proc_terminate($server);proc_close($server);}
    echo 'Private HTTP log: '.$directory.'/server.log'.PHP_EOL;
}
