<?php
/**
 * FR/UC: UC27 — Đăng ký phúc khảo.
 * Vai trò: appeal.submit.
 * Mô tả: Phục vụ thao tác đăng ký phúc khảo.
 * Luồng: Chọn đơn -> kiểm tra hạn và phân công -> xử lý hoặc xem trạng thái.
 * Dữ liệu: appeal_requests, appeal_windows, exam_papers.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../includes/core/auth.php';
require_once __DIR__.'/../includes/appeals/appeal_service.php';
require_once __DIR__.'/../includes/portal/candidate_exam_periods.php';
require_once __DIR__.'/../includes/layout/workflow_layout.php';
require_permission('appeal.submit');
$pdo=db();$user=auth_user();$candidate=candidate_for_current_user($pdo,(int)$user['user_id']);
if(!$candidate){http_response_code(404);exit('Không tìm thấy hồ sơ thí sinh.');}
foreach([$_GET,$_POST] as $params)foreach(['candidate_id','id'] as $key){
    if(isset($params[$key]) && (int)$params[$key] !== (int)$candidate['id']){http_response_code(403);exit('Bạn không có quyền đăng ký phúc khảo cho thí sinh khác.');}
}
$candidatePeriods=candidate_exam_periods($pdo,(int)$candidate['id']);
$periodId=(int)($_POST['period_id'] ?? $_GET['period_id'] ?? ($candidatePeriods[0]['id'] ?? 0));
$subjectId=(int)($_POST['subject_id'] ?? $_GET['subject_id'] ?? 0);
$reason=trim((string)($_POST['reason'] ?? ''));
$error='';$subjects=[];$window=null;$confirmation=null;
$pendingKey=$candidate['id'].':'.$periodId;
try{
    if(!in_array($periodId,array_map('intval',array_column($candidatePeriods,'id')),true))throw new RuntimeException('Chưa chọn kỳ thi thuộc hồ sơ của bạn.');
    $window=appeal_window_open($pdo,$periodId);
    $q=$pdo->prepare('SELECT 1 FROM admission_runs WHERE admission_period_id=? LIMIT 1');$q->execute([$periodId]);
    if($q->fetchColumn())throw new RuntimeException('Đã có lượt xét tuyển; không tiếp nhận phúc khảo mới.');
    $subjects=appeal_eligible_subjects($pdo,(int)$candidate['id'],$periodId);
}catch(Throwable $e){
    if($e instanceof PDOException){error_log($e->getMessage());$error='Không thể kiểm tra điều kiện phúc khảo. Vui lòng thử lại sau.';}
    else $error=$e->getMessage();
}
if($_SERVER['REQUEST_METHOD']==='POST'){
    require_csrf();
    try{
        $action=(string)($_POST['action'] ?? 'preview');
        if($action==='cancel'){
            unset($_SESSION['appeal_confirmation'][$pendingKey]);
            header('Location: '.url('/results/exam.php?period_id='.$periodId));exit;
        }
        if($error!=='')throw new RuntimeException($error);
        if($action==='confirm'){
            $pending=$_SESSION['appeal_confirmation'][$pendingKey] ?? null;
            if(!$pending || !hash_equals($pending['token'],(string)($_POST['confirmation_token'] ?? '')))throw new RuntimeException('Thông tin xác nhận không còn hợp lệ. Vui lòng kiểm tra và gửi lại.');
            if((string)$pending['fee_amount']!==(string)$window['fee_amount'])throw new RuntimeException('Phí phúc khảo đã thay đổi. Vui lòng xem trước và xác nhận lại.');
            create_appeal($pdo,(int)$candidate['id'],$periodId,$pending['subject_id'],$pending['reason']);
            unset($_SESSION['appeal_confirmation'][$pendingKey]);
            $_SESSION['appeal_submitted_period']=$periodId;
            header('Location: '.url('/appeals/track.php?period_id='.$periodId));exit;
        }
        if($action!=='preview')throw new InvalidArgumentException('Thao tác không hợp lệ.');
        if($reason==='')throw new InvalidArgumentException('Lý do phúc khảo không được để trống.');
        $subject=null;foreach($subjects as $s)if((int)$s['id']===$subjectId && !$s['appeal_id'])$subject=$s;
        if(!$subject)throw new RuntimeException('Môn thi không đủ điều kiện hoặc đã đăng ký phúc khảo.');
        $confirmation=['subject_id'=>$subjectId,'subject_name'=>$subject['name'],'score'=>$subject['total_score'],'reason'=>$reason,'fee_amount'=>$window['fee_amount'],'token'=>bin2hex(random_bytes(24))];
        $_SESSION['appeal_confirmation'][$pendingKey]=$confirmation;
    }catch(Throwable $e){
        if($e instanceof PDOException){error_log($e->getMessage());$error='Không thể gửi yêu cầu phúc khảo. Vui lòng tải lại và kiểm tra trạng thái đơn.';}
        else $error=$e->getMessage();
    }
}
workflow_layout_start('Đăng ký phúc khảo','appeals');
?>
<h1 class="h3">Đăng ký phúc khảo</h1>
<?php $appealConfig=$periodId>0?period_configuration($pdo,$periodId):null;if(!isset($_GET['period_id']) && !isset($_POST['period_id']) && $appealConfig && $appealConfig['settings']['mode']==='simulation'):?><p class="alert alert-warning">MÔ PHỎNG — Không phải quy trình tuyển sinh chính thức.</p><?php endif;?>
<p>Chọn môn đã công bố điểm, nhập lý do và kiểm tra thông tin trước khi xác nhận gửi. Mỗi môn chỉ đăng ký một lần.</p>
<p><a href="<?=e(url('/results/exam.php?period_id='.$periodId))?>">Xem điểm thi</a> · <a href="<?=e(url('/appeals/track.php?period_id='.$periodId))?>">Theo dõi phúc khảo</a></p>
<?php if($error):?><p class="alert alert-warning" role="alert"><?=e($error)?></p><?php endif;?>
<form method="get" class="d-flex flex-wrap gap-2 align-items-end mb-3"><label class="form-label">Kỳ tuyển sinh <?php candidate_exam_period_options($candidatePeriods,$periodId);?></label><button class="btn btn-outline-primary mb-2">Xem môn được phép phúc khảo</button></form>
<?php if($confirmation):?>
<section class="card p-3 mb-3" aria-labelledby="appeal-confirm-title">
<h2 class="h5" id="appeal-confirm-title">Kiểm tra và xác nhận yêu cầu</h2>
<p>Môn: <strong><?=e($confirmation['subject_name'])?></strong> · Điểm gốc: <?=e((string)$confirmation['score'])?></p>
<p>Lý do: <?=nl2br(e($confirmation['reason']))?></p>
<p>Phí: <?= $confirmation['fee_amount']===null?'Chưa cấu hình mức phí':number_format((float)$confirmation['fee_amount'],0,',','.').' đồng' ?>.</p>
<?php if((float)$confirmation['fee_amount']>0):?><p>Đơn sẽ ghi nhận trạng thái chờ thanh toán; thao tác gửi đơn chưa xác nhận đã thu phí.</p><?php endif;?>
<form method="post"><?=csrf_field()?><input type="hidden" name="period_id" value="<?=$periodId?>"><input type="hidden" name="confirmation_token" value="<?=e($confirmation['token'])?>"><button class="btn btn-primary" name="action" value="confirm">Xác nhận gửi yêu cầu</button> <button class="btn btn-secondary" name="action" value="cancel">Hủy, không gửi</button></form>
</section>
<?php elseif($subjects):?>
<form method="post" class="card p-3"><?=csrf_field()?><input type="hidden" name="period_id" value="<?=$periodId?>">
<label class="form-label">Môn thi<select class="form-select" name="subject_id" required><option value="">Chọn môn</option><?php foreach($subjects as $s):?><option value="<?=$s['id']?>" <?=(int)$s['id']===$subjectId?'selected':''?> <?=$s['appeal_id']?'disabled':''?>><?=e($s['name'].' · Điểm: '.$s['total_score'].($s['appeal_id']?' · Đã đăng ký':''))?></option><?php endforeach;?></select></label>
<label class="form-label">Lý do phúc khảo<textarea class="form-control" name="reason" rows="5" required><?=e($reason)?></textarea></label>
<div><button class="btn btn-primary" name="action" value="preview">Kiểm tra yêu cầu</button> <a class="btn btn-outline-secondary" href="<?=e(url('/results/exam.php?period_id='.$periodId))?>">Quay lại xem điểm</a></div></form>
<?php elseif(!$error):?><p>Không có môn thi đủ điều kiện đăng ký phúc khảo.</p><?php endif;?>
<?php workflow_layout_end();?>
