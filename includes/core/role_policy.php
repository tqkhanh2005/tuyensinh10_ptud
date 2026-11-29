<?php
declare(strict_types=1);

/** Ma trận use case. Quyền trong CSDL không được mở rộng vượt ma trận này. */
function role_policy(): array
{
    $staff = ['staff.manage','staff.create','staff.update','staff.delete'];
    return [
        'so_gdtd' => ['label'=>'Sở GD&ĐT','permissions'=>array_merge($staff,['school.manage','quota.manage','council.manage','exam.allocate','publication.manage','statistics.view','admission.manage','exam.manage'])],
        'teacher_thcs' => ['label'=>'Cán bộ tuyển sinh THCS','permissions'=>array_merge($staff,['candidate.manage','candidate.create','candidate.update','candidate.delete','adjustment.review'])],
        'teacher_thpt' => ['label'=>'Cán bộ tuyển sinh THPT','permissions'=>array_merge($staff,['admitted.view'])],
        'candidate' => ['label'=>'Học sinh','permissions'=>['aspiration.manage','exam_card.view','results.view','admission.view','quota.view','adjustment.submit','appeal.view','appeal.submit','enrollment.confirm']],
        'council_chair' => ['label'=>'Chủ tịch Hội đồng coi thi','permissions'=>['room.assign','invigilation.assign']],
        'paper_officer' => ['label'=>'Cán bộ nhập phách','permissions'=>['paper.manage']],
        'score_officer' => ['label'=>'Cán bộ nhập điểm','permissions'=>['score.enter']],
        'appeal_officer' => ['label'=>'Hội đồng chấm thi phúc khảo','permissions'=>['appeal.manage']],
    ];
}

function role_route_policy(): array
{
    $map = [];
    $add = static function(array $roles, array $routes) use (&$map): void {
        foreach ($routes as $route) $map[$route] = $roles;
    };
    $add(array_keys(role_policy()), ['auth/change-password.php','auth/logout.php']);
    $add(['so_gdtd'], ['admin/index.php','schools/index.php','schools/create.php','schools/edit.php','schools/delete.php','quotas/index.php','councils/index.php','councils/view.php','councils/create.php','councils/create_question.php','councils/create_invigilation.php','councils/create_grading.php','councils/create_appeal.php','exam/allocate.php','publication/index.php','publication/exam.php','publication/admission.php','statistics/index.php']);
    // Khôi phục: tạo/quản lý kỳ tuyển sinh, môn thi, điểm thi, phòng thi (tiền đề của Thành lập hội đồng).
    $add(['so_gdtd'], ['admission/index.php','admission/create.php','admission/manage.php','admission/rules.php','admission/period_deadlines.php','admission/period_history.php','admission/period_sources.php','admission/period_status.php','admission/calculate.php','admission/selection_preview.php','admission/selection_review.php','admission/selection_report.php','admission/export.php',
        'exam/sites.php','exam/roster.php','exam/organization.php','exam/organization_schedule.php','exam/organization_number.php','exam/organization_allocate.php','exam/organization_release.php','exam/organization_roster.php']);
    $add(['so_gdtd','teacher_thcs','teacher_thpt'], ['staff/index.php','staff/create.php','staff/edit.php','staff/delete.php','staff/import.php','staff/template.php','staff/reset_password.php']);
    $add(['teacher_thcs'], ['candidates/index.php','candidates/create.php','candidates/edit.php','candidates/delete.php','candidates/import.php','candidates/template.php','adjustments/index.php','adjustments/review.php','teacher/students.php']);
    $add(['teacher_thcs','teacher_thpt'], ['teacher/index.php']);
    $add(['teacher_thpt'], ['teacher/admitted.php','admitted/index.php']);
    $add(['candidate'], ['candidates/portal.php','aspirations/index.php','exam/card.php','results/exam.php','results/admission.php','results/quotas.php','admission/results.php','quotas/public.php','adjustments/create.php','appeals/track.php','appeals/register.php','enrollment/confirm.php','enrollment/receipt.php','ket-qua.php']);
    $add(['council_chair','paper_officer','score_officer','appeal_officer'], ['councils/dashboard.php']);
    $add(['council_chair'], ['exam/rooms.php','exam/rooms_assign.php','exam/room_allocation.php','exam/room_directory.php','exam/invigilators.php','exam/organization_invigilators.php']);
    $add(['paper_officer'], ['exam/papers.php','exam/attendance.php']);
    $add(['score_officer'], ['exam/scores.php','exam/scores_import.php']);
    $add(['appeal_officer'], ['appeals/update_result.php','appeals/import.php','appeals/requests.php']);
    return $map;
}

function rbac_forbidden(): void
{
    http_response_code(403);
    exit('403 Forbidden — Bạn không có quyền thực hiện chức năng này.');
}

/** Đọc lại role ở mỗi request, không tin quyền cũ trong session. Không hợp nhất nhiều actor. */
function auth_actor(): ?string
{
    $user = auth_user();
    if (!$user) return null;
    $q = db()->prepare('SELECT r.code FROM user_roles ur JOIN roles r ON r.id=ur.role_id AND r.active=1 JOIN users u ON u.id=ur.user_id AND u.active=1 WHERE ur.user_id=?');
    $q->execute([(int)($user['user_id'] ?? $user['id'] ?? 0)]);
    $roles = $q->fetchAll(PDO::FETCH_COLUMN);
    return count($roles)===1 && isset(role_policy()[$roles[0]]) ? $roles[0] : null;
}

function auth_school_scope(): ?int
{
    if (!in_array(auth_actor(), ['teacher_thcs','teacher_thpt'], true)) return null;
    $q=db()->prepare('SELECT s.id,s.level FROM staff st JOIN schools s ON s.id=st.school_id AND s.active=1 WHERE st.user_id=? AND st.active=1');
    $q->execute([(int)auth_user()['user_id']]);
    $rows=$q->fetchAll();
    $level=auth_actor()==='teacher_thcs'?'THCS':'THPT';
    if(count($rows)!==1 || $rows[0]['level']!==$level) rbac_forbidden();
    return (int)$rows[0]['id'];
}

function auth_assert_school(int $school): void
{
    $scope=auth_school_scope();
    if($scope!==null && $scope!==$school) rbac_forbidden();
}

function auth_council_scope(): ?array
{
    if(!in_array(auth_actor(),['council_chair','paper_officer','score_officer','appeal_officer'],true))return null;
    $q=db()->prepare('SELECT c.*,cm.id AS member_id,cm.staff_id FROM council_member_accounts ca JOIN council_members cm ON cm.id=ca.council_member_id JOIN councils c ON c.id=cm.council_id JOIN staff st ON st.id=cm.staff_id AND st.active=1 WHERE ca.user_id=? AND ca.role_code=? AND c.status="established"');
    $q->execute([(int)auth_user()['user_id'],auth_actor()]);$c=$q->fetch();
    if(!$c)rbac_forbidden();
    $q=db()->prepare('SELECT exam_subject_id FROM council_subjects WHERE council_id=?');$q->execute([(int)$c['id']]);
    $c['subject_ids']=array_map('intval',$q->fetchAll(PDO::FETCH_COLUMN));
    return $c;
}

function require_route_role(string $file): void
{
    $route=ltrim(str_replace('\\','/',substr($file,strlen(dirname(__DIR__,2)))), '/');
    if(in_array($route,['index.php','auth/login.php','api/captcha.php','router.php'],true))return;
    if($route==='auth/create_user.php' && PHP_SAPI==='cli')return;
    $roles=role_route_policy()[$route] ?? [];
    require_role($roles);
    auth_school_scope();
    $c=auth_council_scope();
    if(!$c)return;
    // Validate both GET and POST so conflicting parameters cannot select a different scope.
    foreach([$_GET,$_POST] as $input){
        foreach(['period_id','admission_period_id'] as $key)if(isset($input[$key]) && (int)$input[$key]!== (int)$c['admission_period_id'])rbac_forbidden();
        if(isset($input['site_id']) && (int)$input['site_id']>0 && $c['council_type']==='invigilation' && (int)$input['site_id']!==(int)$c['exam_site_id'])rbac_forbidden();
        if(isset($input['subject_id']) && (int)$input['subject_id']>0){
            $q=db()->prepare('SELECT admission_period_id FROM exam_subjects WHERE id=?');$q->execute([(int)$input['subject_id']]);
            if((int)$q->fetchColumn()!==(int)$c['admission_period_id'] || ($c['council_type']!=='invigilation' && !in_array((int)$input['subject_id'],$c['subject_ids'],true)))rbac_forbidden();
        }
        if(!empty($input['room_id'])){
            $q=db()->prepare('SELECT s.id,s.admission_period_id FROM exam_rooms r JOIN exam_sites s ON s.id=r.exam_site_id WHERE r.id=?');$q->execute([(int)$input['room_id']]);$room=$q->fetch();
            if(!$room || (int)$room['admission_period_id']!==(int)$c['admission_period_id'] || ($c['council_type']==='invigilation' && (int)$room['id']!==(int)$c['exam_site_id']))rbac_forbidden();
        }
        if(!empty($input['batch_id'])){
            $q=db()->prepare('SELECT admission_period_id,exam_subject_id,user_id FROM exam_score_import_batches WHERE id=?');$q->execute([(int)$input['batch_id']]);$batch=$q->fetch();
            if(!$batch || (int)$batch['user_id']!==(int)auth_user()['user_id'] || (int)$batch['admission_period_id']!==(int)$c['admission_period_id'] || !in_array((int)$batch['exam_subject_id'],$c['subject_ids'],true))rbac_forbidden();
        }
        if(!empty($input['appeal_id'])){
            $q=db()->prepare('SELECT admission_period_id,exam_subject_id FROM appeal_requests WHERE id=?');$q->execute([(int)$input['appeal_id']]);$appeal=$q->fetch();
            if(!$appeal || (int)$appeal['admission_period_id']!==(int)$c['admission_period_id'] || !in_array((int)$appeal['exam_subject_id'],$c['subject_ids'],true))rbac_forbidden();
        }
        if(!empty($input['assignment_id'])){
            $q=db()->prepare('SELECT r.exam_site_id FROM exam_invigilator_assignments a JOIN exam_rooms r ON r.id=a.exam_room_id WHERE a.id=?');$q->execute([(int)$input['assignment_id']]);
            if((int)$q->fetchColumn()!==(int)$c['exam_site_id'])rbac_forbidden();
        }
    }
    foreach(['_GET','_POST'] as $source){
        $GLOBALS[$source]['period_id']=(int)$c['admission_period_id'];
        if($c['council_type']==='invigilation')$GLOBALS[$source]['site_id']=(int)$c['exam_site_id'];
        elseif(empty($GLOBALS[$source]['subject_id']))$GLOBALS[$source]['subject_id']=$c['subject_ids'][0] ?? 0;
    }
}