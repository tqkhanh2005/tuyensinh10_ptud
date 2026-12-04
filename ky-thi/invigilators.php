<?php
/**
 * FR/UC: UC04 luồng 10.1 — Thay thế cán bộ coi thi (theo phòng + môn thi).
 * Vai trò: Chủ tịch Hội đồng coi thi (invigilation.assign), chỉ trong điểm thi hội đồng phụ trách.
 * Phân công mới / bổ sung thực hiện ở organization_invigilators.php (theo môn, nhiều phòng).
 * Dữ liệu: exam_invigilator_assignments, exam_invigilator_assignment_history, notifications.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);
require_permission('invigilation.assign');
require_once __DIR__ . '/services/exam_service.php';
require_once __DIR__ . '/../includes/layout/workflow_layout.php';

$pdo = db();
$req = (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST') ? $_POST : $_GET;
$roomId = (int)($req['room_id'] ?? 0);
$subjectId = (int)($req['subject_id'] ?? 0);

$q = $pdo->prepare('SELECT r.name AS room_name,r.exam_site_id,s.name AS site_name,s.admission_period_id FROM exam_rooms r JOIN exam_sites s ON s.id=r.exam_site_id WHERE r.id=?');
$q->execute([$roomId]);
$room = $q->fetch();
$scope = auth_council_scope();
if ($scope && $room && (int)$room['exam_site_id'] !== (int)$scope['exam_site_id']) rbac_forbidden();
$periodId = $room ? (int)$room['admission_period_id'] : 0;

$subject = null;
if ($room) {
    $q = $pdo->prepare('SELECT id,name,exam_date,start_time,end_time FROM exam_subjects WHERE id=? AND admission_period_id=?');
    $q->execute([$subjectId, $periodId]);
    $subject = $q->fetch() ?: null;
}
$backUrl = url('/ky-thi/organization_invigilators.php' . ($subject ? '?subject_id=' . (int)$subject['id'] : ''));

$message = ''; $error = '';
if (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST' && $room && $subject) {
    require_csrf();
    try {
        $assignmentId = (int)($_POST['assignment_id'] ?? 0);
        $newStaff = (int)($_POST['replacement_staff_id'] ?? 0);
        if ($newStaff < 1) throw new InvalidArgumentException('Chọn cán bộ thay thế.');
        // Phân công phải thuộc đúng phòng + môn đang xem.
        $chk = $pdo->prepare('SELECT COUNT(*) FROM exam_invigilator_assignments WHERE id=? AND exam_room_id=? AND exam_subject_id=?');
        $chk->execute([$assignmentId, $roomId, (int)$subject['id']]);
        if ((int)$chk->fetchColumn() === 0) throw new InvalidArgumentException('Phân công không thuộc phòng thi và môn thi đang xem.');
        invigilator_replace($pdo, $assignmentId, $newStaff);
        $message = 'Đã thay thế cán bộ coi thi và gửi thông báo đến cán bộ thay thế.';
    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}

$staff = $room ? invigilator_candidates($pdo, $roomId) : [];
$busy = $subject ? invigilator_busy_staff($pdo, $subject) : [];
$assignments = []; $history = [];
$lock = null;
if ($room && $subject) {
    $q = $pdo->prepare('SELECT a.id,a.staff_id,a.position,s.full_name FROM exam_invigilator_assignments a JOIN staff s ON s.id=a.staff_id
                        WHERE a.exam_room_id=? AND a.exam_subject_id=? AND a.status="assigned" ORDER BY a.position');
    $q->execute([$roomId, (int)$subject['id']]);
    $assignments = $q->fetchAll();
    $q = $pdo->prepare('SELECT h.position,h.recorded_at,old.full_name AS old_name
                        FROM exam_invigilator_assignment_history h
                        JOIN staff old ON old.id=h.staff_id
                        WHERE h.exam_room_id=? AND h.exam_subject_id=? AND h.event_type="replaced" ORDER BY h.recorded_at DESC,h.id DESC');
    $q->execute([$roomId, (int)$subject['id']]);
    $history = $q->fetchAll();
    $mode = invigilator_assign_mode($pdo, $periodId, $subject);
    if ($mode['mode'] === 'blocked') $lock = $mode['reason'];
}
$fmt = static function (array $s): string {
    $d = $s['exam_date'] ? date('d/m/Y', strtotime((string)$s['exam_date'])) : '';
    $t = $s['start_time'] ? substr((string)$s['start_time'], 0, 5) . ($s['end_time'] ? '–' . substr((string)$s['end_time'], 0, 5) : '') : '';
    return trim($d . ' ' . $t);
};

workflow_layout_start('Thay thế cán bộ coi thi', 'exam');
?>
<h1 class="h3 mb-1">Thay thế cán bộ coi thi</h1>
<p class="mb-3"><a class="btn btn-sm btn-outline-secondary" href="<?= e($backUrl) ?>">← Quay lại tình trạng phân công</a></p>

<?php if (!$room || !$subject): ?>
  <div class="alert alert-warning">Phòng thi hoặc môn thi không hợp lệ. Vào trang <a href="<?= e($backUrl) ?>">Phân công cán bộ coi thi</a>, chọn môn và bấm "Thay thế" ở phòng cần đổi.</div>
<?php else: ?>
  <p class="text-muted">
    <strong><?= e((string)$room['site_name']) ?></strong> — <?= e((string)$room['room_name']) ?>
    · Môn <strong><?= e((string)$subject['name']) ?></strong> (<?= e($fmt($subject)) ?>)
  </p>

  <?php if ($message): ?><div class="alert alert-success"><?= e($message) ?> <a href="<?= e($backUrl) ?>">Quay lại tình trạng phân công</a></div><?php endif; ?>
  <?php if ($error): ?><div class="alert alert-danger"><strong>Không thay thế được:</strong> <?= e($error) ?></div><?php endif; ?>
  <?php if ($lock): ?><div class="alert alert-secondary"><?= e($lock) ?></div><?php endif; ?>

  <div class="card mb-3">
    <div class="card-header fw-semibold">Phân công hiện tại</div>
    <div class="table-responsive">
      <table class="table align-middle mb-0">
        <thead><tr><th>Vị trí</th><th>Cán bộ hiện tại</th><th style="width:45%">Cán bộ thay thế</th><th></th></tr></thead>
        <tbody>
        <?php foreach ($assignments as $a): ?>
          <tr>
            <td><?= e(invigilator_position_label((string)$a['position'])) ?></td>
            <td><?= e((string)$a['full_name']) ?></td>
            <?php if ($lock): ?>
              <td colspan="2" class="text-muted">Không thể thay thế.</td>
            <?php else: ?>
            <td colspan="2">
              <form method="post" class="d-flex gap-2" onsubmit="var s=this.replacement_staff_id;return confirm('Thay <?= e((string)$a['full_name']) ?> bằng ' + s.options[s.selectedIndex].text + ' ở vị trí <?= e(invigilator_position_label((string)$a['position'])) ?>?')">
                <?= csrf_field() ?>
                <input type="hidden" name="room_id" value="<?= $roomId ?>">
                <input type="hidden" name="subject_id" value="<?= (int)$subject['id'] ?>">
                <input type="hidden" name="assignment_id" value="<?= (int)$a['id'] ?>">
                <select class="form-select form-select-sm" name="replacement_staff_id" required>
                  <option value="">-- Chọn cán bộ thay thế --</option>
                  <?php foreach ($staff as $s): if ((int)$s['id'] === (int)$a['staff_id']) continue; $b = $busy[(int)$s['id']] ?? null; ?>
                    <option value="<?= (int)$s['id'] ?>"<?= $b ? ' disabled' : '' ?>><?= e((string)$s['full_name']) ?><?= $b ? ' — đang coi ' . e($b) : '' ?></option>
                  <?php endforeach; ?>
                </select>
                <button class="btn btn-sm btn-primary text-nowrap" type="submit">Thay thế</button>
              </form>
            </td>
            <?php endif; ?>
          </tr>
        <?php endforeach; ?>
        <?php if (!$assignments): ?>
          <tr><td colspan="4" class="text-muted">Phòng này chưa có phân công cho môn <?= e((string)$subject['name']) ?>. Phân công ở trang <a href="<?= e($backUrl) ?>">tình trạng phân công</a>.</td></tr>
        <?php endif; ?>
        </tbody>
      </table>
    </div>
    <div class="card-footer small text-muted">Chỉ chọn được cán bộ thuộc hội đồng coi thi và đang rảnh trong ca thi này. Cán bộ thay thế nhận thông báo nếu có tài khoản.</div>
  </div>

  <?php if ($history): ?>
  <div class="card">
    <div class="card-header fw-semibold">Lịch sử thay thế</div>
    <table class="table table-sm mb-0">
      <thead><tr><th>Thời gian</th><th>Vị trí</th><th>Cán bộ bị thay</th></tr></thead>
      <tbody>
      <?php foreach ($history as $h): ?>
        <tr>
          <td><?= e($h['recorded_at'] ? date('d/m/Y H:i', strtotime((string)$h['recorded_at'])) : '') ?></td>
          <td><?= e(invigilator_position_label((string)$h['position'])) ?></td>
          <td><?= e((string)$h['old_name']) ?></td>
        </tr>
      <?php endforeach; ?>
      </tbody>
    </table>
  </div>
  <?php endif; ?>
<?php endif; ?>
<?php workflow_layout_end(); ?>
