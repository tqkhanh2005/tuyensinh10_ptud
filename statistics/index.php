<?php
/**
 * FR/UC: UC36 — Xem thống kê.
 * Vai trò: statistics.view; giáo viên theo trường.
 * Mô tả: Phục vụ thao tác xem thống kê.
 * Luồng: Chọn kỳ -> chọn phạm vi -> xem thống kê.
 * Dữ liệu: candidates, aspirations, admission_results, enrollment_confirmations.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../includes/core/config.php';
require_once __DIR__.'/../includes/core/auth.php';
require_once __DIR__.'/../publication/services/publication_service.php';

require_permission('statistics.view');
require_once __DIR__.'/../publication/services/statistics_chart.php';

$pdo = db();
require_once __DIR__.'/../includes/portal/portal_helper.php';
if(!auth_is_admin()){http_response_code(403);exit('Báo cáo toàn kỳ chỉ dành cho quản trị.');}
$periods=$pdo->query('SELECT id,name FROM admission_periods ORDER BY (status="published") DESC,id DESC')->fetchAll();
$pid = (int)($_GET['period_id'] ?? ($periods[0]['id']??0));
$type = (string)($_GET['type'] ?? 'admission_result');
$error = '';
$rows = [];

if ($pid <= 0) {
    $error = 'Vui lòng chọn kỳ tuyển sinh.';
} elseif (!in_array($type, ['profile_status', 'admission_result'], true)) {
    $error = 'Loại thống kê không hợp lệ.';
} else {
    try {
        $rows = statistics($pdo, $pid, $type);
    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}
require_once __DIR__ . '/../includes/layout/admin_layout.php';

$pageTitle = 'Thống kê - Báo cáo tuyển sinh';
$activePage = 'statistics';

admin_layout_start('Thống kê - Báo cáo tuyển sinh', 'statistics', ['Thống kê - báo cáo' => '']);
?>
<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h1 class="h3 fw-bold mb-1">Thống kê - Báo cáo tuyển sinh</h1>
    <p class="text-muted mb-0">Tổng hợp dữ liệu hồ sơ đăng ký và kết quả xét tuyển theo từng kỳ tuyển sinh.</p>
  </div>
</div>

<!-- Bộ lọc thống kê -->
<div class="card border-0 shadow-sm rounded-4 mb-4 bg-white">
  <div class="card-body p-4">
    <form method="get" class="row g-3 align-items-end">
      <div class="col-md-5">
        <label class="form-label small fw-semibold text-secondary">Kỳ tuyển sinh *</label>
        <select class="form-select" name="period_id" required><?php foreach($periods as $p):?><option value="<?=$p['id']?>" <?=$pid===(int)$p['id']?'selected':''?>><?=e($p['name'])?></option><?php endforeach;?></select>
      </div>
      <div class="col-md-5">
        <label class="form-label small fw-semibold text-secondary">Loại báo cáo thống kê *</label>
        <select name="type" class="form-select" required>
          <option value="profile_status" <?= $type === 'profile_status' ? 'selected' : '' ?>>Tình trạng hồ sơ thí sinh</option>
          <option value="admission_result" <?= $type === 'admission_result' ? 'selected' : '' ?>>Kết quả xét tuyển</option>
        </select>
      </div>
      <div class="col-md-2">
        <button type="submit" class="btn btn-primary w-100 fw-semibold">
          Xem báo cáo
        </button>
      </div>
    </form>
  </div>
</div>

<?php if ($error): ?>
  <div class="alert alert-danger mb-4"><?= e($error) ?></div>
<?php elseif (!$rows && $pid > 0): ?>
  <div class="alert alert-info mb-4">Chưa có dữ liệu thống kê cho kỳ tuyển sinh này.</div>
<?php elseif ($rows): ?>
  <?php require __DIR__.'/../views/statistics_charts.php'; ?>
<?php endif; ?>
<?php admin_layout_end(); ?>
