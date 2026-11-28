<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(2);
// Render existing accounts and periods read-only; never submit assignment, review or appeal writes.
if(($argv[1] ?? '')==='render'){
    ini_set('session.save_path',sys_get_temp_dir());
    require_once __DIR__.'/../includes/core/auth.php';
    $route=$argv[2];$student=str_starts_with($route,'results/') || in_array($route,['appeals/register.php','appeals/track.php'],true) || str_contains($route,'portal.php');
    $sql=$student
        ? 'SELECT u.*,c.id candidate_id FROM users u JOIN candidates c ON c.user_id=u.id WHERE u.active=1 AND EXISTS(SELECT 1 FROM exam_papers ep WHERE ep.candidate_id=c.id) ORDER BY c.id LIMIT 1'
        : 'SELECT u.* FROM users u JOIN user_roles ur ON ur.user_id=u.id JOIN roles r ON r.id=ur.role_id WHERE u.active=1 AND r.active=1 AND r.code IN ("admin","so_gdtd") ORDER BY u.id LIMIT 1';
    $u=db()->query($sql)->fetch();if(!$u)throw new RuntimeException('Missing read-only fixture account.');
    $q=db()->prepare('SELECT r.code FROM user_roles ur JOIN roles r ON r.id=ur.role_id AND r.active=1 WHERE ur.user_id=?');$q->execute([$u['id']]);$roles=$q->fetchAll(PDO::FETCH_COLUMN);
    $_SESSION['auth']=['user_id'=>(int)$u['id'],'id'=>(int)$u['id'],'username'=>$u['username'],'full_name'=>$u['full_name'],'roles'=>$roles,'role'=>$roles[0]];
    if($student){$q=db()->prepare('SELECT MAX(admission_period_id) FROM exam_papers WHERE candidate_id=?');$q->execute([$u['candidate_id']]);$period=(int)$q->fetchColumn();}
    else $period=(int)db()->query('SELECT MAX(id) FROM admission_periods')->fetchColumn();
    if(($argv[3] ?? '')==='with-subjects')$period=(int)db()->query('SELECT MAX(admission_period_id) FROM exam_subjects')->fetchColumn();
    $_GET=['period_id'=>$period];$_SERVER['REQUEST_METHOD']='GET';$_SERVER['SCRIPT_NAME']='/'.$route;
    if(($argv[3] ?? '')==='assigned-room'){
        $context=db()->query('SELECT ra.admission_period_id,ra.exam_room_id,s.id subject_id FROM room_assignments ra JOIN exam_subjects s ON s.admission_period_id=ra.admission_period_id WHERE NOT EXISTS(SELECT 1 FROM exam_papers p WHERE p.admission_period_id=ra.admission_period_id AND p.exam_room_id=ra.exam_room_id AND p.exam_subject_id=s.id) ORDER BY ra.admission_period_id DESC LIMIT 1')->fetch();
        if(!$context)throw new RuntimeException('Missing assigned room without papers fixture.');
        $_GET=['period_id'=>(int)$context['admission_period_id'],'room_id'=>(int)$context['exam_room_id'],'subject_id'=>(int)$context['subject_id'],'step'=>4];
    }
    $_SERVER['REQUEST_URI']='/'.$route.'?period_id='.$period;
    if(($argv[3] ?? '')==='reject-action'){
        $_SERVER['REQUEST_METHOD']='POST';
        $_POST=['period_id'=>$period,'id'=>$period,'action'=>'__not_this_use_case__','csrf_token'=>csrf_token()];
    }
    register_shutdown_function(static function(){if(session_status()===PHP_SESSION_ACTIVE)session_destroy();});
    require __DIR__.'/../'.$route;exit;
}
$routes=[
    'exam/allocate.php'=>['Phân bố thí sinh vào điểm thi','Fatal error'],
    'exam/room_allocation.php'=>['Xếp thí sinh vào phòng thi','Fatal error'],
    'exam/attendance.php'=>['Điểm danh và đánh phách bài thi','Fatal error'],
    'exam/papers.php'=>['Điểm danh và đánh phách bài thi','Fatal error'],
    'councils/create_question.php'=>['value="question"','value="grading"'],
    'councils/create_invigilation.php'=>['value="invigilation"','value="appeal"'],
    'councils/create_grading.php'=>['value="grading"','value="invigilation"'],
    'councils/create_appeal.php'=>['value="appeal"','value="question"'],
    'exam/organization.php'=>['Tổng quan tổ chức thi','value="schedule"'],
    'exam/organization_schedule.php'=>['value="schedule"','value="number"'],
    'exam/organization_allocate.php'=>['id="allocation-tree"','value="release"'],
    'exam/organization_number.php'=>['value="number"','value="allocate"'],
    'exam/organization_invigilators.php'=>['Phân công coi thi','value="release"'],
    'exam/organization_release.php'=>['value="release"','value="schedule"'],
    'exam/organization_roster.php'=>['Danh sách xếp phòng','value="release"'],
    'exam/room_directory.php'=>['Quản lý phòng thi','Fatal error'],
    'admission/create.php'=>['Tạo kỳ tuyển sinh','Công bố kỳ tuyển sinh</button>'],
    'admission/manage.php'=>['name="registration_start"','value="bonus"'],
    'admission/period_deadlines.php'=>['name="source_url"','value="bonus"'],
    'admission/period_sources.php'=>['name="registration_start"','value="bonus"'],
    'admission/period_status.php'=>['Công bố / đóng kỳ','value="save"'],
    'admission/period_history.php'=>['Lịch sử thiết lập','value="save"'],
    'admission/calculate.php'=>['Chạy xét tuyển mô phỏng','value="bonus"'],
    'admission/selection_review.php'=>['Xét tuyển thí sinh','value="bonus"'],
    'admission/selection_report.php'=>['Xét tuyển thí sinh','value="bonus"'],
    'exam/scores.php'=>['value="manual_preview"','Fatal error'],
    'exam/scores_import.php'=>['value="upload_preview"','Fatal error'],
    'appeals/requests.php'=>['Danh sách đơn phúc khảo','value="assign"'],
    'appeals/assignments.php'=>['Phân công chấm phúc khảo','value="upload_preview"'],
    'appeals/import.php'=>['Cập nhật kết quả phúc khảo','value="assign"'],
    'appeals/update_result.php'=>['Cập nhật kết quả phúc khảo','value="assign"'],
    'candidates/portal.php'=>['Cổng thí sinh','Chưa thể tải đầy đủ thông tin'],
    'views/candidate/portal.php'=>['Cổng thí sinh','Chưa thể tải đầy đủ thông tin'],
    'exam/grading.php'=>['Chấm thi · TP.HCM','name="action" value="assign"'],
    'exam/grading_assignments.php'=>['name="action" value="assign"','name="action" value="review"'],
    'results/exam.php'=>['Xem điểm thi đã công bố','Fatal error'],
    'appeals/register.php'=>['Đăng ký phúc khảo','Fatal error'],
    'appeals/track.php'=>['Theo dõi trạng thái phúc khảo','Fatal error']
];
foreach($routes as $route=>[$expected,$forbidden]){
    $p=proc_open([PHP_BINARY,__FILE__,'render',$route],[1=>['pipe','w'],2=>['pipe','w']],$pipes);
    $html=stream_get_contents($pipes[1]);$errors=stream_get_contents($pipes[2]);fclose($pipes[1]);fclose($pipes[2]);$exit=proc_close($p);
    if($exit!==0 || $errors!=='' || !str_contains($html,$expected) || str_contains($html,$forbidden) || str_contains($html,'Warning:'))throw new RuntimeException('Render failed for '.$route.': '.$errors);
    if(str_contains($route,'organization_') || str_contains($route,'selection_')){
        if(!str_contains($html,'<details class="sidebar-use-case mb-1" open>') || !str_contains($html,'aria-current="page"'))throw new RuntimeException('Active use case is not expanded: '.$route);
    }
    if(in_array($route,['exam/scores.php','exam/scores_import.php'],true) && (!str_contains($html,'value="manual_preview"') || !str_contains($html,'value="upload_preview"')))throw new RuntimeException('Score input methods must share a page.');
    if($route==='admission/manage.php' && (!str_contains($html,'name="source_url"') || !str_contains($html,'name="registration_start"')))throw new RuntimeException('Plan fields must share a page.');
    if(in_array($route,['exam/organization_number.php','exam/organization_release.php'],true)){
        if(!str_contains($html,'value="number"') || !str_contains($html,'value="release"'))throw new RuntimeException('Numbering and card release must share a page.');
        if(str_contains($html,'organization_release.php?'))throw new RuntimeException('Separate release menu must be removed.');
    }
    if(str_contains($html,'aria-label="Quy trình chấm thi"') || preg_match('/<p class="d-flex flex-wrap gap-2">.*Chấm thi và phúc khảo/',$html))throw new RuntimeException('Redundant workflow navigation remains: '.$route);
    echo 'PASS '.$route.PHP_EOL;
}
echo 'Passed '.count($routes)." route rendering checks against existing data; no database writes.\n";
foreach(['exam/organization_schedule.php','exam/organization_number.php','admission/period_status.php','admission/manage.php','admission/selection_review.php','exam/scores.php','exam/scores_import.php','appeals/assignments.php','appeals/requests.php'] as $route){
    $p=proc_open([PHP_BINARY,__FILE__,'render',$route,'reject-action'],[1=>['pipe','w'],2=>['pipe','w']],$pipes);
    $html=stream_get_contents($pipes[1]);$errors=stream_get_contents($pipes[2]);fclose($pipes[1]);fclose($pipes[2]);$exit=proc_close($p);
    if($exit!==0 || $errors!=='' || !str_contains($html,'Thao tác không thuộc chức năng đang mở.'))throw new RuntimeException('Action isolation failed: '.$route.' '.$errors);
}
echo "Passed 9 action isolation checks; no database writes.\n";


foreach(['councils/create_grading.php'=>'checkbox','councils/create_appeal.php'=>'radio'] as $route=>$type){
    $p=proc_open([PHP_BINARY,__FILE__,'render',$route,'with-subjects'],[1=>['pipe','w'],2=>['pipe','w']],$pipes);
    $html=stream_get_contents($pipes[1]);$errors=stream_get_contents($pipes[2]);fclose($pipes[1]);fclose($pipes[2]);$exit=proc_close($p);
    if($exit!==0 || $errors!=='' || !str_contains($html,'type="'.$type.'" name="exam_subject_ids[]"') || !str_contains($html,'Ngữ văn') || !str_contains($html,'Toán'))throw new RuntimeException('Council subject selection failed: '.$route);
}
echo "Passed 2 council subject rendering checks.\n";
