<?php
/**
 * FR/UC: UC08–11 — Thành lập hội đồng.
 * Vai trò: Người có quyền council.manage.
 * Mô tả: Phục vụ thao tác thành lập hội đồng.
 * Luồng: Chọn kỳ và loại -> chọn thành viên -> kiểm tra và lưu.
 * Dữ liệu: councils, council_members, council_subjects.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/../includes/councils/council_service.php';
require_permission('council.manage');
$pdo=db();
$periods=$pdo->query('SELECT id,name FROM admission_periods ORDER BY id DESC')->fetchAll();
$periodId=(int)($_GET['period_id']??($periods[0]['id']??0));
$type=$_GET['type']??null;
$error='';
$notice='';
// Xóa hội đồng tạo sai (chỉ khi chưa phát sinh dữ liệu).
if($_SERVER['REQUEST_METHOD']==='POST' && ($_POST['action']??'')==='delete'){
    require_csrf();
    try{
        council_delete($pdo,(int)($_POST['council_id']??0));
        $notice='Đã xóa hội đồng và các tài khoản do hội đồng tạo.';
    }catch(InvalidArgumentException $e){
        $error=$e->getMessage();
    }catch(Throwable $e){
        error_log('Council delete error: '.$e->getMessage());
        $error='Không thể xóa hội đồng. Vui lòng thử lại sau.';
    }
}
try{
    $councils=council_list($pdo,$periodId,$type);
}catch(Throwable $e){
    error_log('Council list error: ' . $e->getMessage());
    $councils=[];
    $error='Không thể tải danh sách hội đồng thi. Vui lòng thử lại sau.';
}
require_once __DIR__ . '/../includes/layout/admin_layout.php';

$pageTitle = 'Quản lý hội đồng thi';
$activePage = 'councils';

admin_layout_start('Quản lý hội đồng thi', 'councils', ['Quản lý kỳ thi' => '']);
?>
<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h1 class="h3 fw-bold mb-1">Thành lập hội đồng</h1>
    <p class="text-muted mb-0">Quản lý hội đồng theo kỳ tuyển sinh.</p>
  </div>
  <a class="btn btn-primary fw-medium px-3" href="<?= e(url('/councils/create.php?period_id=' . $periodId)) ?>">
    Thành lập hội đồng
  </a>
</div>
<div class="mb-3"><form method="get"><label class="form-label" for="council-period">Kỳ tuyển sinh</label><select id="council-period" class="form-select" name="period_id" onchange="this.form.submit()"><?php foreach($periods as $p):?><option value="<?=$p['id']?>" <?=$p['id']==$periodId?'selected':''?>><?=e($p['name'])?></option><?php endforeach;?></select><noscript><button>Xem</button></noscript></form></div>
<?php if ($error): ?>
  <div class="alert alert-danger mb-4"><?= e($error) ?></div>
<?php endif; ?>
<?php if ($notice): ?>
  <div class="alert alert-success mb-4"><?= e($notice) ?></div>
<?php endif; ?>
<div class="table-responsive bg-white rounded-4 shadow-sm">
  <table class="table table-hover align-middle mb-0">
    <thead class="table-light">
      <tr>
        <th>Loại</th>
        <th>Tên hội đồng</th>
        <th>Điểm thi</th>
        <th>Môn phụ trách</th>
        <th>Thời gian</th>
        <th>Trạng thái</th>
        <th class="text-end">Thao tác</th>
      </tr>
    </thead>
    <tbody>
      <?php foreach ($councils as $c): ?>
        <tr>
          <td><span class="badge bg-primary bg-opacity-10 text-primary rounded-pill"><?= e(council_type_label($c['council_type'])) ?></span></td>
          <td class="fw-semibold text-dark"><?= e($c['name']) ?></td>
          <td class="text-muted"><?= e($c['site_name'] ?? 'Chưa cập nhật') ?></td>
          <td class="text-muted"><?= e($c['subjects'] ?? 'Chưa cập nhật') ?></td>
          <td class="text-muted small"><?= e(trim(($c['start_at'] ?? '') . ' - ' . ($c['end_at'] ?? ''), ' -') ?: 'Chưa cập nhật') ?></td>
          <td><span class="badge bg-secondary bg-opacity-10 text-secondary rounded-pill"><?= e($c['status']) ?></span></td>
          <td class="text-end">
            <a class="btn btn-sm btn-outline-primary" href="<?= e(url('/councils/view.php?id=' . (int)$c['id'])) ?>">Xem</a>
            <form method="post" action="<?= e(url('/councils/index.php?period_id=' . $periodId)) ?>" class="d-inline" onsubmit="return confirm('Xóa hội đồng này? Các tài khoản đăng nhập do hội đồng tạo cũng sẽ bị xóa. Không thể hoàn tác.');">
              <?= csrf_field() ?>
              <input type="hidden" name="action" value="delete">
              <input type="hidden" name="council_id" value="<?= (int)$c['id'] ?>">
              <button type="submit" class="btn btn-sm btn-outline-danger">Xóa</button>
            </form>
          </td>
        </tr>
      <?php endforeach; ?>
      <?php if (!$councils): ?>
        <tr>
          <td colspan="7" class="text-center py-5 text-muted">Chưa có hội đồng trong kỳ này.</td>
        </tr>
      <?php endif; ?>
    </tbody>
  </table>
</div>
<?php
admin_layout_end();