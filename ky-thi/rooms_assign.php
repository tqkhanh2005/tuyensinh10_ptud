<?php
/**
 * FR/UC: UC38 — Sắp xếp phòng thi.
 * Vai trò: exam.allocate.
 * Mô tả: Phục vụ thao tác sắp xếp phòng thi.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: room_assignments, exam_rooms, exam_allocations.
 */

declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/services/exam_service.php';
require_permission('room.assign');
$pdo = db();
$periodId = (int)($_GET['period_id'] ?? $_POST['period_id'] ?? 0);
$siteId = (int)($_GET['site_id'] ?? $_POST['site_id'] ?? 0);
$error = '';
$message = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    require_csrf();
    try {
        $assignments = (array)($_POST['room'] ?? []);
        if (($_POST['mode'] ?? '') === 'auto') $assignments = room_preview($pdo, $periodId, $siteId);
        save_room_assignments($pdo, $periodId, $siteId, $assignments);
        $message = 'Đã xếp phòng và tự động cấp SBD cho thí sinh hợp lệ. SBD đã cấp được giữ nguyên.';
    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}
$q = $pdo->prepare("SELECT c.id,c.candidate_code,c.full_name,n.exam_number,ra.exam_room_id AS assigned_room_id
                  FROM candidates c
                  JOIN exam_allocations a ON a.candidate_id=c.id
                    AND a.admission_period_id=:p AND a.exam_site_id=:s
                  LEFT JOIN room_assignments ra
                    ON ra.candidate_id=c.id AND ra.admission_period_id=:p2
                  LEFT JOIN exam_candidate_numbers n ON n.candidate_id=c.id AND n.admission_period_id=a.admission_period_id
                  WHERE c.status='active' AND c.eligible=1
                  ORDER BY c.candidate_code,c.id");
$q->execute(['p' => $periodId, 's' => $siteId, 'p2' => $periodId]);
$candidates = $q->fetchAll();
$rooms = exam_rooms($pdo, $siteId);
?>
<?php require_once __DIR__ . '/../includes/layout/workflow_layout.php'; workflow_layout_start('Sắp xếp phòng thi', 'exam'); ?>
    <h1>Sắp xếp thí sinh vào phòng thi</h1><?php if ($message): ?><p><?= e($message) ?></p><?php endif; ?><?php if ($error): ?><p><?= e($error) ?></p><?php endif; ?>
    <form method="post"><?= csrf_field() ?><input type="hidden" name="period_id" value="<?= $periodId ?>"><input type="hidden" name="site_id" value="<?= $siteId ?>">
        <button name="mode" value="auto">Sắp xếp tự động</button>
        <table border="1">
            <tr>
                <th>SBD</th>
                <th>Thí sinh</th>
                <th>Phòng</th>
            </tr>
            <?php foreach ($candidates as $c): ?><tr>
                    <td><?= e($c['exam_number'] ?? 'Chưa cấp') ?></td>
                    <td><?= e($c['full_name']) ?></td>
                    <td>
                        <select name="room[<?= $c['id'] ?>]">
                            <option value="">--</option><?php foreach ($rooms as $r): ?>
                                <option value="<?= $r['id'] ?>" <?= ((int)($c['assigned_room_id'] ?? 0) === (int)$r['id']) ? 'selected' : '' ?>><?= e($r['name']) ?> (<?= e((string)$r['capacity']) ?>)</option><?php endforeach; ?>
                        </select>
                    </td>
                </tr><?php endforeach; ?>
        </table>
        <button name="mode" value="manual">Xác nhận</button>
    </form>
<?php workflow_layout_end(); ?>
