<?php
/**
 * FR/UC: UC22–23 — Công bố kết quả.
 * Vai trò: Người có quyền publication.manage.
 * Mô tả: Cung cấp phần dùng chung cho công bố kết quả.
 * Luồng: Chọn kỳ -> kiểm tra điều kiện -> xác nhận công bố.
 * Dữ liệu: publication_events, admission_runs, scores.
 */
declare(strict_types=1);
require_once __DIR__.'/../../includes/core/db.php';
require_once __DIR__.'/../../ky-thi/services/score_penalty.php';
require_once __DIR__.'/../../includes/core/auth.php';
require_once __DIR__.'/../../ky-thi/services/exam_grading_service.php';
require_once __DIR__.'/../../tuyen-sinh/services/admission_selection_service.php';
require_once __DIR__.'/../../nhap-hoc/services/enrollment_service.php';

function publication_exists(PDO $pdo,int $periodId,string $type):bool {
    $q=$pdo->prepare('SELECT 1 FROM publication_events WHERE admission_period_id=:p AND publication_type=:t AND status="published" LIMIT 1');
    $q->execute(['p'=>$periodId,'t'=>$type]); return (bool)$q->fetchColumn();
}

/** Xét tuyển là bước include của công bố: tất cả bản ghi cùng một giao dịch. */
function publish_admission_with_selection(PDO $pdo,int $period,int $actor,string $inputHash): void
{
    selection_actor($pdo,$actor);
    $pdo->beginTransaction();
    try{
        selection_lock($pdo,$period);
        $q=$pdo->prepare('SELECT id FROM admission_runs WHERE admission_period_id=? ORDER BY id DESC LIMIT 1 FOR UPDATE');$q->execute([$period]);$run=(int)$q->fetchColumn();
        $current=selection_plan(selection_inputs($pdo,$period));
        if(!hash_equals($current['hash'],$inputHash))throw new RuntimeException('Dữ liệu đã thay đổi. Hãy tải lại và xác nhận công bố.');
        if(!$run)$run=selection_calculate($pdo,$period,$actor,$inputHash);
        selection_review($pdo,$period,$run,$actor);
        publish_admission_results($pdo,$period,$actor,$run);
        $pdo->commit();
    }catch(Throwable $e){if($pdo->inTransaction())$pdo->rollBack();throw $e;}
}
function publication_periods(PDO $pdo):array {
    return $pdo->query('SELECT id,name,academic_year,status FROM admission_periods ORDER BY id DESC')->fetchAll();
}
function current_admission_period_id(PDO $pdo):int {
    $stmt=$pdo->query('SELECT id FROM admission_periods WHERE status="published" ORDER BY id DESC LIMIT 1');
    $id=$stmt->fetchColumn();
    if($id===false) throw new RuntimeException('[MISSING CURRENT ADMISSION PERIOD]');
    return (int)$id;
}
/** Kiểm tra điều kiện rà soát điểm trước khi tạo bản ghi công bố. */
function publish_exam_results(PDO $pdo,int $periodId,int $userId):void {
    $actor=$pdo->prepare('SELECT 1 FROM users u JOIN user_roles ur ON ur.user_id=u.id JOIN roles r ON r.id=ur.role_id AND r.active=1 JOIN role_permissions rp ON rp.role_id=r.id JOIN permissions p ON p.id=rp.permission_id WHERE u.id=? AND u.active=1 AND p.code="publication.manage" AND r.code="so_gdtd" AND (SELECT COUNT(*) FROM user_roles x WHERE x.user_id=u.id)=1 LIMIT 1');
    $actor->execute([$userId]);if(!$actor->fetchColumn())throw new RuntimeException('Không có quyền công bố điểm thi.');
    $pdo->beginTransaction();
    try {
        $configuration=grading_period_lock($pdo,$periodId);
        $ready=exam_publication_readiness($pdo,$periodId);
        if($ready['errors'])throw new RuntimeException(implode(' ',$ready['errors']));
        if(publication_exists($pdo,$periodId,'exam_results')) throw new RuntimeException('Điểm thi đã được công bố.');
        $q=$pdo->prepare('SELECT COUNT(*) FROM scores sc JOIN exam_papers ep ON ep.id=sc.exam_paper_id WHERE ep.admission_period_id=:p');
        $q->execute(['p'=>$periodId]);
        if((int)$q->fetchColumn()===0) throw new RuntimeException('Chưa có dữ liệu điểm thi để công bố.');
        // Chốt điểm trong cùng giao dịch công bố.
        if($configuration && !grading_state($pdo,$periodId)){
            $pdo->prepare('INSERT INTO exam_grading_states(admission_period_id,reviewed_at,reviewed_by) VALUES(?,NOW(),?)')->execute([$periodId,$userId]);
        }
        $ins=$pdo->prepare('INSERT INTO publication_events(admission_period_id,publication_type,status,published_by_user_id) VALUES(:p,"exam_results","published",:u)');
        $ins->execute(['p'=>$periodId,'u'=>$userId]);
        $pdo->commit();
    } catch(Throwable $e){if($pdo->inTransaction())$pdo->rollBack();throw $e;}
}
/** Initial scores only: appeals never replace values on the publication review screen. */
function exam_publication_rows(PDO $pdo,int $period): array {
    $q=$pdo->prepare('SELECT c.id candidate_id,n.exam_number,c.full_name,s.id subject_id,s.name subject_name,p.id paper_id,p.attendance_status,p.paper_status,p.anonymous_code,p.penalty_percent,sc.anonymous_code score_code,sc.total_score
        FROM room_assignments ra JOIN candidates c ON c.id=ra.candidate_id
        JOIN exam_subjects s ON s.admission_period_id=ra.admission_period_id
        LEFT JOIN exam_candidate_numbers n ON n.candidate_id=c.id AND n.admission_period_id=ra.admission_period_id
        LEFT JOIN exam_papers p ON p.candidate_id=c.id AND p.exam_subject_id=s.id AND p.admission_period_id=ra.admission_period_id
        LEFT JOIN scores sc ON sc.exam_paper_id=p.id
        WHERE ra.admission_period_id=? ORDER BY n.exam_number,c.id,s.id');
    $q->execute([$period]);return $q->fetchAll();
}
function exam_publication_row_errors(array $rows): array {
    $errors=[];
    if(!$rows)$errors[]='Chưa có danh sách thí sinh và bài thi để công bố.';
    foreach($rows as $r){
        if(empty($r['exam_number']))$errors[]='Có thí sinh chưa có số báo danh.';
        if(empty($r['paper_id'])){$errors[]='Có thí sinh thiếu bài thi.';continue;}
        if($r['attendance_status']==='absent'){
            if($r['total_score']!==null)$errors[]='Bài vắng thi không được có điểm.';
            continue;
        }
        if(!in_array($r['attendance_status'],['present','present_penalty'],true))$errors[]='Có bài thi chưa xác nhận điểm danh.';
        if($r['total_score']===null || !is_numeric($r['total_score']) || !is_finite((float)$r['total_score']) || (float)$r['total_score']<0 || (float)$r['total_score']>10)$errors[]='Có bài thi chưa nhập điểm hoặc điểm không hợp lệ.';
        if($r['paper_status']!=='matched' || empty($r['anonymous_code']) || $r['anonymous_code']!==$r['score_code'])$errors[]='Có bài thi chưa ghép phách đúng với điểm của thí sinh.';
    }
    return array_values(array_unique($errors));
}
function exam_publication_readiness(PDO $pdo,int $period): array {
    $rows=exam_publication_rows($pdo,$period);
    $ready=grading_readiness($pdo,$period);
    return ['rows'=>$rows,'errors'=>array_values(array_unique(array_merge($ready['errors'],exam_publication_row_errors($rows))))];
}
/** Chỉ công bố lượt xét đáp ứng điều kiện duyệt và khớp dữ liệu. */
function publish_admission_results(PDO $pdo,int $periodId,int $userId,?int $expectedRun=null):void {
    $actor=$pdo->prepare('SELECT 1 FROM users u JOIN user_roles ur ON ur.user_id=u.id JOIN roles r ON r.id=ur.role_id AND r.active=1 JOIN role_permissions rp ON rp.role_id=r.id JOIN permissions p ON p.id=rp.permission_id WHERE u.id=? AND u.active=1 AND p.code="publication.manage" AND r.code="so_gdtd" AND (SELECT COUNT(*) FROM user_roles x WHERE x.user_id=u.id)=1 LIMIT 1');
    $actor->execute([$userId]);if(!$actor->fetchColumn())throw new RuntimeException('Không có quyền công bố kết quả tuyển sinh.');
    $ownsTransaction=!$pdo->inTransaction();if($ownsTransaction)$pdo->beginTransaction();
    try {
        $lock=$pdo->prepare('SELECT id FROM admission_periods WHERE id=? FOR UPDATE');$lock->execute([$periodId]);
        if(!$lock->fetchColumn())throw new RuntimeException('Kỳ tuyển sinh không tồn tại.');
        if(publication_exists($pdo,$periodId,'admission_results')) throw new RuntimeException('Kết quả tuyển sinh đã được công bố.');
        selection_publish_check($pdo,$periodId);
        $run=$pdo->prepare('SELECT id,status FROM admission_runs WHERE admission_period_id=:p ORDER BY id DESC LIMIT 1 FOR UPDATE');
        $run->execute(['p'=>$periodId]); $r=$run->fetch();
        if(!$r || $r['status']!=='calculated') throw new RuntimeException('Kết quả xét tuyển chưa được thực hiện.');
        if($expectedRun===null || (int)$r['id']!==$expectedRun)throw new RuntimeException('Lượt xét tuyển đã thay đổi hoặc chưa được đối chiếu. Hãy tải lại danh sách và xác nhận.');
        $upd=$pdo->prepare('UPDATE admission_runs SET status="finalized",finalized_at=COALESCE(finalized_at,CURRENT_TIMESTAMP) WHERE id=:id');
        $upd->execute(['id'=>(int)$r['id']]);
        $ins=$pdo->prepare('INSERT INTO publication_events(admission_period_id,publication_type,status,published_by_user_id) VALUES(:p,"admission_results","published",:u)');
        $ins->execute(['p'=>$periodId,'u'=>$userId]);
        if($ownsTransaction)$pdo->commit();
    } catch(Throwable $e){if($ownsTransaction && $pdo->inTransaction())$pdo->rollBack();throw $e;}
}
function exam_results_published(PDO $pdo,int $periodId):bool{return publication_exists($pdo,$periodId,'exam_results');}
function admission_results_published(PDO $pdo,int $periodId):bool{return publication_exists($pdo,$periodId,'admission_results');}
function public_exam_results(PDO $pdo,int $periodId,?int $candidateId=null):array {
    if(!exam_results_published($pdo,$periodId)) throw new RuntimeException('Điểm thi chưa được công bố.');
    $paperSource=period_configuration($pdo,$periodId) ? 'FROM exam_papers ep LEFT JOIN scores sc ON sc.exam_paper_id=ep.id' : 'FROM scores sc JOIN exam_papers ep ON ep.id=sc.exam_paper_id';
    $number=exam_organization_schema($pdo) ? '(SELECT n.exam_number FROM exam_candidate_numbers n WHERE n.admission_period_id=ep.admission_period_id AND n.candidate_id=c.id)' : 'NULL';
    $sql='SELECT c.id candidate_id,COALESCE('.$number.',c.candidate_code) candidate_code,c.full_name,es.subject_code,es.name subject_name,ep.attendance_status,ep.penalty_percent,sc.total_score original_score,apr.new_score appeal_score,COALESCE(apr.new_score,sc.total_score) total_score
          '.$paperSource.' JOIN candidates c ON c.id=ep.candidate_id
          JOIN exam_subjects es ON es.id=ep.exam_subject_id LEFT JOIN appeal_requests ar ON ar.exam_paper_id=ep.id AND ar.status="completed" LEFT JOIN appeal_results apr ON apr.appeal_request_id=ar.id WHERE ep.admission_period_id=:p';
    $params=['p'=>$periodId];
    if($candidateId!==null){$sql.=' AND c.id=:c';$params['c']=$candidateId;}
    $sql.=' ORDER BY c.full_name,es.id'; $q=$pdo->prepare($sql);$q->execute($params);$rows=$q->fetchAll();
    foreach ($rows as &$row) {
        $row['total_score'] = exam_effective_score($row['total_score'] === null ? null : (float)$row['total_score'], $row['attendance_status'], $row['penalty_percent'] === null ? null : (int)$row['penalty_percent']);
    }
    unset($row);
    return $rows;
}
function public_admission_results(PDO $pdo,int $periodId,?int $candidateId=null):array {
    if(!admission_results_published($pdo,$periodId)) throw new RuntimeException('Kết quả tuyển sinh chưa được công bố.');
    $number=exam_organization_schema($pdo)?'(SELECT n.exam_number FROM exam_candidate_numbers n WHERE n.admission_period_id=ar.admission_period_id AND n.candidate_id=c.id)':'NULL';
    $sql='SELECT ar.*,COALESCE('.$number.',c.candidate_code) candidate_code,c.full_name,s.school_code,s.name school_name
          FROM admission_results ar JOIN candidates c ON c.id=ar.candidate_id LEFT JOIN schools s ON s.id=ar.school_id
          JOIN admission_runs r ON r.id=ar.admission_run_id AND r.status="finalized" AND r.id=(SELECT MAX(r2.id) FROM admission_runs r2 WHERE r2.admission_period_id=ar.admission_period_id AND r2.status="finalized")
          WHERE ar.admission_period_id=:p'; $params=['p'=>$periodId];
    if($candidateId!==null){$sql.=' AND ar.candidate_id=:c';$params['c']=$candidateId;}
    $sql.=' ORDER BY c.full_name,ar.priority_order';$q=$pdo->prepare($sql);$q->execute($params);$rows=$q->fetchAll();
    if(period_configuration($pdo,$periodId) && selection_schema($pdo)){$snapshots=[];foreach($rows as &$row){$run=(int)$row['admission_run_id'];if(!isset($snapshots[$run]))$snapshots[$run]=selection_snapshot($pdo,$run);$row['selection_reason']=implode(' ',$snapshots[$run]['report']['candidates'][(int)$row['candidate_id']]['reasons'] ?? []);}unset($row);}
    return $rows;
}
function published_quota_list(PDO $pdo,int $periodId,?int $schoolId=null,?string $area=null):array {
    $sql='SELECT q.school_id,s.school_code,s.name school_name,s.district,s.admission_area,q.quota,q.status,q.published_at
      FROM admission_quotas q JOIN schools s ON s.id=q.school_id WHERE q.admission_period_id=:p AND q.status="set"';
    $params=['p'=>$periodId];
    if($schoolId!==null){$sql.=' AND q.school_id=:s';$params['s']=$schoolId;}
    if($area!==null && $area!==''){$sql.=' AND s.admission_area=:a';$params['a']=$area;}
    $sql.=' ORDER BY s.name';
    $q=$pdo->prepare($sql);
    $q->execute($params);
    return $q->fetchAll();
}
function admitted_list(PDO $pdo,int $periodId,?int $schoolId=null,?string $enrollmentStatus=null):array {
    if(!admission_results_published($pdo,$periodId)) throw new RuntimeException('Kết quả tuyển sinh chưa được công bố.');
    if($schoolId!==null && $schoolId<1)throw new InvalidArgumentException('Trường không hợp lệ.');
    $number=exam_organization_schema($pdo)?'(SELECT n.exam_number FROM exam_candidate_numbers n WHERE n.admission_period_id=ar.admission_period_id AND n.candidate_id=c.id)':'NULL';
    $extra=enrollment_schema($pdo)?'ec.receipt_code,ec.actor_user_id,':'NULL receipt_code,NULL actor_user_id,';
    $sql='SELECT ar.id,ar.admission_period_id,ar.admission_run_id,ar.candidate_id,COALESCE('.$number.',c.candidate_code) candidate_code,c.full_name,c.date_of_birth,c.gender,c.middle_school_id,ms.name middle_school_name,
      s.school_code,s.name school_name,ar.priority_order,ar.score_total,ar.priority_points,ar.admission_score,
      ar.enrollment_status,ec.confirmed_at,'.$extra.' ec.id confirmation_id FROM admission_results ar JOIN candidates c ON c.id=ar.candidate_id LEFT JOIN schools ms ON ms.id=c.middle_school_id
      LEFT JOIN enrollment_confirmations ec ON ec.admission_result_id=ar.id AND ec.candidate_id=ar.candidate_id AND ec.school_id=ar.school_id JOIN schools s ON s.id=ar.school_id JOIN admission_runs r ON r.id=ar.admission_run_id AND r.status="finalized" AND r.id=(SELECT MAX(r2.id) FROM admission_runs r2 WHERE r2.admission_period_id=ar.admission_period_id AND r2.status="finalized")
      WHERE ar.admission_period_id=:p AND ar.result_status="admitted"';$params=['p'=>$periodId];
    if($schoolId!==null){$sql.=' AND ar.school_id=:s';$params['s']=$schoolId;}
    if($enrollmentStatus!==null && in_array($enrollmentStatus,['pending','confirmed'],true)){$sql.=' AND ar.enrollment_status=:e';$params['e']=$enrollmentStatus;}
    $sql.=' ORDER BY s.name,ar.priority_order,ar.admission_score DESC,c.full_name';$q=$pdo->prepare($sql);$q->execute($params);return $q->fetchAll();
}
function statistics(PDO $pdo,int $periodId,string $type):array {
    $allowed=['profile_status','admission_result','admitted']; if(!in_array($type,$allowed,true)) throw new InvalidArgumentException('Loại thống kê không hợp lệ.');
    if($type==='profile_status'){
        $q=$pdo->prepare('SELECT c.eligible, COUNT(DISTINCT c.id) total FROM candidates c JOIN aspirations a ON a.candidate_id=c.id WHERE a.admission_period_id=:p AND c.status="active" GROUP BY c.eligible ORDER BY c.eligible');
        $q->execute(['p'=>$periodId]);
        return $q->fetchAll();
    }
    if($type==='admission_result'){
        if(!admission_results_published($pdo,$periodId)) throw new RuntimeException('Kết quả tuyển sinh chưa được công bố.');
        $q=$pdo->prepare('SELECT result_status,COUNT(*) total FROM (SELECT ar.candidate_id,CASE WHEN MAX(ar.result_status="admitted")=1 THEN "admitted" WHEN MAX(ar.result_status="unprocessed")=1 THEN "unprocessed" ELSE "not_admitted" END result_status FROM admission_results ar JOIN admission_runs r ON r.id=ar.admission_run_id AND r.status="finalized" AND r.id=(SELECT MAX(r2.id) FROM admission_runs r2 WHERE r2.admission_period_id=ar.admission_period_id AND r2.status="finalized") WHERE ar.admission_period_id=:p GROUP BY ar.candidate_id) candidate_outcomes GROUP BY result_status ORDER BY result_status');$q->execute(['p'=>$periodId]);return $q->fetchAll();
    }
    if(!admission_results_published($pdo,$periodId)) throw new RuntimeException('Kết quả tuyển sinh chưa được công bố.');
    $q=$pdo->prepare('SELECT ar.enrollment_status,COUNT(*) total FROM admission_results ar JOIN admission_runs r ON r.id=ar.admission_run_id AND r.status="finalized" AND r.id=(SELECT MAX(r2.id) FROM admission_runs r2 WHERE r2.admission_period_id=ar.admission_period_id AND r2.status="finalized") WHERE ar.admission_period_id=:p AND ar.result_status="admitted" GROUP BY ar.enrollment_status ORDER BY ar.enrollment_status');$q->execute(['p'=>$periodId]);return $q->fetchAll();
}
function csv_download(string $filename,array $rows):never {
    header('Content-Type: text/csv; charset=UTF-8'); header('Content-Disposition: attachment; filename="'.$filename.'"');
    $out=fopen('php://output','w'); fwrite($out,"\xEF\xBB\xBF");
    if($rows){fputcsv($out,array_keys($rows[0]));foreach($rows as $row)fputcsv($out,$row);}
    fclose($out); exit;
}
