<?php
/**
 * FR/UC: FR cổng theo vai trò — Giới hạn dữ liệu theo tài khoản và trường.
 * Vai trò: Thí sinh chính chủ; giáo viên; quản trị.
 * Mô tả: Cung cấp phần dùng chung cho giới hạn dữ liệu theo tài khoản và trường.
 * Luồng: Xác định tài khoản -> giới hạn phạm vi -> lấy dữ liệu hiển thị.
 * Dữ liệu: users, staff, schools, candidates và dữ liệu theo kỳ.
 */
declare(strict_types=1);
require_once __DIR__.'/../core/auth.php';
require_once __DIR__.'/portal_helper.php';
require_once __DIR__.'/../../exam/services/exam_service.php';
require_once __DIR__.'/../../publication/services/publication_service.php';
require_role('candidate');
$pdo=db();
$candidateDetails=auth_get_candidate_info();
if(!$candidateDetails){http_response_code(404);exit('Không tìm thấy hồ sơ thí sinh.');}
$candidateId=(int)$candidateDetails['id'];
foreach(['candidate_id','id'] as $key)if(isset($_GET[$key]) && (int)$_GET[$key]!==$candidateId){http_response_code(403);exit('Bạn không có quyền xem hồ sơ thí sinh khác.');}
$aspirations=[];$admissionResults=[];$examScores=[];$adjustmentRequests=[];$examCard=null;$portalError='';$portalConfig=null;$portalPeriodId=0;$portalPeriods=[];
// Never display a legacy admission status before the corresponding results are published.
$candidateDetails['admission_status']='not_processed';
$candidateDetails['exam_number']=null;
try{
    $q=$pdo->prepare('SELECT p.id,p.name FROM admission_periods p WHERE EXISTS(SELECT 1 FROM aspirations a WHERE a.admission_period_id=p.id AND a.candidate_id=?) OR EXISTS(SELECT 1 FROM exam_papers ep WHERE ep.admission_period_id=p.id AND ep.candidate_id=?) OR EXISTS(SELECT 1 FROM exam_allocations ea WHERE ea.admission_period_id=p.id AND ea.candidate_id=?) ORDER BY p.id DESC');
    $q->execute([$candidateId,$candidateId,$candidateId]);$portalPeriods=$q->fetchAll();
    $portalPeriodId=(int)($_GET['period_id'] ?? ($portalPeriods[0]['id'] ?? 0));
    if($portalPeriodId && !in_array($portalPeriodId,array_map('intval',array_column($portalPeriods,'id')),true)){http_response_code(403);exit('Kỳ tuyển sinh không thuộc hồ sơ của bạn.');}
    if($portalPeriodId){
        $portalConfig=period_configuration($pdo,$portalPeriodId);
        $examCard=exam_card_for_user($pdo,(int)auth_user()['user_id'],$portalPeriodId);
        $candidateDetails['exam_number']=$examCard['exam_number'] ?? null;
        $q=$pdo->prepare('SELECT a.*,s.name school_name,s.school_code,p.name period_name FROM aspirations a JOIN schools s ON s.id=a.school_id JOIN admission_periods p ON p.id=a.admission_period_id WHERE a.candidate_id=? AND a.admission_period_id=? ORDER BY a.priority_order');
        $q->execute([$candidateId,$portalPeriodId]);$aspirations=$q->fetchAll();
        if(exam_results_published($pdo,$portalPeriodId))$examScores=public_exam_results($pdo,$portalPeriodId,$candidateId);
        if(admission_results_published($pdo,$portalPeriodId)){
            $admissionResults=public_admission_results($pdo,$portalPeriodId,$candidateId);
            if($admissionResults)$candidateDetails['admission_status']='not_admitted';
            foreach($admissionResults as $result)if($result['result_status']==='admitted')$candidateDetails['admission_status']=$result['enrollment_status']==='confirmed'?'enrolled':'admitted';
        }
    }
    $q=$pdo->prepare('SELECT * FROM adjustment_requests WHERE candidate_id=? ORDER BY created_at DESC,id DESC');$q->execute([$candidateId]);$adjustmentRequests=$q->fetchAll();
}catch(Throwable $e){error_log($e->getMessage());$portalError='Chưa thể tải đầy đủ thông tin thí sinh. Vui lòng thử lại sau.';}
