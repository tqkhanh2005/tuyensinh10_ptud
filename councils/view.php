<?php
/**
 * FR/UC: UC08–11 — Thành lập hội đồng.
 * Vai trò: Sở GD&ĐT (council.manage).
 * Mô tả: Xem chi tiết một hội đồng (thông tin chung, môn phụ trách, thành viên và tài khoản) và xóa hội đồng tạo sai.
 * Dữ liệu: councils, council_members, council_subjects, council_member_accounts.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../includes/core/config.php';
require_once __DIR__.'/../includes/councils/council_service.php';
require_permission('council.manage');
$pdo=db();
$councilId=(int)($_GET['id'] ?? 0);
$council=$councilId>0 ? council_find($pdo,$councilId) : null;
if(!$council){
    http_response_code(404);
    exit('Hội đồng không tồn tại hoặc đã được xóa.');
}

$periodName=(string)($pdo->query('SELECT name FROM admission_periods WHERE id='.(int)$council['admission_period_id'])->fetchColumn() ?: '');
$siteName='';
if(!empty($council['exam_site_id'])){
    $q=$pdo->prepare('SELECT name FROM exam_sites WHERE id=?');$q->execute([(int)$council['exam_site_id']]);
    $siteName=(string)($q->fetchColumn() ?: '');
}
$subjects=[];
if($council['subject_ids']){
    $in=implode(',',array_map('intval',$council['subject_ids']));
    $subjects=$pdo->query('SELECT name FROM exam_subjects WHERE id IN ('.$in.') ORDER BY id')->fetchAll(PDO::FETCH_COLUMN);
}
// Tài khoản đăng nhập của từng thành viên (không hiển thị mật khẩu).
$accounts=[];
try{
    $q=$pdo->prepare('SELECT ca.council_member_id,u.username,u.active FROM council_member_accounts ca JOIN users u ON u.id=ca.user_id JOIN council_members cm ON cm.id=ca.council_member_id WHERE cm.council_id=?');
    $q->execute([$councilId]);
    foreach($q->fetchAll() as $a)$accounts[(int)$a['council_member_id']]=$a;
}catch(Throwable $e){
    error_log('Council view accounts error: '.$e->getMessage());
}
$roleLabels=council_member_roles((string)$council['council_type']);
$periodId=(int)$council['admission_period_id'];

require_once __DIR__.'/../includes/layout/admin_layout.php';
admin_layout_start('Chi tiết hội đồng','councils',['Thành lập hội đồng'=>url('/councils/index.php?period_id='.$periodId),'Chi tiết'=>'']);
?>
<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h1 class="h3 fw-bold mb-1"><?= e($council['name']) ?></h1>
    <span class="badge bg-primary bg-opacity-10 text-primary rounded-pill"><?= e(council_type_label((string)$council['council_type'])) ?></span>
    <span class="badge bg-secondary bg-opacity-10 text-secondary rounded-pill"><?= e((string)$council['status']) ?></span>
  </div>
  <div class="d-flex gap-2">
    <a class="btn btn-outline-secondary" href="<?= e(url('/councils/index.php?period_id='.$periodId)) ?>">Quay lại danh sách</a>
    <form method="post" action="<?= e(url('/councils/index.php?period_id='.$periodId)) ?>" onsubmit="return confirm('Xóa hội đồng này? Các tài khoản đăng nhập do hội đồng tạo cũng sẽ bị xóa. Không thể hoàn tác.');">
      <?= csrf_field() ?>
      <input type="hidden" name="action" value="delete">
      <input type="hidden" name="council_id" value="<?= (int)$council['id'] ?>">
      <button type="submit" class="btn btn-outline-danger">Xóa hội đồng</button>
    </form>
  </div>
</div>

<div class="bg-white rounded-4 shadow-sm p-4 mb-4">
  <h2 class="h5 fw-bold mb-3">Thông tin chung</h2>
  <dl class="row mb-0">
    <dt class="col-sm-3">Kỳ tuyển sinh</dt><dd class="col-sm-9"><?= e($periodName ?: 'Chưa cập nhật') ?></dd>
    <dt class="col-sm-3">Điểm thi phụ trách</dt><dd class="col-sm-9"><?= e($siteName ?: 'Chưa cập nhật') ?></dd>
    <dt class="col-sm-3">Môn phụ trách</dt><dd class="col-sm-9"><?= e($subjects ? implode(' | ',$subjects) : 'Chưa cập nhật') ?></dd>
    <dt class="col-sm-3">Thời gian</dt><dd class="col-sm-9"><?= e(trim(($council['start_at'] ?? '').' - '.($council['end_at'] ?? ''),' -') ?: 'Chưa cập nhật') ?></dd>
    <dt class="col-sm-3">Địa điểm</dt><dd class="col-sm-9"><?= e((string)($council['location'] ?? '') ?: 'Chưa cập nhật') ?></dd>
  </dl>
</div>

<div class="bg-white rounded-4 shadow-sm p-4">
  <h2 class="h5 fw-bold mb-3">Thành viên (<?= count($council['members']) ?>)</h2>
  <div class="table-responsive">
    <table class="table align-middle mb-0">
      <thead class="table-light"><tr><th>Cán bộ</th><th>Đơn vị</th><th>Vai trò</th><th>Nhiệm vụ</th><th>Tài khoản đăng nhập</th></tr></thead>
      <tbody>
      <?php foreach($council['members'] as $m): $acc=$accounts[(int)$m['id']] ?? null; ?>
        <tr>
          <td class="fw-semibold"><?= e($m['full_name']) ?></td>
          <td class="text-muted"><?= e((string)($m['workplace'] ?? '')) ?></td>
          <td><?= e($roleLabels[$m['role_name']] ?? (string)$m['role_name']) ?></td>
          <td class="text-muted"><?= e((string)($m['task_name'] ?? '')) ?></td>
          <td><?php if($acc): ?><code><?= e($acc['username']) ?></code><?= (int)$acc['active']===1 ? '' : ' <span class="badge bg-danger">Đã khóa</span>' ?><?php else: ?><span class="text-muted">Không có tài khoản</span><?php endif; ?></td>
        </tr>
      <?php endforeach; ?>
      <?php if(!$council['members']): ?><tr><td colspan="5" class="text-center text-muted py-4">Hội đồng chưa có thành viên.</td></tr><?php endif; ?>
      </tbody>
    </table>
  </div>
  <p class="text-muted small mt-3 mb-0">Mật khẩu mặc định của tài khoản hội đồng là 1111. Mật khẩu không được lưu để xem lại.</p>
</div>
<?php
admin_layout_end();