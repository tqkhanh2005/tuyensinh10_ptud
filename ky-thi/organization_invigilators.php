<?php
/**
 * FR/UC: UC04 — Phân công cán bộ coi thi (theo môn thi, nhiều phòng một lượt).
 * Vai trò: Chủ tịch Hội đồng coi thi (invigilation.assign), chỉ trong điểm thi hội đồng phụ trách.
 * Luồng: (2) xem điểm thi + tình trạng phân công từng môn + cán bộ được đề cử
 *        -> (3) chọn môn -> (4) danh sách phòng, mỗi phòng 2 vị trí -> (5) chọn cán bộ
 *        -> (6, 8) kiểm tra toàn bộ -> (9) lưu, cập nhật trạng thái -> (10) gửi thông báo.
 *        Thay thế cán bộ (10.1) thực hiện ở trang invigilators.php theo từng phòng.
 * Dữ liệu: exam_invigilator_assignments, council_members, exam_sites.status, notifications.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);
require_permission('invigilation.assign');
require_once __DIR__.'/services/exam_service.php';
require_once __DIR__.'/../includes/layout/workflow_layout.php';

$pdo = db();
$scope = auth_council_scope();
if (!$scope || empty($scope['exam_site_id'])) rbac_forbidden();
$siteId = (int)$scope['exam_site_id'];
$periodId = (int)$scope['admission_period_id'];
$req = (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST') ? $_POST : $_GET;
$subjectId = (int)($req['subject_id'] ?? 0);
$selectedRoomId = (int)($req['room_id'] ?? 0);

$siteQ = $pdo->prepare('SELECT name,address,status FROM exam_sites WHERE id=?');
$siteQ->execute([$siteId]);
$site = $siteQ->fetch() ?: ['name' => '', 'address' => '', 'status' => ''];

$message = ''; $error = ''; $warning = '';
if (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST') {
    require_csrf();
    try {
      if (($_POST['action'] ?? '') === 'release') {
        $who = invigilator_release_idle($pdo, $siteId, $periodId, (int)($_POST['assignment_id'] ?? 0));
        $message = 'Đã gỡ phân công ' . $who . ' (phòng không có thí sinh). Cán bộ có thể được phân công phòng khác.';
      } else {
        $rows = [];
        foreach ((array)($_POST['rooms'] ?? []) as $roomId => $pair) {
            $rows[(int)$roomId] = ['invigilator_1' => (int)($pair['invigilator_1'] ?? 0), 'invigilator_2' => (int)($pair['invigilator_2'] ?? 0)];
        }
        $result = invigilator_assign_subject($pdo, $siteId, $periodId, $subjectId, $rows);
        $message = ($result['mode'] === 'supplement' ? 'Đã bổ sung phân công cho ' : 'Đã lưu phân công cho ') . $result['saved'] . ' phòng thi và gửi thông báo đến cán bộ coi thi.';
        if ($result['no_account'] > 0) $warning = $result['no_account'] . ' lượt phân công thuộc cán bộ chưa có tài khoản trong hệ thống nên không nhận được thông báo trực tuyến; cần thông báo trực tiếp.';
        if ($result['complete']) $message .= ' Toàn bộ môn thi tại điểm thi đã được phân công: điểm thi chuyển sang "Đã phân công".';
      }
    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}

$overview = invigilator_site_overview($pdo, $siteId, $periodId);
if ($subjectId && !isset($overview[$subjectId])) $subjectId = 0;
if (!$subjectId && $overview) $subjectId = (int)array_key_first($overview);
$current = $subjectId ? $overview[$subjectId] : null;
if (!$current || !isset($current['rooms'][$selectedRoomId])) $selectedRoomId = 0;
$candidates = [];
$firstRoom = $pdo->prepare('SELECT id FROM exam_rooms WHERE exam_site_id=? LIMIT 1');
$firstRoom->execute([$siteId]);
if ($rid = (int)$firstRoom->fetchColumn()) $candidates = invigilator_candidates($pdo, $rid);
$mode = invigilator_assign_mode($pdo, $periodId, $current['subject'] ?? null);
$lockReason = $mode['mode'] === 'blocked' ? $mode['reason'] : null;
$supplement = $mode['mode'] === 'supplement';

// Cán bộ đã dùng trong môn đang chọn (để hiển thị "chưa phân công" ở bước 2)
$busy = $current ? invigilator_busy_staff($pdo, $current['subject']) : [];

$fmtTime = static function (array $s): string {
    $d = $s['exam_date'] ? date('d/m/Y', strtotime((string)$s['exam_date'])) : '';
    $t = $s['start_time'] ? substr((string)$s['start_time'], 0, 5) . ($s['end_time'] ? '–' . substr((string)$s['end_time'], 0, 5) : '') : '';
    return trim($d . ' ' . $t);
};
$selfUrl = static fn(int $sid = 0): string => url('/ky-thi/organization_invigilators.php' . ($sid ? '?subject_id=' . $sid : ''));

workflow_layout_start('Phân công cán bộ coi thi', 'exam');
?>
<h1 class="h3 mb-1">Phân công cán bộ coi thi</h1>
<p class="text-muted mb-3">
  <strong><?= e((string)$site['name']) ?></strong><?= $site['address'] ? ' — ' . e((string)$site['address']) : '' ?>
  · Trạng thái điểm thi:
  <?php if ($site['status'] === 'assigned'): ?><span class="badge bg-success">Đã phân công</span>
  <?php else: ?><span class="badge bg-secondary">Chưa phân công đủ</span><?php endif; ?>
</p>

<?php if ($message): ?><div class="alert alert-success"><?= e($message) ?></div><?php endif; ?>
<?php if ($warning): ?><div class="alert alert-warning"><?= e($warning) ?></div><?php endif; ?>
<?php if ($error): ?><div class="alert alert-danger"><strong>Không lưu được phân công:</strong><br><?= nl2br(e($error)) ?></div><?php endif; ?>
<?php if ($lockReason): ?>
  <div class="alert alert-secondary"><?= e($lockReason) ?> Không thể phân công hoặc thay thế cán bộ coi thi cho môn này.</div>
<?php elseif ($supplement): ?>
  <div class="alert alert-info"><?= e((string)$mode['reason']) ?> Chỉ được <strong>bổ sung</strong> cán bộ cho các vị trí còn trống; muốn đổi cán bộ đã phân công, dùng nút <strong>Thay thế</strong> ở từng phòng.</div>
<?php endif; ?>

<div class="row g-3">
  <div class="col-lg-8">
    <div class="card mb-3">
      <div class="card-header fw-semibold">Tình trạng phân công theo môn thi</div>
      <div class="table-responsive">
        <table class="table table-sm align-middle mb-0">
          <thead><tr><th>Môn thi</th><th>Ca thi</th><th class="text-center">Phòng đủ / cần</th><th>Trạng thái</th><th></th></tr></thead>
          <tbody>
          <?php foreach ($overview as $sid => $o): ?>
            <tr class="<?= $sid === $subjectId ? 'table-primary' : '' ?>">
              <td><?= e((string)$o['subject']['name']) ?></td>
              <td><?= e($fmtTime($o['subject'])) ?></td>
              <td class="text-center"><?= (int)$o['done'] ?> / <?= (int)$o['needed'] ?></td>
              <td><?php if ($o['complete']): ?><span class="badge bg-success">Đã phân công</span><?php elseif ($o['needed'] === 0): ?><span class="badge bg-light text-dark">Chưa có phòng có thí sinh</span><?php else: ?><span class="badge bg-warning text-dark">Còn thiếu <?= (int)($o['needed'] - $o['done']) ?> phòng</span><?php endif; ?></td>
              <td class="text-end"><a class="btn btn-sm btn-outline-primary" href="<?= e($selfUrl((int)$sid)) ?>">Phân công</a></td>
            </tr>
          <?php endforeach; ?>
          <?php if (!$overview): ?><tr><td colspan="5" class="text-muted">Kỳ tuyển sinh chưa có môn thi.</td></tr><?php endif; ?>
          </tbody>
        </table>
      </div>
    </div>
  </div>
  <div class="col-lg-4">
    <div class="card mb-3">
      <div class="card-header fw-semibold">Cán bộ coi thi được đề cử (<?= count($candidates) ?>)</div>
      <ul class="list-group list-group-flush">
        <?php foreach ($candidates as $c): ?>
          <li class="list-group-item d-flex justify-content-between">
            <span><?= e((string)$c['full_name']) ?></span>
            <?php if ($current): ?><?= isset($busy[(int)$c['id']]) ? '<span class="badge bg-success" title="' . e($busy[(int)$c['id']]) . '">' . e('Đã phân công · ' . explode(' (', $busy[(int)$c['id']])[0]) . '</span>' : '<span class="badge bg-light text-dark">Chưa phân công</span>' ?><?php endif; ?>
          </li>
        <?php endforeach; ?>
        <?php if (!$candidates): ?><li class="list-group-item text-muted">Hội đồng chưa có cán bộ coi thi. Nhờ Sở GD&amp;ĐT bổ sung thành viên.</li><?php endif; ?>
      </ul>
      <?php if ($current): ?><div class="card-footer small text-muted">Trạng thái tính theo môn <?= e((string)$current['subject']['name']) ?>.</div><?php endif; ?>
    </div>
  </div>
</div>

<?php if ($current): ?>
<div class="card">
  <div class="card-header d-flex justify-content-between align-items-center">
    <span class="fw-semibold">Môn <?= e((string)$current['subject']['name']) ?> · <?= e($fmtTime($current['subject'])) ?></span>
    <span class="small text-muted">Một cán bộ chỉ coi một phòng trong cùng ca thi</span>
  </div>
  <?php if (!$current['rooms']): ?>
    <div class="card-body text-muted">Chưa có phòng thi nào tại điểm thi này.</div>
  <?php else: ?>
  <form method="get" class="card-body border-bottom">
    <input type="hidden" name="subject_id" value="<?= (int)$subjectId ?>">
    <label class="form-label" for="room-filter">Chọn phòng để phân công</label>
    <div class="d-flex gap-2">
      <select class="form-select" id="room-filter" name="room_id">
        <option value="0">Tất cả phòng thi</option>
        <?php foreach ($current['rooms'] as $rid => $cell): ?>
          <option value="<?= (int)$rid ?>"<?= $selectedRoomId === (int)$rid ? ' selected' : '' ?>><?= e((string)$cell['room']['name']) ?> (<?= (int)$cell['room']['candidates'] ?> thí sinh)</option>
        <?php endforeach; ?>
      </select>
      <button type="submit" class="btn btn-outline-primary text-nowrap">Xem phòng</button>
    </div>
    <div class="form-text">Có thể phân công trước cho phòng chưa có thí sinh. Chọn môn thi ở bảng trên để phân công theo từng ca.</div>
  </form>
  <form method="post" id="inv-form">
    <input type="hidden" name="room_id" value="<?= $selectedRoomId ?>">
    <?= csrf_field() ?>
    <input type="hidden" name="subject_id" value="<?= (int)$subjectId ?>">
    <div class="table-responsive">
      <table class="table align-middle mb-0">
        <thead><tr><th>Phòng thi</th><th class="text-center">Thí sinh</th><th>Giám thị 1</th><th>Giám thị 2</th></tr></thead>
        <tbody>
        <?php foreach ($current['rooms'] as $rid => $cell): if ($selectedRoomId && $selectedRoomId !== (int)$rid) continue; ?>
          <tr>
            <td><?= e((string)$cell['room']['name']) ?></td>
            <td class="text-center"><?= (int)$cell['room']['candidates'] ?></td>
            <?php foreach (['invigilator_1', 'invigilator_2'] as $pos): ?>
              <td>
                <?php if ($cell[$pos]): ?>
                  <?= e((string)$cell[$pos]['full_name']) ?>
                  <?php if (!$lockReason): ?><a class="btn btn-sm btn-link" href="<?= e(url('/ky-thi/invigilators.php?room_id=' . (int)$rid . '&subject_id=' . (int)$subjectId)) ?>">Thay thế</a><?php endif; ?>
                <?php elseif ($lockReason): ?>
                  <span class="text-muted">Chưa phân công</span>
                <?php else: ?>
                  <select class="form-select form-select-sm inv-select" name="rooms[<?= (int)$rid ?>][<?= $pos ?>]" data-room="<?= (int)$rid ?>">
                    <option value="">-- Chọn cán bộ --</option>
                    <?php foreach ($candidates as $c): $b = $busy[(int)$c['id']] ?? null; ?><option value="<?= (int)$c['id'] ?>"<?= $b ? ' disabled data-busy="1"' : '' ?>><?= e((string)$c['full_name']) ?><?= $b ? ' — đang coi ' . e($b) : '' ?></option><?php endforeach; ?>
                  </select>
                <?php endif; ?>
              </td>
            <?php endforeach; ?>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
    </div>
    <?php if ($current['missing']): ?>
      <div class="alert alert-warning m-3 mb-0">
        <strong>Phòng còn thiếu giám thị (<?= count($current['missing']) ?> vị trí):</strong>
        <?= e(implode('; ', $current['missing'])) ?>.
        <?php if ($lockReason): ?>Không thể bổ sung vì <?= e(lcfirst((string)$lockReason)) ?>
        <?php else: ?>Có thể lưu từng phòng; môn thi chỉ chuyển sang "Đã phân công" khi mọi phòng đủ Giám thị 1 và Giám thị 2.<?php endif; ?>
      </div>
    <?php endif; ?>
    <?php if (!$lockReason && $current['missing']): ?>
    <div class="card-footer d-flex gap-2 justify-content-end">
      <a class="btn btn-outline-secondary" href="<?= e($selfUrl((int)$subjectId)) ?>" onclick="return confirm('Hủy thao tác phân công? Các lựa chọn chưa lưu sẽ bị bỏ.')">Hủy</a>
      <button class="btn btn-primary" type="submit">Xác nhận lưu phân công</button>
    </div>
    <?php endif; ?>
  </form>
  <?php endif; ?>
</div>
<?php if ($current['idle']): ?>
<div class="card mt-3 border-warning">
  <div class="card-header fw-semibold">Phân công ở phòng chưa có thí sinh (<?= count($current['idle']) ?>)</div>
  <div class="card-body small text-muted pb-0">Các phòng này chưa có thí sinh. Có thể giữ phân công để chuẩn bị trước, hoặc gỡ nếu không sử dụng phòng để cán bộ có thể coi phòng khác cùng ca.</div>
  <table class="table table-sm align-middle mb-0">
    <thead><tr><th>Phòng thi</th><th>Vị trí</th><th>Cán bộ</th><th></th></tr></thead>
    <tbody>
    <?php foreach ($current['idle'] as $i): ?>
      <tr>
        <td><?= e((string)$i['room_name']) ?></td>
        <td><?= e(invigilator_position_label((string)$i['position'])) ?></td>
        <td><?= e((string)$i['full_name']) ?></td>
        <td class="text-end">
          <?php if (!$lockReason): ?>
          <form method="post" class="d-inline" onsubmit="return confirm('Gỡ phân công của <?= e((string)$i['full_name']) ?> tại <?= e((string)$i['room_name']) ?>?')">
            <?= csrf_field() ?>
            <input type="hidden" name="action" value="release">
            <input type="hidden" name="subject_id" value="<?= (int)$subjectId ?>">
            <input type="hidden" name="assignment_id" value="<?= (int)$i['id'] ?>">
            <button class="btn btn-sm btn-outline-danger" type="submit">Gỡ phân công</button>
          </form>
          <?php endif; ?>
        </td>
      </tr>
    <?php endforeach; ?>
    </tbody>
  </table>
</div>
<?php endif; ?>
<?php elseif ($overview): ?>
  <p class="text-muted">Chọn một môn thi ở bảng trên để phân công Giám thị 1 và Giám thị 2 cho các phòng.</p>
<?php endif; ?>

<script>
// Ngăn chọn trùng ngay trên giao diện: trong cùng môn (cùng ca), một cán bộ chỉ được chọn ở một ô.
(function () {
  var selects = Array.prototype.slice.call(document.querySelectorAll('.inv-select'));
  if (!selects.length) return;
  function refresh() {
    var chosen = {};
    selects.forEach(function (s) { if (s.value) chosen[s.value] = (chosen[s.value] || 0) + 1; });
    selects.forEach(function (s) {
      Array.prototype.forEach.call(s.options, function (o) {
        if (!o.value || o.dataset.busy) return;
        o.disabled = !!chosen[o.value] && s.value !== o.value;
      });
    });
  }
  selects.forEach(function (s) { s.addEventListener('change', refresh); });
  refresh();
})();
</script>
<?php workflow_layout_end(); ?>
