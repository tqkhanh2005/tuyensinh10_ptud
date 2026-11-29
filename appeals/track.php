<?php
/**
 * FR/UC: UC28 — Theo dõi phúc khảo.
 * Vai trò: candidate; chính chủ.
 * Mô tả: Phục vụ thao tác theo dõi phúc khảo.
 * Luồng: Chọn đơn -> kiểm tra hạn và phân công -> xử lý hoặc xem trạng thái.
 * Dữ liệu: appeal_requests, appeal_results.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../includes/core/config.php';
require_once __DIR__.'/../includes/core/auth.php';
require_once __DIR__.'/../includes/candidates/candidate_service.php';
require_once __DIR__.'/../includes/appeals/appeal_service.php';

require_role('candidate');

$pdo = db();
$user = auth_user();
$candidate = candidate_for_current_user($pdo, (int)$user['user_id']);
if (!$candidate) {
    http_response_code(404);
    exit('Không tìm thấy hồ sơ thí sinh.');
}

$tamperId = filter_input(INPUT_GET, 'candidate_id', FILTER_VALIDATE_INT)
    ?: filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);
if ($tamperId && $tamperId !== (int)$candidate['id']) {
    http_response_code(403);
    exit('403 Forbidden: Bạn không có quyền theo dõi phúc khảo của thí sinh khác.');
}

require_once __DIR__.'/../includes/portal/candidate_exam_periods.php';
$candidatePeriods=candidate_exam_periods($pdo,(int)$candidate['id']);
$periodId = (int)($_GET['period_id'] ?? ($candidatePeriods[0]['id'] ?? 0));
$error = '';
$rows = [];

if ($periodId <= 0) {
    $error = 'Vui lòng chọn kỳ tuyển sinh.';
} else {
    try {
        $rows = candidate_appeals($pdo, (int)$candidate['id'], $periodId);
    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}
?>
<?php require_once __DIR__ . '/../includes/layout/workflow_layout.php'; workflow_layout_start('Theo dõi trạng thái phúc khảo', 'appeals-track'); ?>
<h1>Theo dõi trạng thái phúc khảo</h1>
<?php if(($_SESSION['appeal_submitted_period'] ?? null)===$periodId):unset($_SESSION['appeal_submitted_period']);?><p class="alert alert-success" role="status">Đã gửi yêu cầu phúc khảo. Bạn có thể theo dõi trạng thái bên dưới.</p><?php endif;?>
<p><a href="<?=e(url('/results/exam.php?period_id='.$periodId))?>">Xem điểm thi</a> · <a href="<?=e(url('/appeals/register.php?period_id='.$periodId))?>">Đăng ký phúc khảo</a></p>
<form method="get">
    <label>Kỳ tuyển sinh
        <?php candidate_exam_period_options($candidatePeriods,$periodId);?>
    </label>
    <button type="submit">Xem trạng thái</button>
</form>
<?php if ($error): ?>
    <p><?=e($error)?></p>
<?php elseif (!$rows): ?>
    <p>Chưa có thông tin yêu cầu phúc khảo.</p>
<?php else: ?>
<table border="1" cellpadding="6">
    <tr>
        <th>Môn thi</th>
        <th>Thời gian đăng ký</th>
        <th>Trạng thái</th>
        <th>Điểm phúc khảo</th>
        <th>Chi tiết kết quả</th>
    </tr>
    <?php foreach ($rows as $r): ?>
    <tr>
        <td><?=e($r['subject_code'].' - '.$r['subject_name'])?></td>
        <td><?=e($r['submitted_at'])?></td>
        <td><?=e(appeal_status_label($r['status']))?></td>
        <td>
            <?php if ($r['status'] === 'completed' && $r['new_score'] !== null): ?>
                <?=e((string)$r['new_score'])?>
            <?php else: ?>
                Chưa có kết quả
            <?php endif; ?>
        </td>
        <td>
            <?php if ($r['status'] === 'completed' && $r['change_reason'] !== null): ?>
                <?=e($r['change_reason'])?>
            <?php else: ?>
                Kết quả phúc khảo chưa được cập nhật
            <?php endif; ?>
        </td>
    </tr>
    <?php endforeach; ?>
</table>
<?php endif; ?>
<?php workflow_layout_end(); ?>
