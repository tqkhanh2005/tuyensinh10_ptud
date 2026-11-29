<?php
/**
 * FR/UC: UC24 — Xem điểm thi.
 * Vai trò: candidate; chính chủ.
 * Mô tả: Phục vụ thao tác xem điểm thi.
 * Luồng: Chọn kỳ -> đối chiếu công bố và phạm vi -> hiển thị kết quả.
 * Dữ liệu: scores, publication_events, appeal_results.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../includes/core/config.php';
require_once __DIR__.'/../includes/core/auth.php';
require_once __DIR__.'/../includes/candidates/candidate_service.php';
require_once __DIR__.'/../includes/publication/publication_service.php';
require_once __DIR__.'/../includes/appeals/appeal_service.php';

require_role('candidate');

$pdo = db();
$user = auth_user();
$candidate = candidate_find_by_user((int)$user['user_id']);
if (!$candidate) {
    http_response_code(404);
    exit('Không tìm thấy hồ sơ thí sinh.');
}

$tamperId = filter_input(INPUT_GET, 'candidate_id', FILTER_VALIDATE_INT)
    ?: filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
if ($tamperId && $tamperId !== (int)$candidate['id']) {
    http_response_code(403);
    exit('403 Forbidden: Bạn không có quyền xem điểm của thí sinh khác.');
}

require_once __DIR__.'/../includes/portal/candidate_exam_periods.php';
$candidatePeriods=candidate_exam_periods($pdo,(int)$candidate['id']);
$periodId = (int)($_GET['period_id'] ?? ($candidatePeriods[0]['id'] ?? 0));
$error = '';
$rows = [];
$appealError = '';
$appealSubjects = [];
$appeals = [];
$window = null;

if ($periodId <= 0) {
    $error = 'Vui lòng chọn kỳ tuyển sinh.';
} elseif (!in_array($periodId,array_map('intval',array_column($candidatePeriods,'id')),true)) {
    $error = 'Kỳ tuyển sinh không thuộc hồ sơ của bạn.';
} else {
    try {
        $rows = public_exam_results($pdo, $periodId, (int)$candidate['id']);
    } catch (Throwable $e) {
        if($e instanceof PDOException){error_log($e->getMessage());$error='Không thể hiển thị thông tin điểm thi. Vui lòng thử lại sau.';}
        else $error = $e->getMessage();
    }
}
if($rows){
    try {
        $appeals=array_column(candidate_appeals($pdo,(int)$candidate['id'],$periodId),null,'subject_code');
        $window=appeal_window_open($pdo,$periodId);
        $appealSubjects=array_column(appeal_eligible_subjects($pdo,(int)$candidate['id'],$periodId),null,'subject_code');
        $q=$pdo->prepare('SELECT 1 FROM admission_runs WHERE admission_period_id=? LIMIT 1');$q->execute([$periodId]);
        if($q->fetchColumn()){$appealSubjects=[];$appealError='Đã có lượt xét tuyển; không tiếp nhận phúc khảo mới.';}
    }catch(Throwable $e){
        $appealSubjects=[];
        if($e instanceof PDOException){error_log($e->getMessage());$appealError='Chưa thể kiểm tra điều kiện phúc khảo. Vui lòng thử lại sau.';}
        else $appealError=$e->getMessage();
    }
}
?>
<?php require_once __DIR__ . '/../includes/layout/workflow_layout.php'; workflow_layout_start('Xem điểm thi', 'scores'); ?>
<h1 class="h3">Xem điểm thi đã công bố</h1>
<?php $scoreConfig=$periodId>0?period_configuration($pdo,$periodId):null;if(!isset($_GET['period_id']) && $scoreConfig && $scoreConfig['settings']['mode']==='simulation'):?><p class="alert alert-warning">MÔ PHỎNG — Không phải kết quả tuyển sinh chính thức.</p><?php endif;?>
<p>Chỉ hiển thị điểm của bạn sau khi Sở GD&amp;ĐT công bố. Kết quả phúc khảo hoàn tất sẽ thay thế điểm dùng xét tuyển và vẫn giữ điểm gốc để đối chiếu.</p>
<form method="get" class="d-flex flex-wrap gap-2 align-items-end mb-3">
    <label>Kỳ tuyển sinh
        <?php candidate_exam_period_options($candidatePeriods,$periodId);?>
    </label>
    <button type="submit" class="btn btn-primary">Xem điểm</button>
</form>
<?php if ($error): ?>
    <p class="alert alert-info" role="status"><?=e($error)?></p>
<?php elseif (!$rows): ?>
    <p>Chưa có dữ liệu điểm thi cho kỳ tuyển sinh này.</p>
<?php else: ?>
<?php if($appealError):?><p class="alert alert-info"><?=e($appealError)?></p><?php endif;?>
<?php if($window && !ADMISSION_BYPASS_TIME_LIMITS):?><p>Thời gian đăng ký phúc khảo: <?=e($window['start_at'])?> – <?=e($window['end_at'])?>.</p><?php endif;?>
<div class="table-responsive"><table class="table table-bordered align-middle">
    <thead><tr><th>SBD</th><th>Họ tên</th><th>Môn</th><th>Điểm gốc</th><th>Điểm hiện tại</th><th>Phúc khảo</th></tr></thead><tbody>
    <?php foreach ($rows as $r): ?>
    <tr>
        <td><?=e($r['candidate_code'])?></td>
        <td><?=e($r['full_name'])?></td>
        <td><?=e($r['subject_name'])?></td>
        <td><?=$r['attendance_status']==='absent'?'Vắng thi':e((string)($r['original_score'] ?? 'Chưa có điểm'))?></td>
        <td><?=$r['attendance_status']==='absent'?'Vắng thi':e((string)$r['total_score'])?><?php if($r['appeal_score']!==null):?><small class="d-block">Sau phúc khảo · Điểm gốc <?=e((string)$r['original_score'])?></small><?php endif;?></td>
        <td><?php $appeal=$appeals[$r['subject_code']] ?? null;$subject=$appealSubjects[$r['subject_code']] ?? null;?>
        <?php if($appeal):?><a href="<?=e(url('/appeals/track.php?period_id='.$periodId))?>"><?=e(appeal_status_label($appeal['status']))?></a>
        <?php elseif($subject && !$subject['appeal_id'] && auth_has_permission('appeal.submit')):?><a class="btn btn-sm btn-outline-primary" href="<?=e(url('/appeals/register.php?period_id='.$periodId.'&subject_id='.$subject['id']))?>">Đăng ký phúc khảo</a>
        <?php else:?>Chưa đủ điều kiện đăng ký<?php endif;?></td>
    </tr>
    <?php endforeach; ?>
</tbody></table></div>
<a class="btn btn-outline-secondary" href="<?=e(url('/appeals/track.php?period_id='.$periodId))?>">Theo dõi phúc khảo</a>
<?php endif; ?>
<?php workflow_layout_end(); ?>
