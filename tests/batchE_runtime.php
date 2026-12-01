<?php
declare(strict_types=1);
// Current UC21–27 contract. The runner owns and drops this disposable database.
if (PHP_SAPI !== 'cli' || !preg_match('/^ts10_workflow_[0-9]{14}_[a-f0-9]{8}$/', getenv('DB_NAME') ?: '')) exit(2);
define('ADMISSION_BYPASS_TIME_LIMITS', false);
ini_set('session.save_path', sys_get_temp_dir());
require_once __DIR__.'/../tuyen-sinh/services/admission_service.php';
require_once __DIR__.'/../phuc-khao/services/appeal_service.php';
$pdo=db(); $checks=0;
$assert=static function(bool $ok,string $label)use(&$checks):void{
    ++$checks; echo ($ok?'PASS':'FAIL')." TEST $checks: $label\n";
    if(!$ok)throw new RuntimeException($label);
};
$reject=static function(callable $op,string $message,string $label)use($assert):void{
    $caught=null;try{$op();}catch(Throwable $e){$caught=$e;}
    $assert($caught!==null && str_contains($caught->getMessage(),$message),$label);
};
$insert=static function(string $table,array $values)use($pdo):int{
    $pdo->prepare('INSERT INTO `'.$table.'` (`'.implode('`,`',array_keys($values)).'`) VALUES ('.implode(',',array_fill(0,count($values),'?')).')')->execute(array_values($values));return (int)$pdo->lastInsertId();
};
$scalar=static function(string $sql,array $args=[])use($pdo){$q=$pdo->prepare($sql);$q->execute($args);return $q->fetchColumn();};
$tag='FR_E_'.bin2hex(random_bytes(5));
$actor=(int)$scalar('SELECT u.id FROM users u JOIN user_roles ur ON ur.user_id=u.id JOIN roles r ON r.id=ur.role_id JOIN role_permissions rp ON rp.role_id=r.id JOIN permissions p ON p.id=rp.permission_id WHERE u.active=1 AND r.active=1 AND p.code="admission.manage" ORDER BY u.id LIMIT 1');
if(!$actor)throw new RuntimeException('Missing administration fixture.');
$start=date('Y-m-d H:i:s',time()-3600);$end=date('Y-m-d H:i:s',time()+3600);
$period=$insert('admission_periods',['name'=>$tag.' TP.HCM mô phỏng','academic_year'=>admission_policy()['academic_year'],'admission_method'=>'thi tuyển','status'=>'published','enrollment_start'=>$start,'enrollment_end'=>$end]);
$settings=['mode'=>'simulation','academic_year'=>admission_policy()['academic_year'],'policy_id'=>admission_policy()['id'],'enrollment_start'=>$start,'enrollment_end'=>$end,'appeal_start'=>$start,'appeal_end'=>$end];
$insert('admission_period_configs',['admission_period_id'=>$period,'settings'=>selection_json($settings),'updated_by'=>$actor]);
$schools=[];
for($i=0;$i<3;$i++){
    $schools[]=$insert('schools',['school_code'=>$tag.'S'.$i,'name'=>'THPT mô phỏng TP.HCM '.$i,'level'=>'THPT','address'=>'TP.HCM','active'=>1]);
    $insert('admission_quotas',['admission_period_id'=>$period,'school_id'=>$schools[$i],'quota'=>$i===0?1:0,'status'=>'set']);
}
$site=$insert('exam_sites',['admission_period_id'=>$period,'school_id'=>$schools[0],'site_code'=>$tag,'name'=>'Điểm thi mô phỏng TP.HCM','capacity'=>10,'status'=>'ready']);
$room=$insert('exam_rooms',['exam_site_id'=>$site,'room_code'=>$tag,'name'=>'Phòng mô phỏng','capacity'=>10,'status'=>'ready']);
$subjects=[];
foreach(['Ngữ văn','Toán','Ngoại ngữ'] as $i=>$name)$subjects[]=$insert('exam_subjects',['admission_period_id'=>$period,'subject_code'=>$tag.$i,'name'=>$name,'exam_date'=>date('Y-m-d',time()-86400),'start_time'=>'08:00:00','end_time'=>'10:00:00','max_score'=>10,'component_count'=>1,'status'=>'completed']);
$memberByType=[];$graderByType=[];
foreach(['grading','appeal'] as $type){
    $grader=$insert('users',['username'=>$tag.$type,'password_hash'=>password_hash(bin2hex(random_bytes(16)),PASSWORD_DEFAULT),'full_name'=>'Giáo viên mô phỏng TP.HCM','role'=>'teacher','active'=>1]);
    $staff=$insert('staff',['user_id'=>$grader,'school_id'=>$schools[0],'full_name'=>'Giáo viên mô phỏng TP.HCM','workplace'=>'TP.HCM','staff_role'=>'Giáo viên','active'=>1]);
    $council=$insert('councils',['admission_period_id'=>$period,'council_type'=>$type,'name'=>$tag.$type,'status'=>'established']);
    foreach($subjects as $subject)$insert('council_subjects',['council_id'=>$council,'exam_subject_id'=>$subject]);
    $memberByType[$type]=$insert('council_members',['council_id'=>$council,'staff_id'=>$staff,'role_name'=>'Giáo viên']);$graderByType[$type]=$grader;
}
$students=[];$papers=[];$scores=[];
for($i=0;$i<2;$i++){
    $user=$insert('users',['username'=>$tag.'C'.$i,'password_hash'=>password_hash(bin2hex(random_bytes(16)),PASSWORD_DEFAULT),'full_name'=>'Học sinh mô phỏng TP.HCM '.$i,'role'=>'candidate','active'=>1]);
    $pdo->prepare('INSERT INTO user_roles(user_id,role_id) SELECT ?,id FROM roles WHERE code="candidate"')->execute([$user]);
    $candidate=$insert('candidates',['user_id'=>$user,'candidate_code'=>$tag.'C'.$i,'national_id'=>$tag.'N'.$i,'full_name'=>'Học sinh mô phỏng TP.HCM '.$i,'eligible'=>1,'status'=>'active']);$students[]=['id'=>$candidate,'user'=>$user];
    foreach($schools as $order=>$school)$insert('aspirations',['admission_period_id'=>$period,'candidate_id'=>$candidate,'school_id'=>$school,'priority_order'=>$order+1]);
    $insert('room_assignments',['admission_period_id'=>$period,'candidate_id'=>$candidate,'exam_site_id'=>$site,'exam_room_id'=>$room]);
    $insert('exam_candidate_numbers',['admission_period_id'=>$period,'candidate_id'=>$candidate,'sequence_no'=>$i+1,'exam_number'=>$tag.'N'.$i]);
    foreach($subjects as $j=>$subject){
        $code=$tag.'P'.$i.$j;
        $paper=$insert('exam_papers',['admission_period_id'=>$period,'candidate_id'=>$candidate,'exam_subject_id'=>$subject,'exam_room_id'=>$room,'attendance_status'=>'present','anonymous_code'=>$code,'paper_status'=>'matched']);$papers[$i][$j]=$paper;
        $insert('exam_paper_grader_assignments',['exam_paper_id'=>$paper,'council_member_id'=>$memberByType['grading'],'assigned_by_user_id'=>$actor]);
        $scores[$i][$j]=$insert('scores',['exam_paper_id'=>$paper,'anonymous_code'=>$code,'score_1'=>$i===0?9:5,'total_score'=>$i===0?9:5,'entered_by'=>$graderByType['grading']]);
    }
}
$insert('appeal_windows',['admission_period_id'=>$period,'start_at'=>$start,'end_at'=>$end,'fee_amount'=>0,'status'=>'open']);
$assert((bool)selection_prerequisites($pdo,$period),'Selection rejects a cohort before score publication');
$reject(fn()=>admission_calculate($pdo,$period,$actor),'xem trước','Retired direct calculation cannot bypass preview');
$assert(exam_publication_readiness($pdo,$period)['errors']===[],'Three-subject cohort has numbers, papers, graders and matched scores');
publish_exam_results($pdo,$period,$actor);
$assert(exam_results_published($pdo,$period) && grading_state($pdo,$period)!==null,'Score publication persists publication and grading lock');
$reject(fn()=>publish_exam_results($pdo,$period,$actor),'đã được công bố','Duplicate score publication is rejected');
$reject(fn()=>$pdo->prepare('UPDATE scores SET total_score=9.5 WHERE id=?')->execute([$scores[0][0]]),'bị khóa','Published initial scores cannot be updated');
$reject(fn()=>$pdo->prepare('DELETE FROM scores WHERE id=?')->execute([$scores[0][1]]),'bị khóa','Published initial scores cannot be deleted');
$reject(fn()=>create_appeal($pdo,$students[0]['id'],$period,$subjects[0],''),'để trống','Blank appeal rolls back');
$appeal=create_appeal($pdo,$students[0]['id'],$period,$subjects[0],'Đề nghị đối chiếu bài thi mô phỏng');
$assert($scalar('SELECT status FROM appeal_requests WHERE id=?',[$appeal])==='pending','Valid appeal is persisted pending');
$reject(fn()=>create_appeal($pdo,$students[0]['id'],$period,$subjects[0],'Đề nghị lặp'),'đã đăng ký','Duplicate subject appeal is rejected');
assign_appeal_grader($pdo,$appeal,$memberByType['appeal'],$actor);
$reject(fn()=>complete_appeal($pdo,$appeal,9.5,'Biên bản mô phỏng',$graderByType['grading']),'không còn hoạt động','Unassigned original grader cannot complete the appeal');
complete_appeal($pdo,$appeal,9.5,'Biên bản đối chiếu điểm trong kỳ mô phỏng',$graderByType['appeal']);
$assert((float)$scalar('SELECT total_score FROM scores WHERE id=?',[$scores[0][0]])===9.0,'Managed appeal preserves the immutable initial score');
$effective=public_exam_results($pdo,$period,$students[0]['id']);
$assert(count(array_filter($effective,static fn($r)=>(float)$r['total_score']===9.5))===1,'Public result uses the completed appeal overlay');
$assert((int)$scalar('SELECT COUNT(*) FROM score_change_logs WHERE appeal_request_id=?',[$appeal])===1,'Appeal change is recorded once in history');
$settings['appeal_start']=date('Y-m-d H:i:s',time()-7200);$settings['appeal_end']=date('Y-m-d H:i:s',time()-60);
$pdo->prepare('UPDATE admission_period_configs SET settings=? WHERE admission_period_id=?')->execute([selection_json($settings),$period]);
$pdo->prepare('UPDATE appeal_windows SET start_at=?,end_at=?,status="closed" WHERE admission_period_id=?')->execute([$settings['appeal_start'],$settings['appeal_end'],$period]);
$reject(fn()=>create_appeal($pdo,$students[1]['id'],$period,$subjects[0],'Đơn ngoài hạn'),'hết thời hạn','Appeal deadline is enforced when bypass is disabled');
$assert(selection_prerequisites($pdo,$period)===[],'Reviewed published post-appeal cohort is ready');
$preview=selection_preview($pdo,$period,$actor);
$assert(count($preview['report']['assigned'])===1 && isset($preview['report']['assigned'][$students[0]['id']]),'Preview selects the higher scoring student within one shared seat');
$assert((int)$scalar('SELECT COUNT(*) FROM admission_runs WHERE admission_period_id=?',[$period])===0,'Preview does not persist a run');
$reject(fn()=>selection_calculate($pdo,$period,$actor),'xem trước','Save requires a preview hash');
$reject(fn()=>selection_calculate($pdo,$period,$actor,str_repeat('0',64)),'thay đổi','Stale preview is rejected without a run');
$run=selection_calculate($pdo,$period,$actor,$preview['report']['hash']);
$assert(count(admission_results($pdo,$run))===6,'Save writes exactly all six wishes');
$reject(fn()=>selection_calculate($pdo,$period,$actor,$preview['report']['hash']),'Đã xét tuyển','Saved selection cannot be overwritten');
$reject(fn()=>publish_admission_results($pdo,$period,$actor,$run),'Cần duyệt','Publication requires review');
selection_review($pdo,$period,$run,$actor);
$reject(fn()=>publish_admission_results($pdo,$period,$actor,$run+1),'thay đổi','Publication must identify the reviewed run');
publish_admission_results($pdo,$period,$actor,$run);
$assert(admission_results_published($pdo,$period) && latest_admission_run($pdo,$period)['status']==='finalized','Publication finalizes the reviewed run');
$reject(fn()=>publish_admission_results($pdo,$period,$actor,$run),'đã được công bố','Duplicate admission publication is rejected');
$reject(fn()=>enrollment_confirm_managed($pdo,$students[0]['id'],$period,$students[1]['user']),'không có quyền','Another student cannot confirm enrollment');
$reject(fn()=>enrollment_confirm_managed($pdo,$students[1]['id'],$period,$students[1]['user']),'Không có kết quả','Non-admitted student cannot confirm');
$receipt=enrollment_confirm_managed($pdo,$students[0]['id'],$period,$students[0]['user']);
$assert(!empty($receipt['receipt_code']),'Admitted owner receives a receipt');
$notifications=(int)$scalar('SELECT COUNT(*) FROM notifications WHERE user_id=?',[$students[0]['user']]);
$repeat=enrollment_confirm_managed($pdo,$students[0]['id'],$period,$students[0]['user']);
$assert($repeat['id']===$receipt['id'] && $repeat['receipt_code']===$receipt['receipt_code'],'Repeated confirmation returns the same receipt');
$assert((int)$scalar('SELECT COUNT(*) FROM notifications WHERE user_id=?',[$students[0]['user']])===$notifications,'Repeated confirmation creates no duplicate notification');
$assert($scalar('SELECT admission_status FROM candidates WHERE id=?',[$students[0]['id']])!=='enrolled','Enrollment does not mutate global cross-period candidate status');
echo "BATCH E RUNTIME: $checks/$checks PASS (current contract; disposable database only)\n";
