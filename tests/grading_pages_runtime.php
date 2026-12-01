<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(2);
// Render existing accounts and periods read-only; never submit assignment, review or appeal writes.
if(($argv[1] ?? '')==='render'){
    ini_set('session.save_path',sys_get_temp_dir());
    require_once __DIR__.'/../includes/core/auth.php';
    $route=$argv[2];$student=str_starts_with($route,'ket-qua/') || in_array($route,['phuc-khao/register.php','phuc-khao/track.php'],true) || str_contains($route,'portal.php');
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
    require __DIR__.'/..'.$route;exit;
}
$routes=[
    'ky-thi/allocate.php'=>['Phân bố thí sinh vào điểm thi','Fatal error'],
    'ky-thi/room_allocation.php'=>['Xếp thí sinh vào phòng thi','Fatal error'],
    'ky-thi/attendance.php'=>['Điểm danh và đánh phách bài thi','Fatal error'],
    'ky-thi/papers.php'=>['Điểm danh và đánh phách bài thi','Fatal error'],
    'hoi-dong/create_question.php'=>['value="question"','value="grading"'],
    'hoi-dong/create_invigilation.php'=>['value="invigilation"','value="appeal"'],
    'hoi-dong/create_grading.php'=>['value="grading"','value="invigilation"'],
    'hoi-dong/create_appeal.php'=>['value="appeal"','value="question"'],
    'ky-thi/organization.php'=>['Tổng quan tổ chức thi','value="schedule"'],
    'ky-thi/organization_schedule.php'=>['value="schedule"','value="number"'],
    'ky-thi/organization_allocate.php'=>['id="allocation-tree"','value="release"'],
    'ky-thi/organization_number.php'=>['value="number"','value="allocate"'],
    'ky-thi/organization_invigilators.php'=>['Phân công coi thi','value="release"'],
    'ky-thi/organization_release.php'=>['value="release"','value="schedule"'],
    'ky-thi/organization_roster.php'=>['Danh sách xếp phòng','value="release"'],
    'ky-thi/room_directory.php'=>['Quản lý phòng thi','Fatal error'],
    'tuyen-sinh/create.php'=>['Tạo kỳ tuyển sinh','Công bố kỳ tuyển sinh</button>'],
    'tuyen-sinh/manage.php'=>['name="registration_start"','value="bonus"'],
    'tuyen-sinh/period_deadlines.php'=>['name="source_url"','value="bonus"'],
    'tuyen-sinh/period_sources.php'=>['name="registration_start"','value="bonus"'],
    'tuyen-sinh/period_status.php'=>['Công bố / đóng kỳ','value="save"'],
    'tuyen-sinh/period_history.php'=>['Lịch sử thiết lập','value="save"'],
    'tuyen-sinh/calculate.php'=>['Chạy xét tuyển mô phỏng','value="bonus"'],
    'tuyen-sinh/selection_review.php'=>['Xét tuyển thí sinh','value="bonus"'],
    'tuyen-sinh/selection_report.php'=>['Xét tuyển thí sinh','value="bonus"'],
    'ky-thi/scores.php'=>['value="manual_preview"','Fatal error'],
    'ky-thi/scores_import.php'=>['value="upload_preview"','Fatal error'],
    'phuc-khao/requests.php'=>['Danh sách đơn phúc khảo','value="assign"'],
    'phuc-khao/assignments.php'=>['Phân công chấm phúc khảo','value="upload_preview"'],
    'phuc-khao/import.php'=>['Cập nhật kết quả phúc khảo','value="assign"'],
    'phuc-khao/update_result.php'=>['Cập nhật kết quả phúc khảo','value="assign"'],
    'thi-sinh/portal.php'=>['Cổng thí sinh','Chưa thể tải đầy đủ thông tin'],
    'views/candidate/portal.php'=>['Cổng thí sinh','Chưa thể tải đầy đủ thông tin'],
    'ky-thi/grading.php'=>['Chấm thi · TP.HCM','name="action" value="assign"'],
    'ky-thi/grading_assignments.php'=>['name="action" value="assign"','name="action" value="review"'],
    'ket-qua/exam.php'=>['Xem điểm thi đã công bố','Fatal error'],
    'phuc-khao/register.php'=>['Đăng ký phúc khảo','Fatal error'],
    'phuc-khao/track.php'=>['Theo dõi trạng thái phúc khảo','Fatal error']
];
foreach($routes as $route=>[$expected,$forbidden]){
    $p=proc_open([PHP_BINARY,__FILE__,'render',$route],[1=>['pipe','w'],2=>['pipe','w']],$pipes);
    $html=stream_get_contents($pipes[1]);$errors=stream_get_contents($pipes[2]);fclose($pipes[1]);fclose($pipes[2]);$exit=proc_close($p);
    if($exit!==0 || $errors!=='' || !str_contains($html,$expected) || str_contains($html,$forbidden) || str_contains($html,'Warning:'))throw new RuntimeException('Render failed for '.$route.': '.$errors);
    if(str_contains($route,'organization_') || str_contains($route,'selection_')){
        if(!str_contains($html,'<details class="sidebar-use-case mb-1" open>') || !str_contains($html,'aria-current="page"'))throw new RuntimeException('Active use case is not expanded: '.$route);
    }
    if(in_array($route,['ky-thi/scores.php','ky-thi/scores_import.php'],true) && (!str_contains($html,'value="manual_preview"') || !str_contains($html,'value="upload_preview"')))throw new RuntimeException('Score input methods must share a page.');
    if($route==='tuyen-sinh/manage.php' && (!str_contains($html,'name="source_url"') || !str_contains($html,'name="registration_start"')))throw new RuntimeException('Plan fields must share a page.');
    if(in_array($route,['ky-thi/organization_number.php','ky-thi/organization_release.php'],true)){
        if(!str_contains($html,'value="number"') || !str_contains($html,'value="release"'))throw new RuntimeException('Numbering and card release must share a page.');
        if(str_contains($html,'organization_release.php?'))throw new RuntimeException('Separate release menu must be removed.');
    }
    if(str_contains($html,'aria-label="Quy trình chấm thi"') || preg_match('/<p class="d-flex flex-wrap gap-2">.*Chấm thi và phúc khảo/',$html))throw new RuntimeException('Redundant workflow navigation remains: '.$route);
    echo 'PASS '.$route.PHP_EOL;
}
echo 'Passed '.count($routes)." route rendering checks against existing data; no database writes.\n";
foreach(['ky-thi/organization_schedule.php','ky-thi/organization_number.php','tuyen-sinh/period_status.php','tuyen-sinh/manage.php','tuyen-sinh/selection_review.php','ky-thi/scores.php','ky-thi/scores_import.php','phuc-khao/assignments.php','phuc-khao/requests.php'] as $route){
    $p=proc_open([PHP_BINARY,__FILE__,'render',$route,'reject-action'],[1=>['pipe','w'],2=>['pipe','w']],$pipes);
    $html=stream_get_contents($pipes[1]);$errors=stream_get_contents($pipes[2]);fclose($pipes[1]);fclose($pipes[2]);$exit=proc_close($p);
    if($exit!==0 || $errors!=='' || !str_contains($html,'Thao tác không thuộc chức năng đang mở.'))throw new RuntimeException('Action isolation failed: '.$route.' '.$errors);
}
echo "Passed 9 action isolation checks; no database writes.\n";


foreach(['hoi-dong/create_grading.php'=>'checkbox','hoi-dong/create_appeal.php'=>'radio'] as $route=>$type){
    $p=proc_open([PHP_BINARY,__FILE__,'render',$route,'with-subjects'],[1=>['pipe','w'],2=>['pipe','w']],$pipes);
    $html=stream_get_contents($pipes[1]);$errors=stream_get_contents($pipes[2]);fclose($pipes[1]);fclose($pipes[2]);$exit=proc_close($p);
    if($exit!==0 || $errors!=='' || !str_contains($html,'type="'.$type.'" name="exam_subject_ids[]"') || !str_contains($html,'Ngữ văn') || !str_contains($html,'Toán'))throw new RuntimeException('Council subject selection failed: '.$route);
}
echo "Passed 2 council subject rendering checks.\n";
