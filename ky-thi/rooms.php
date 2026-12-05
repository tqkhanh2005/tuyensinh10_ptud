<?php
/**
 * FR/UC: UC01–02, UC04, UC16, UC37–38 — Tổ chức thi và chấm thi.
 * Vai trò: Người có quyền tương ứng; thí sinh xem phiếu của mình.
 * Mô tả: Phục vụ thao tác tổ chức thi và chấm thi.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: exam_sites, exam_rooms, exam_papers, scores.
 */

declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/services/exam_service.php';
require_once __DIR__ . '/services/exam_directory_import.php';
require_permission('room.assign'); // Chủ tịch Hội đồng coi thi tạo phòng cho điểm thi của hội đồng mình
$pdo = db();
$siteId = (int)($_GET['site_id'] ?? $_POST['site_id'] ?? 0);
$context=$pdo->prepare('SELECT admission_period_id FROM exam_sites WHERE id=?');$context->execute([$siteId]);$periodId=(int)$context->fetchColumn();
$error = '';
if (isset($_GET['template'])) exam_directory_template('rooms', (string)$_GET['template']);
if ($siteId < 1) $error = 'Hội đồng chưa được gắn điểm thi. Nhờ Sở GD&ĐT cập nhật điểm thi phụ trách cho hội đồng.';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    require_csrf();
    try {
        if (($_POST['action'] ?? '') === 'import') {
            $count = exam_directory_upload($pdo, 'rooms', $siteId, $_FILES['directory_file'] ?? []);
        } else {
            create_exam_room($pdo, array_merge($_POST, ['site_id'=>$siteId]));
            $count = 1;
        }
        $_SESSION['exam_rooms_notice'] = 'Đã tạo '.$count.' phòng thi.';
        header('Location: ' . url('/ky-thi/rooms.php?site_id=' . $siteId));
        exit;
    } catch (Throwable $e) {
        $error = $e instanceof PDOException ? 'Không thể tạo phòng thi. Kiểm tra dữ liệu hoặc mã trùng.' : $e->getMessage();
    }
}
$rooms = exam_rooms($pdo, $siteId);
$notice = $_SESSION['exam_rooms_notice'] ?? ''; unset($_SESSION['exam_rooms_notice']);

require_once __DIR__ . '/../includes/layout/admin_layout.php';

$pageTitle = 'Quản lý phòng thi';
$activePage = 'councils';

admin_layout_start('Tạo phòng thi', 'councils', [
    'Hội đồng coi thi' => url('/hoi-dong/dashboard.php'),
    'Tạo phòng thi' => '',
]);
?>
<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h1 class="h3 fw-bold mb-1">Tạo phòng thi</h1>
    <p class="text-muted mb-0">Tạo phòng thi và sức chứa cho điểm thi do hội đồng phụ trách.</p>
  </div>
  <a class="btn btn-outline-primary" href="<?= e(url('/ky-thi/rooms_assign.php?site_id=' . $siteId . '&period_id=' . $periodId)) ?>">
    Sắp xếp thí sinh vào phòng
  </a>
</div>

<?php if ($error): ?>
  <div class="alert alert-danger mb-4"><?= e($error) ?></div>
<?php endif; ?>

<!-- Form thêm phòng -->
<?php if ($notice): ?><div class="alert alert-success"><?= e($notice) ?></div><?php endif; ?>
<div class="card border-0 shadow-sm rounded-4 mb-4"><div class="card-body p-4">
  <h2 class="h5">Tạo phòng thi từ Excel / CSV</h2>
  <p>Nhập các cột Mã phòng, Tên phòng, Sức chứa. Phòng được tạo tại điểm thi đang chọn. Tối đa 1000 dòng, 2 MB; tổng sức chứa phòng không vượt sức chứa điểm thi. Nếu có dòng lỗi, toàn bộ tệp sẽ không được lưu.</p>
  <p><a href="?site_id=<?= $siteId ?>&amp;template=xlsx">Tải mẫu Excel (.xlsx)</a> · <a href="?site_id=<?= $siteId ?>&amp;template=csv">Tải mẫu CSV</a></p>
  <form method="post" enctype="multipart/form-data" class="d-flex flex-wrap gap-2">
    <?= csrf_field() ?><input type="hidden" name="site_id" value="<?= $siteId ?>"><input type="hidden" name="action" value="import">
    <label for="rooms_file" class="visually-hidden">Tệp phòng thi</label><input id="rooms_file" class="form-control w-auto" type="file" name="directory_file" accept=".xlsx,.csv" required>
    <button class="btn btn-primary" <?= $siteId < 1 ? 'disabled' : '' ?>>Nhập phòng thi</button>
  </form>
</div></div>
<div class="card border-0 shadow-sm rounded-4 mb-4 bg-white">
  <div class="card-header bg-white border-bottom py-3 px-4">
    <h6 class="mb-0 fw-bold text-dark">Thêm phòng thi mới</h6>
  </div>
  <div class="card-body p-4">
    <form method="post" class="row g-3">
      <?= csrf_field() ?>
      <input type="hidden" name="site_id" value="<?= $siteId ?>">
      <div class="col-md-4">
        <label class="form-label small fw-semibold">Mã phòng *</label>
        <input class="form-control" name="room_code" placeholder="VD: P01" required>
      </div>
      <div class="col-md-5">
        <label class="form-label small fw-semibold">Tên phòng *</label>
        <input class="form-control" name="name" placeholder="VD: Phòng thi số 01" required>
      </div>
      <div class="col-md-3">
        <label class="form-label small fw-semibold">Sức chứa *</label>
        <div class="input-group">
          <input type="number" min="1" step="1" class="form-control" name="capacity" placeholder="24" required>
          <button class="btn btn-primary" type="submit">Thêm</button>
        </div>
      </div>
    </form>
  </div>
</div>

<!-- Bảng danh sách phòng -->
<div class="card border-0 shadow-sm rounded-4 overflow-hidden bg-white">
  <div class="card-header bg-white border-bottom py-3 px-4 d-flex justify-content-between align-items-center">
    <h6 class="mb-0 fw-bold text-dark">Danh sách phòng thi</h6>
    <span class="badge bg-primary bg-opacity-10 text-primary rounded-pill px-3 py-1.5 fw-semibold"><?= count($rooms) ?> phòng</span>
  </div>
  <div class="table-responsive">
    <table class="table table-hover align-middle mb-0">
      <thead class="table-light">
        <tr>
          <th style="width: 150px;">Mã phòng</th>
          <th>Tên phòng</th>
          <th class="text-end" style="width: 150px;">Sức chứa</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($rooms as $r): ?>
          <tr>
            <td class="font-monospace fw-bold text-primary"><?= e($r['room_code']) ?></td>
            <td class="fw-semibold text-dark"><?= e($r['name']) ?></td>
            <td class="text-end font-monospace"><?= e((string)$r['capacity']) ?> thí sinh</td>
          </tr>
        <?php endforeach; ?>
        <?php if (!$rooms): ?>
          <tr>
            <td colspan="3" class="text-center py-5 text-muted">Chưa có phòng thi nào cho điểm thi này.</td>
          </tr>
        <?php endif; ?>
      </tbody>
    </table>
  </div>
</div>
<?php
admin_layout_end();
