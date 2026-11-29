<?php
/**
 * FR/UC: UC37 — Phân bố điểm thi.
 * Vai trò: exam.allocate.
 * Mô tả: Phục vụ thao tác phân bố điểm thi.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: exam_allocations, exam_sites, aspirations.
 */

declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/../includes/exam/exam_service.php';
require_permission('exam.allocate');
$pdo = db();
$periodId = (int)($_POST['period_id'] ?? $_GET['period_id'] ?? $pdo->query('SELECT MAX(id) FROM admission_periods')->fetchColumn());
$error = '';
$message = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    require_csrf();
    try {
        $assignments = (array)($_POST['site'] ?? []);
        if (($_POST['mode'] ?? '') === 'auto') $assignments = allocation_preview($pdo, $periodId);
        save_allocations($pdo, $periodId, $assignments);
        $message = 'Phân bố thí sinh thành công.';
    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}
$candidates = candidate_rows($pdo, $periodId);
$sites = exam_sites($pdo, $periodId);
$periods=$pdo->query('SELECT id,name FROM admission_periods ORDER BY id DESC')->fetchAll();
$candidateTotal=(int)$pdo->query('SELECT COUNT(*) FROM candidates')->fetchColumn();
?>
<?php require_once __DIR__ . '/../includes/layout/workflow_layout.php'; workflow_layout_start('Phân bố thí sinh', 'exam'); ?>
    <h1>Phân bố thí sinh vào điểm thi</h1><?php if ($message): ?><p><?= e($message) ?></p><?php endif; ?><?php if ($error): ?><p><?= e($error) ?></p><?php endif; ?>
    <form method="get" class="mb-3"><label class="form-label">Kỳ tuyển sinh<select class="form-select" name="period_id"><?php foreach($periods as $period):?><option value="<?=(int)$period['id']?>" <?=(int)$period['id']===$periodId?'selected':''?>><?=e($period['name'])?></option><?php endforeach;?></select></label> <button class="btn btn-outline-primary">Xem</button></form>
    <p class="alert alert-info">Có <?=$candidateTotal?> hồ sơ trong quản lý thí sinh; <?=count($candidates)?> thí sinh đủ điều kiện thuộc kỳ đang chọn. Danh sách phân điểm lấy học sinh đã đăng ký nguyện vọng trong kỳ hoặc đã được phân điểm ở kỳ này. Tạo kỳ mới không tự chuyển hồ sơ từ kỳ khác; thí sinh cần đăng ký nguyện vọng cho kỳ mới.</p>
    <form method="post"><?= csrf_field() ?><input type="hidden" name="period_id" value="<?= $periodId ?>">
        <button name="mode" value="auto">Phân bố tự động</button>
        <table border="1">
            <tr>
                <th>SBD</th>
                <th>Thí sinh</th>
                <th>Điểm thi</th>
            </tr>
            <?php foreach ($candidates as $c): ?><tr>
                    <td><?= e((string)$c['candidate_code']) ?></td>
                    <td><?= e($c['full_name']) ?></td>
                    <td>
                        <select name="site[<?= $c['id'] ?>]">
                            <option value="">--</option><?php foreach ($sites as $s): ?>
                                <option value="<?= $s['id'] ?>" <?= ((int)($c['allocated_site_id'] ?? 0) === (int)$s['id']) ? 'selected' : '' ?>><?= e($s['name']) ?> (<?= e((string)$s['capacity']) ?>)</option><?php endforeach; ?>
                        </select>
                    </td>
                </tr><?php endforeach; ?>
        </table><button name="mode" value="manual">Xác nhận phân bố thủ công</button>
    </form>
<?php workflow_layout_end(); ?>
