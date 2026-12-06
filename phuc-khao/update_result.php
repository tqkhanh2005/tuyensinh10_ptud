<?php
/**
 * FR/UC: UC03 — Cập nhật kết quả phúc khảo (luồng theo đặc tả ở khối UC03 bên dưới; phần cuối file phục vụ danh sách đơn).
 * Vai trò: appeal.manage hoặc giáo viên được phân công.
 * Mô tả: Phục vụ thao tác cập nhật phúc khảo.
 * Luồng: Chọn đơn -> kiểm tra hạn và phân công -> xử lý hoặc xem trạng thái.
 * Dữ liệu: appeal_requests, appeal_results, score_change_logs, appeal_grader_assignments.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/services/appeal_service.php';
require_once __DIR__ . '/../includes/core/excel_service.php';

require_once __DIR__.'/../includes/portal/portal_helper.php';
require_auth();if(!auth_has_permission('appeal.manage'))require_teacher_access();
$pdo = db();
$appealMode=$appealMode ?? 'manual';
if(in_array($appealMode,['manual','import'],true))$appealMode='manual';
$appealTitles=['manual'=>'Cập nhật kết quả phúc khảo','import'=>'Nhập kết quả phúc khảo từ tệp','assign'=>'Phân công chấm phúc khảo','list'=>'Danh sách đơn phúc khảo'];
$appealPaths=['manual'=>'/phuc-khao/update_result.php','import'=>'/phuc-khao/import.php','assign'=>'/phuc-khao/assignments.php','list'=>'/phuc-khao/requests.php'];
if($appealMode==='assign')require_permission('council.manage');
$currentUser = auth_user();
$currentUserId = (int)$currentUser['user_id'];

// ===================== UC03 — Cập nhật kết quả phúc khảo (theo đặc tả) =====================
if ($appealMode === 'manual') {
    require_once __DIR__ . '/services/appeal_result_import.php';
    require_once __DIR__ . '/../ky-thi/services/grading_filters.php';
    require_once __DIR__ . '/../ky-thi/services/xlsx_text.php';
    $req = (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST') ? $_POST : $_GET;
    $ctx = grading_filter_context($pdo, (int)($req['period_id'] ?? 0), (int)($req['subject_id'] ?? 0));
    $periodId = (int)$ctx['period'];
    $subjectIds = array_map('intval', array_column($ctx['subjects'], 'id'));
    $chosen = (int)($req['subject_id'] ?? 0);
    $open = !empty($req['chon']) || ($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST';
    $subjectId = ($open && in_array($chosen, $subjectIds, true)) ? $chosen : 0;
    $subjectRow = null;
    if ($subjectId) { $q = $pdo->prepare('SELECT id,name,subject_code,max_score FROM exam_subjects WHERE id=?'); $q->execute([$subjectId]); $subjectRow = $q->fetch() ?: null; }
    $key = 'uc03_result_preview';
    $state = $_SESSION[$key] ?? null;
    if (!is_array($state) || (int)$state['user_id'] !== $currentUserId || (int)$state['period_id'] !== $periodId || (int)$state['subject_id'] !== $subjectId) $state = null;
    $message = ''; $error = ''; $notice = ''; $manualErrors = [];

    if (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST') {
        try {
            require_csrf();
            if (!$subjectRow) throw new InvalidArgumentException('Chọn môn thi cần cập nhật.');
            $action = (string)($_POST['action'] ?? '');
            if ($action === 'template') {
                $rows = uc03_template_data($pdo, $periodId, $subjectId);
                if (!$rows) throw new RuntimeException('Môn thi không có đơn phúc khảo nào đang chờ cập nhật kết quả.');
                xlsx_text_download('mau_ket_qua_phuc_khao_' . preg_replace('/[^A-Za-z0-9_-]/', '', (string)$subjectRow['subject_code']) . '.xlsx', UC03_TEMPLATE_HEADERS, $rows);
            } elseif ($action === 'upload') {
                unset($_SESSION[$key]); $state = null;
                $f = $_FILES['result_file'] ?? null;
                if (!is_array($f) || (int)$f['error'] !== UPLOAD_ERR_OK) throw new InvalidArgumentException('Chưa chọn file hoặc không nhận được file tải lên.');
                $ext = strtolower(pathinfo((string)$f['name'], PATHINFO_EXTENSION));
                if (!in_array($ext, ['xlsx', 'xls', 'csv'], true)) throw new InvalidArgumentException('Sai định dạng file: chỉ nhận file Excel (.xlsx) theo file mẫu. Vui lòng tải lại đúng file mẫu.');
                try { $parsed = excel_parse_upload((string)$f['tmp_name'], (string)$f['name']); }
                catch (Throwable $e) { throw new InvalidArgumentException('Sai định dạng file, không đọc được nội dung. Vui lòng tải lại đúng file mẫu.'); }
                $check = uc03_check_file($pdo, $periodId, $subjectId, $parsed);
                $state = ['user_id' => $currentUserId, 'period_id' => $periodId, 'subject_id' => $subjectId, 'file' => (string)$f['name']] + $check;
                $_SESSION[$key] = $state;
            } elseif ($action === 'errors') {
                if (!$state || !$state['errors']) throw new RuntimeException('Không có dòng lỗi để tải xuống.');
                $out = [];
                foreach ($state['errors'] as $er) $out[] = array_merge([(string)$er['line']], array_map('strval', $er['cells']), [implode('; ', $er['errors'])]);
                xlsx_text_download('loi_ket_qua_phuc_khao_' . preg_replace('/[^A-Za-z0-9_-]/', '', (string)$subjectRow['subject_code']) . '.xlsx', UC03_ERROR_HEADERS, $out);
            } elseif ($action === 'save') {
                if (!$state) throw new RuntimeException('Phiên xem trước đã hết hạn. Vui lòng tải file lên lại.');
                $r = uc03_save_results($pdo, $periodId, $subjectId, $state['valid'], $currentUserId);
                unset($_SESSION[$key]); $state = null;
                $message = 'Đã lưu kết quả phúc khảo của ' . $r['saved'] . ' đơn (trạng thái "Đã hoàn tất"); ' . $r['changed'] . ' đơn có điểm thay đổi đã được cập nhật điểm chính thức và ghi log; đã gửi thông báo cho ' . $r['notified'] . ' thí sinh.';
                if ($r['notified'] < $r['saved']) $message .= ' ' . ($r['saved'] - $r['notified']) . ' thí sinh chưa có tài khoản nên không nhận được thông báo trực tuyến.';
            } elseif ($action === 'manual_save') {
                // Nhập trực tiếp: gom các dòng có nhập điểm/lý do, kiểm tra bằng đúng quy tắc của file import rồi lưu.
                $rowsIn = [['Số phách', 'Điểm mới', 'Lý do/biên bản thay đổi']];
                foreach ((array)($_POST['appeal'] ?? []) as $code => $f) {
                    if (!is_array($f)) continue;
                    $nv = trim((string)($f['new'] ?? '')); $rs = trim((string)($f['reason'] ?? ''));
                    if ($nv === '' && $rs === '') continue;
                    $rowsIn[] = [(string)$code, $nv, $rs];
                }
                if (count($rowsIn) === 1) throw new InvalidArgumentException('Chưa nhập điểm mới cho đơn nào.');
                $check = uc03_check_file($pdo, $periodId, $subjectId, $rowsIn);
                if ($check['errors']) {
                    $manualErrors = $check['errors'];
                    throw new InvalidArgumentException('Có ' . count($check['errors']) . ' dòng chưa hợp lệ. Vui lòng sửa các dòng báo lỗi rồi lưu lại (chưa có dòng nào được lưu).');
                }
                $r = uc03_save_results($pdo, $periodId, $subjectId, $check['valid'], $currentUserId);
                unset($_POST['appeal']);
                $message = 'Đã lưu kết quả phúc khảo của ' . $r['saved'] . ' đơn (trạng thái "Đã hoàn tất"); ' . $r['changed'] . ' đơn có điểm thay đổi đã được cập nhật điểm chính thức và ghi log; đã gửi thông báo cho ' . $r['notified'] . ' thí sinh.';
                if ($r['notified'] < $r['saved']) $message .= ' ' . ($r['saved'] - $r['notified']) . ' thí sinh chưa có tài khoản nên không nhận được thông báo trực tuyến.';
            } elseif ($action === 'cancel') {
                unset($_SESSION[$key]); $state = null;
                $message = 'Đã hủy thao tác. Không có kết quả nào được lưu.';
            } else {
                throw new InvalidArgumentException('Thao tác không hợp lệ.');
            }
        } catch (Throwable $e) {
            $error = $e->getMessage();
        }
    }

    $overview = uc03_subject_overview($pdo, $periodId, $ctx['subjects']);
    $appeals = $subjectRow ? uc03_subject_appeals($pdo, $periodId, $subjectId) : [];
    $ready = array_values(array_filter($appeals, static fn($a) => $a['ready']));
    $unassigned = array_values(array_filter($appeals, static fn($a) => !$a['done'] && !$a['ready']));
    $selfUrl = static fn(int $sid = 0): string => url('/phuc-khao/update_result.php?period_id=' . $periodId . ($sid ? '&subject_id=' . $sid . '&chon=1' : ''));
    $hidden = static function () use ($periodId, $subjectId): string { return csrf_field() . '<input type="hidden" name="period_id" value="' . $periodId . '"><input type="hidden" name="subject_id" value="' . $subjectId . '">'; };

    require_once __DIR__ . '/../includes/layout/workflow_layout.php';
    workflow_layout_start('Cập nhật kết quả phúc khảo', 'appeals');
    ?>
<h1 class="h3 fw-bold mb-1">Cập nhật kết quả phúc khảo</h1>
<p class="text-muted mb-3">Chọn môn thi, tải file mẫu, điền điểm phúc khảo mới và lý do/biên bản cho từng đơn rồi tải lên để kiểm tra và lưu.</p>
<?php if (count($ctx['periods']) > 1): ?>
<form method="get" class="row g-2 mb-3"><div class="col-md-6"><label class="form-label w-100">Kỳ tuyển sinh<select class="form-select" name="period_id" onchange="this.form.submit()"><?php foreach ($ctx['periods'] as $p): ?><option value="<?= (int)$p['id'] ?>" <?= (int)$p['id'] === $periodId ? 'selected' : '' ?>><?= e((string)$p['name']) ?></option><?php endforeach; ?></select></label></div></form>
<?php endif; ?>
<?php if ($message): ?><div class="alert alert-success"><?= e($message) ?></div><?php endif; ?>
<?php if ($error): ?><div class="alert alert-danger"><strong>Lỗi:</strong> <?= e($error) ?></div><?php endif; ?>
<?php if ($notice): ?><div class="alert alert-warning"><?= e($notice) ?></div><?php endif; ?>

<div class="card mb-3">
  <div class="card-header fw-semibold">Môn thi có đơn phúc khảo</div>
  <div class="table-responsive">
    <table class="table table-sm align-middle mb-0">
      <thead><tr><th>Môn thi</th><th class="text-center">Đơn chờ cập nhật kết quả</th><th class="text-center">Chưa có người chấm hợp lệ</th><th class="text-center">Đã hoàn tất</th><th></th></tr></thead>
      <tbody>
      <?php foreach ($overview as $o): ?>
        <tr class="<?= $o['id'] === $subjectId ? 'table-primary' : '' ?>">
          <td><?= e($o['name']) ?></td>
          <td class="text-center fw-semibold"><?= $o['ready'] ?></td>
          <td class="text-center"><?= $o['unassigned'] ?></td>
          <td class="text-center"><?= $o['done'] ?></td>
          <td class="text-end"><?php if ($o['ready'] > 0): ?><a class="btn btn-sm btn-outline-primary" href="<?= e($selfUrl($o['id'])) ?>">Cập nhật</a><?php else: ?><span class="text-muted small">Không có đơn chờ</span><?php endif; ?></td>
        </tr>
      <?php endforeach; ?>
      <?php if (!$overview): ?><tr><td colspan="5" class="text-muted">Không có môn thi trong phạm vi của hội đồng.</td></tr><?php endif; ?>
      </tbody>
    </table>
  </div>
</div>

<?php if ($subjectRow): ?>
<div class="card mb-3">
  <div class="card-header fw-semibold">Môn <?= e((string)$subjectRow['name']) ?> — <?= count($ready) ?> đơn chờ cập nhật kết quả</div>
  <div class="card-body">
    <?php if ($unassigned): ?><div class="alert alert-secondary py-2 small"><?= count($unassigned) ?> đơn chưa thể cập nhật bởi bạn (đã giao cho cán bộ khác, hoặc bạn là người chấm bài ban đầu) nên không có trong file mẫu.</div><?php endif; ?>
    <?php if ($ready): ?>
    <h6 class="fw-semibold">Cách 1: nhập điểm trực tiếp</h6>
    <?php if ($manualErrors): ?>
      <div class="alert alert-danger py-2 small"><ul class="mb-0 ps-3"><?php foreach ($manualErrors as $er): ?><li>Số phách <span class="font-monospace"><?= e((string)$er['cells'][0]) ?></span>: <?= e(implode(' ', $er['errors'])) ?></li><?php endforeach; ?></ul></div>
    <?php endif; ?>
    <form method="post" class="mb-4">
      <?= $hidden() ?><input type="hidden" name="action" value="manual_save">
      <div class="table-responsive mb-2" style="max-height:420px">
        <table class="table table-sm align-middle mb-0"><thead class="table-light"><tr><th>Số phách</th><th>SBD</th><th class="text-center">Điểm cũ</th><th>Người chấm phúc khảo</th><th style="width:140px">Điểm mới</th><th>Lý do/biên bản thay đổi</th></tr></thead><tbody>
        <?php foreach ($ready as $a): $c = (string)$a['anonymous_code']; ?>
          <tr><td class="font-monospace"><?= e($c) ?></td><td class="font-monospace"><?= e((string)$a['candidate_code']) ?></td><td class="text-center"><?= e(uc03_fmt_score((float)$a['original_score'])) ?></td><td><?= e((string)$a['grader_name']) ?></td>
          <td><input type="number" step="0.25" min="0" max="<?= e((string)($subjectRow['max_score'] ?? 10)) ?>" name="appeal[<?= e($c) ?>][new]" class="form-control form-control-sm" value="<?= e((string)($_POST['appeal'][$c]['new'] ?? '')) ?>"></td>
          <td><input type="text" maxlength="500" name="appeal[<?= e($c) ?>][reason]" class="form-control form-control-sm" placeholder="Lý do/biên bản" value="<?= e((string)($_POST['appeal'][$c]['reason'] ?? '')) ?>"></td></tr>
        <?php endforeach; ?>
        </tbody></table>
      </div>
      <div class="small text-muted mb-2">Chỉ những dòng có nhập điểm mới hoặc lý do mới được lưu. Mỗi dòng cần có cả điểm mới và lý do.</div>
      <div class="text-end"><button class="btn btn-primary" onclick="return confirm('Lưu kết quả phúc khảo của các đơn đã nhập? Đơn có điểm thay đổi sẽ được cập nhật điểm chính thức và thí sinh nhận thông báo.')">Lưu điểm đã nhập</button></div>
    </form>
    <h6 class="fw-semibold">Cách 2: nhập hàng loạt bằng file Excel</h6>
    <div class="row g-3">
      <div class="col-md-4">
        <div class="small text-muted mb-1">Bước 1: tải file mẫu (đã có số phách, SBD, điểm cũ, người chấm).</div>
        <form method="post"><?= $hidden() ?><input type="hidden" name="action" value="template"><button class="btn btn-outline-success w-100">Tải file mẫu</button></form>
      </div>
      <div class="col-md-8">
        <div class="small text-muted mb-1">Bước 2: điền cột "Điểm mới" và "Lý do/biên bản thay đổi", rồi tải file lên.</div>
        <form method="post" enctype="multipart/form-data" class="d-flex gap-2"><?= $hidden() ?><input type="hidden" name="action" value="upload">
          <input type="file" name="result_file" accept=".xlsx,.xls,.csv" class="form-control" required>
          <button class="btn btn-primary text-nowrap">Tải lên và kiểm tra</button>
        </form>
      </div>
    </div>
    <?php else: ?>
      <p class="text-muted mb-0">Môn thi không còn đơn nào chờ cập nhật kết quả.</p>
    <?php endif; ?>
  </div>
</div>

<?php if ($state): $nv = count($state['valid']); $ne = count($state['errors']); ?>
<div class="card mb-3 border-info">
  <div class="card-header d-flex justify-content-between align-items-center">
    <span class="fw-semibold">Kết quả kiểm tra file <?= e((string)$state['file']) ?></span>
    <span><span class="badge bg-success">Hợp lệ: <?= $nv ?></span> <span class="badge bg-danger">Lỗi: <?= $ne ?></span></span>
  </div>
  <div class="card-body">
    <?php if ($nv): ?>
      <h6 class="fw-semibold">Dòng hợp lệ (sẽ được lưu)</h6>
      <div class="table-responsive mb-3"><table class="table table-sm align-middle">
        <thead><tr><th>Dòng</th><th>Số phách</th><th>SBD</th><th class="text-center">Điểm cũ</th><th class="text-center">Điểm mới</th><th>Kết quả</th><th>Người chấm</th><th>Lý do/biên bản</th></tr></thead><tbody>
        <?php foreach ($state['valid'] as $v): $chg = abs($v['new_score'] - $v['old_score']) > 0.00001; ?>
          <tr><td><?= (int)$v['line'] ?></td><td class="font-monospace"><?= e($v['code']) ?></td><td class="font-monospace"><?= e((string)$v['sbd']) ?></td><td class="text-center"><?= e(uc03_fmt_score($v['old_score'])) ?></td><td class="text-center fw-semibold"><?= e(uc03_fmt_score($v['new_score'])) ?></td>
          <td><?= $chg ? '<span class="badge bg-warning text-dark">Thay đổi điểm</span>' : '<span class="badge bg-light text-dark">Giữ nguyên</span>' ?></td><td><?= e($v['grader_name']) ?></td><td><?= e($v['reason']) ?></td></tr>
        <?php endforeach; ?>
      </tbody></table></div>
    <?php endif; ?>
    <?php if ($ne): ?>
      <h6 class="fw-semibold text-danger">Dòng lỗi (không được lưu)</h6>
      <div class="table-responsive mb-3"><table class="table table-sm align-middle">
        <thead><tr><th>Dòng</th><th>Số phách</th><th>Điểm mới</th><th>Lỗi</th></tr></thead><tbody>
        <?php foreach ($state['errors'] as $er): ?>
          <tr><td><?= (int)$er['line'] ?></td><td class="font-monospace"><?= e((string)$er['cells'][0]) ?></td><td><?= e((string)$er['cells'][4]) ?></td><td><ul class="mb-0 ps-3"><?php foreach ($er['errors'] as $m): ?><li><?= e($m) ?></li><?php endforeach; ?></ul></td></tr>
        <?php endforeach; ?>
      </tbody></table></div>
    <?php endif; ?>
    <?php if (!$nv): ?><div class="alert alert-warning">Toàn bộ <?= $ne ?> dòng trong file đều bị lỗi — không có dữ liệu hợp lệ để lưu. Tải file các dòng lỗi, sửa rồi tải lên lại.</div><?php endif; ?>
    <div class="d-flex flex-wrap gap-2 justify-content-end">
      <?php if ($ne): ?><form method="post"><?= $hidden() ?><input type="hidden" name="action" value="errors"><button class="btn btn-outline-danger">Tải file các dòng lỗi</button></form><?php endif; ?>
      <form method="post" onsubmit="return confirm('Hủy thao tác cập nhật kết quả phúc khảo? Không có kết quả nào được lưu.')"><?= $hidden() ?><input type="hidden" name="action" value="cancel"><button class="btn btn-outline-secondary">Hủy</button></form>
      <?php if ($nv): ?><form method="post" onsubmit="return confirm('Lưu kết quả phúc khảo của <?= $nv ?> đơn hợp lệ? Đơn có điểm thay đổi sẽ được cập nhật điểm chính thức và thí sinh nhận thông báo.')"><?= $hidden() ?><input type="hidden" name="action" value="save"><button class="btn btn-primary">Xác nhận lưu <?= $nv ?> dòng hợp lệ</button></form><?php endif; ?>
    </div>
  </div>
</div>
<?php endif; ?>
<?php endif; ?>
<?php
    workflow_layout_end();
    return;
}
// ===================== Hết UC03; phần dưới phục vụ danh sách/phân công đơn =====================
$periodId = (int)($_GET['period_id'] ?? $_POST['period_id'] ?? 0);
$subjectId = (int)($_GET['subject_id'] ?? $_POST['subject_id'] ?? 0);
require_once __DIR__.'/../ky-thi/services/grading_filters.php';
$context=grading_filter_context($pdo,$periodId,$subjectId);$periodId=$context['period'];$subjectId=$context['subject'];
$error = '';
$message = '';
$preview = null;

$visibleAppeals=static function(int $period,?int $subject=null)use($pdo,$currentUserId):array{
    $rows=admin_appeals($pdo,$period,$subject);
    if(!auth_has_permission('council.manage'))$rows=array_values(array_filter($rows,static fn($r)=>empty($r['assigned_grader_user_id']) || (int)$r['assigned_grader_user_id']===$currentUserId));
    return $rows;
};


function uc03_template_rows(array $rows): array
{
    $out = [];
    foreach ($rows as $r) {
        if (($r['status'] ?? '') !== 'grading') continue;
        if (empty($r['assigned_grader_user_id'])) continue;
        $out[] = [
            (int)$r['id'],
            (string)$r['anonymous_code'],
            (string)$r['candidate_code'],
            (float)$r['original_score'],
            (string)($r['assigned_grader_username'] ?? $r['assigned_grader_name'] ?? ''),
            '',
            '',
        ];
    }
    return $out;
}

function uc03_download_error_file(string $format, array $rows): void
{
    $headers = array_merge(UC03_HEADERS, ['Lỗi']);
    $data = [];
    foreach ($rows as $r) $data[] = array_merge($r['row'], [$r['error']]);
    if ($format === 'csv') excel_csv_download('uc03_loi_phuc_khao.csv', $headers, $data);
    excel_xlsx_download('uc03_loi_phuc_khao.xlsx', $headers, $data);
}


if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        require_csrf();
        $action = (string)($_POST['action'] ?? '');
        $allowed=['manual'=>['start_grading','complete','download_template','download_template_csv','upload_preview','download_errors','confirm_import'],'import'=>['download_template','download_template_csv','upload_preview','download_errors','confirm_import'],'assign'=>['assign'],'list'=>[]];
        if(!in_array($action,$allowed[$appealMode],true))throw new InvalidArgumentException('Thao tác không thuộc chức năng đang mở.');
        $appealId = (int)($_POST['appeal_id'] ?? 0);

        if ($action === 'assign') {
            if (!auth_has_permission('council.manage')) throw new RuntimeException('403 Forbidden');
            assign_appeal_grader($pdo, $appealId, (int)($_POST['council_member_id'] ?? 0), $currentUserId);
            $message = 'Đã phân công cán bộ chấm phúc khảo.';
        } elseif ($action === 'start_grading') {
            set_appeal_grading($pdo, $appealId, $currentUserId);
            $message = 'Đã chuyển đơn sang trạng thái Đang chấm.';
        } elseif ($action === 'complete') {
            $check = validate_appeal_result($pdo, $appealId, $_POST['new_score'] ?? null, (string)($_POST['reason'] ?? ''), $currentUserId);
            if (!$check['ok']) throw new RuntimeException($check['error']);
            complete_appeal($pdo, $appealId, (float)$check['new_score'], $check['reason'], $currentUserId);
            $message = 'Đã cập nhật kết quả phúc khảo.';
        } elseif ($action === 'download_template') {
            $rows = $visibleAppeals($periodId, $subjectId > 0 ? $subjectId : null);
            excel_xlsx_download('uc03_mau_ket_qua_phuc_khao.xlsx', UC03_HEADERS, uc03_template_rows($rows));
        } elseif ($action === 'download_template_csv') {
            $rows = $visibleAppeals($periodId, $subjectId > 0 ? $subjectId : null);
            excel_csv_download('uc03_mau_ket_qua_phuc_khao.csv', UC03_HEADERS, uc03_template_rows($rows));
        } elseif ($action === 'upload_preview') {
            if ($periodId <= 0 || $subjectId <= 0) throw new InvalidArgumentException('Phải chọn kỳ tuyển sinh và môn thi trước khi upload.');
            if (!isset($_FILES['result_file']) || !is_array($_FILES['result_file']) || (int)$_FILES['result_file']['error'] !== UPLOAD_ERR_OK) throw new InvalidArgumentException('Không thể nhận file tải lên.');
            $tmp = (string)$_FILES['result_file']['tmp_name'];
            $name = (string)$_FILES['result_file']['name'];
            $parsed = excel_parse_upload($tmp, $name);
            $preview = uc03_validate_import($pdo, $periodId, $subjectId, $parsed, $currentUserId);
            $_SESSION['uc03_preview'] = ['period_id' => $periodId, 'subject_id' => $subjectId, 'user_id' => $currentUserId, 'valid' => $preview['valid'], 'errors' => $preview['errors'], 'created_at' => time()];
            $message = 'Đã kiểm tra file. Hãy xem trước và xác nhận lưu các dòng hợp lệ.';
        } elseif ($action === 'download_errors') {
            $state = $_SESSION['uc03_preview'] ?? null;
            if (!is_array($state) || (int)$state['user_id'] !== $currentUserId) throw new RuntimeException('Không có dữ liệu preview hợp lệ để xuất lỗi.');
            uc03_download_error_file((string)($_POST['format'] ?? 'xlsx'), $state['errors'] ?? []);
        } elseif ($action === 'confirm_import') {
            $state = $_SESSION['uc03_preview'] ?? null;
            if (!is_array($state) || (int)$state['user_id'] !== $currentUserId || (int)$state['period_id'] !== $periodId || (int)$state['subject_id'] !== $subjectId) throw new RuntimeException('Preview không hợp lệ hoặc đã hết phiên.');
            complete_appeal_batch($pdo, $state['valid'] ?? [], $currentUserId);
            unset($_SESSION['uc03_preview']);
            $message = 'Đã lưu các dòng hợp lệ theo transaction và gửi thông báo kết quả.';
        } else {
            throw new InvalidArgumentException('Thao tác không hợp lệ.');
        }
    } catch (Throwable $e) {
        $error = $e->getMessage();
    }
}

$subjects = [];
if ($periodId > 0) {
    $q = $pdo->prepare(
        'SELECT s.id, s.subject_code, s.name,
                SUM(CASE WHEN ar.status IN ("pending","grading") THEN 1 ELSE 0 END) AS pending_count
         FROM exam_subjects s
         LEFT JOIN appeal_requests ar ON ar.exam_subject_id = s.id AND ar.admission_period_id = :p
         WHERE s.admission_period_id = :p2
         GROUP BY s.id, s.subject_code, s.name
         ORDER BY s.name'
    );
    $q->execute(['p' => $periodId, 'p2' => $periodId]);
    $subjects = $q->fetchAll();
}
$rows = $periodId > 0 ? $visibleAppeals($periodId, $subjectId > 0 ? $subjectId : null) : [];
$totalRows=count($rows);$pageCount=max(1,(int)ceil($totalRows/50));$page=min($pageCount,max(1,(int)($_GET['page'] ?? 1)));$rows=array_slice($rows,($page-1)*50,50);
$previewState = $_SESSION['uc03_preview'] ?? null;

require_once __DIR__ . '/../includes/layout/workflow_layout.php';

$pageTitle = 'Quản lý phúc khảo';
$activePage = 'appeals';

workflow_layout_start($appealTitles[$appealMode],'appeals');
grading_filters($context);
if(($cfg=period_configuration($pdo,$periodId)) && $cfg['settings']['mode']==='simulation')echo '<div class="alert alert-warning">MÔ PHỎNG — Kết quả phúc khảo phục vụ dự án.</div>';
?>
<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
  <div>
    <h1 class="h3 fw-bold mb-1"><?=e($appealTitles[$appealMode])?></h1>
    <p class="text-muted mb-0">Theo dõi, phân công cán bộ và cập nhật điểm phúc khảo theo quy trình kiểm tra số phách.</p>
  </div>
</div>

<?php if ($message): ?>
  <div class="alert alert-success alert-dismissible fade show mb-4" role="alert">
    <?= e($message) ?>
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
  </div>
<?php endif; ?>

<?php if ($error): ?>
  <div class="alert alert-danger alert-dismissible fade show mb-4" role="alert">
    <?= e($error) ?>
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Đóng"></button>
  </div>
<?php endif; ?>

<?php if (in_array($appealMode,['manual','import'],true) && $periodId > 0 && $subjectId > 0): ?>
  <!-- Thao tác Import / Tải file mẫu -->
  <div class="card border-0 shadow-sm rounded-4 mb-4 bg-white">
    <div class="card-header bg-white border-bottom py-3 px-4">
      <h6 class="mb-0 fw-bold text-dark">Tải file mẫu & Nhập hàng loạt</h6>
    </div>
    <div class="card-body p-4">
      <div class="d-flex flex-wrap gap-2 mb-3">
        <form method="post" class="d-inline">
          <?= csrf_field() ?>
          <input type="hidden" name="period_id" value="<?= $periodId ?>">
          <input type="hidden" name="subject_id" value="<?= $subjectId ?>">
          <input type="hidden" name="action" value="download_template">
          <button class="btn btn-outline-success btn-sm">Tải mẫu XLSX</button>
        </form>
        <form method="post" class="d-inline">
          <?= csrf_field() ?>
          <input type="hidden" name="period_id" value="<?= $periodId ?>">
          <input type="hidden" name="subject_id" value="<?= $subjectId ?>">
          <input type="hidden" name="action" value="download_template_csv">
          <button class="btn btn-outline-secondary btn-sm">Tải mẫu CSV</button>
        </form>
      </div>
      <form method="post" enctype="multipart/form-data" class="row g-2 align-items-end">
        <?= csrf_field() ?>
        <input type="hidden" name="period_id" value="<?= $periodId ?>">
        <input type="hidden" name="subject_id" value="<?= $subjectId ?>">
        <input type="hidden" name="action" value="upload_preview">
        <div class="col-md-8">
          <label class="form-label small fw-semibold text-secondary">Chọn file kết quả phúc khảo</label>
          <input type="file" name="result_file" accept=".xlsx,.csv,.xls" class="form-control" required>
        </div>
        <div class="col-md-4">
          <button class="btn btn-primary w-100">Tải lên & Xem trước</button>
        </div>
      </form>
    </div>
  </div>
<?php endif; ?>

<?php if (in_array($appealMode,['manual','import'],true) && is_array($previewState) && (int)($previewState['period_id'] ?? 0) === $periodId && (int)($previewState['subject_id'] ?? 0) === $subjectId && (int)($previewState['user_id'] ?? 0) === $currentUserId): ?>
  <!-- Card Preview -->
  <div class="card border-0 shadow-sm rounded-4 mb-4 bg-white border-start border-4 border-info">
    <div class="card-header bg-white border-bottom py-3 px-4 d-flex justify-content-between align-items-center">
      <h6 class="mb-0 fw-bold text-dark">Kết quả kiểm tra tệp phúc khảo</h6>
      <div class="d-flex gap-2">
        <span class="badge bg-success bg-opacity-10 text-success rounded-pill px-3 py-1.5 fw-semibold">Hợp lệ: <?= count($previewState['valid'] ?? []) ?></span>
        <span class="badge bg-danger bg-opacity-10 text-danger rounded-pill px-3 py-1.5 fw-semibold">Lỗi: <?= count($previewState['errors'] ?? []) ?></span>
      </div>
    </div>
    <div class="card-body p-4">
      <?php if (!empty($previewState['errors'])): ?>
        <div class="d-flex gap-2 mb-3">
          <form method="post" class="d-inline">
            <?= csrf_field() ?>
            <input type="hidden" name="period_id" value="<?= $periodId ?>">
            <input type="hidden" name="subject_id" value="<?= $subjectId ?>">
            <input type="hidden" name="action" value="download_errors">
            <input type="hidden" name="format" value="xlsx">
            <button class="btn btn-sm btn-outline-danger">Xuất lỗi XLSX</button>
          </form>
          <form method="post" class="d-inline">
            <?= csrf_field() ?>
            <input type="hidden" name="period_id" value="<?= $periodId ?>">
            <input type="hidden" name="subject_id" value="<?= $subjectId ?>">
            <input type="hidden" name="action" value="download_errors">
            <input type="hidden" name="format" value="csv">
            <button class="btn btn-sm btn-outline-danger">Xuất lỗi CSV</button>
          </form>
        </div>
      <?php endif; ?>
      <?php if (!empty($previewState['valid'])): ?>
        <form method="post">
          <?= csrf_field() ?>
          <input type="hidden" name="period_id" value="<?= $periodId ?>">
          <input type="hidden" name="subject_id" value="<?= $subjectId ?>">
          <input type="hidden" name="action" value="confirm_import">
          <button class="btn btn-primary fw-semibold">Xác nhận lưu các dòng hợp lệ</button>
        </form>
      <?php endif; ?>
    </div>
  </div>
<?php endif; ?>

<!-- Bảng danh sách đơn phúc khảo -->
<div class="card border-0 shadow-sm rounded-4 overflow-hidden bg-white mb-4">
  <div class="card-header bg-white border-bottom py-3 px-4 d-flex justify-content-between align-items-center">
    <h6 class="mb-0 fw-bold text-dark">Danh sách đơn phúc khảo</h6>
    <span class="badge bg-primary bg-opacity-10 text-primary rounded-pill px-3 py-1.5 fw-semibold"><?= count($rows) ?> đơn</span>
  </div>
  <div class="table-responsive">
    <table class="table table-hover align-middle mb-0">
      <thead class="table-light">
        <tr>
          <th>Mã đơn</th>
          <th>Thí sinh</th>
          <th>Môn thi</th>
          <th>Số phách</th>
          <th>Điểm cũ</th>
          <th>Phân công cán bộ</th>
          <th>Trạng thái</th>
          <th>Thao tác</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($rows as $r): ?>
          <tr>
            <td class="font-monospace fw-bold text-dark">#<?= e((string)$r['id']) ?></td>
            <td>
              <div class="fw-semibold text-dark"><?= e($r['full_name']) ?></div>
              <div class="text-muted small font-monospace"><?= e($r['candidate_code']) ?></div>
            </td>
            <td><?= e($r['subject_code'] . ' - ' . $r['subject_name']) ?></td>
            <td class="font-monospace"><?= e((string)$r['anonymous_code']) ?></td>
            <td class="fw-bold text-danger"><?= e((string)$r['original_score']) ?></td>
            <td>
              <?php if ($r['assigned_grader_name']): ?>
                <span class="text-dark fw-semibold"><?= e($r['assigned_grader_name'] . ' (' . ($r['assigned_grader_username'] ?? '') . ')') ?></span>
              <?php elseif($appealMode==='assign' && auth_has_permission('council.manage')): ?>
                <form method="post" class="d-flex flex-wrap gap-2">
                  <?= csrf_field() ?>
                  <input type="hidden" name="period_id" value="<?= $periodId ?>">
                  <input type="hidden" name="subject_id" value="<?= $subjectId ?>">
                  <input type="hidden" name="appeal_id" value="<?= $r['id'] ?>">
                  <input type="hidden" name="action" value="assign">
                  <select name="council_member_id" class="form-select form-select-sm" required style="min-width: 140px;">
                    <option value="">Chọn cán bộ</option>
                    <?php foreach (appeal_grader_candidates($pdo, (int)$r['id']) as $m): ?>
                      <option value="<?= $m['council_member_id'] ?>"><?= e($m['full_name'] . ' (' . $m['username'] . ')') ?></option>
                    <?php endforeach; ?>
                  </select>
                  <button class="btn btn-sm btn-primary py-0 px-2">Gán</button>
                </form>
              <?php endif; ?>
            </td>
            <td><span class="badge bg-light text-secondary border rounded-pill"><?= e($r['status']==='pending' && !empty($r['assigned_grader_user_id'])?'Đã phân công · Chờ kết quả':appeal_status_label($r['status'])) ?></span></td>
            <td>
              <?php if ($appealMode==='manual' && in_array($r['status'],['pending','grading'],true) && (int)$r['assigned_grader_user_id'] === $currentUserId): ?>
                <form method="post" class="d-flex flex-wrap gap-2">
                  <?= csrf_field() ?>
                  <input type="hidden" name="period_id" value="<?= $periodId ?>">
                  <input type="hidden" name="subject_id" value="<?= $subjectId ?>">
                  <input type="hidden" name="appeal_id" value="<?= $r['id'] ?>">
                  <input type="hidden" name="action" value="complete">
                  <?php $retry=$error!=='' && (int)($_POST['appeal_id'] ?? 0)===(int)$r['id']; ?>
                  <label class="form-label">Điểm phúc khảo<input name="new_score" type="number" min="0" max="<?=e((string)$r['max_score'])?>" step="<?=period_configuration($pdo,$periodId)?'0.25':'0.01'?>" value="<?=e((string)($retry?($_POST['new_score'] ?? ''):''))?>" class="form-control form-control-sm" required></label>
                  <label class="form-label w-100">Lý do / biên bản thay đổi<textarea name="reason" class="form-control form-control-sm" rows="2" required><?=e($retry?(string)($_POST['reason'] ?? ''):'')?></textarea></label>
                  <button class="btn btn-sm btn-success" type="submit">Lưu điểm và lý do</button>
                </form>
              <?php elseif($appealMode==='manual' && $r['status']==='pending' && empty($r['assigned_grader_user_id'])): ?>
<form method="post"><?=csrf_field()?><input type="hidden" name="period_id" value="<?=$periodId?>"><input type="hidden" name="subject_id" value="<?=$subjectId?>"><input type="hidden" name="appeal_id" value="<?=(int)$r['id']?>"><button class="btn btn-primary btn-sm" name="action" value="start_grading">Nhận xử lý kết quả</button></form>
<?php elseif ($r['status'] === 'completed'): ?>
                <span class="badge bg-success bg-opacity-10 text-success rounded-pill">Điểm mới: <?= e((string)$r['new_score']) ?></span>
              <?php elseif ($r['status'] === 'cancelled'): ?>
                <span class="text-muted small">Đơn đã hủy</span>
              <?php elseif (!empty($r['assigned_grader_user_id'])): ?>
                <?php if((int)$r['assigned_grader_user_id']===$currentUserId):?>
                  <a class="btn btn-sm btn-primary" href="<?=e(url('/phuc-khao/update_result.php?period_id='.$periodId.'&subject_id='.$subjectId))?>">Nhập điểm và lý do</a>
                <?php else:?>
                  <span class="text-muted small">Chờ <?=e($r['assigned_grader_name'])?> nhập điểm và lý do bằng tài khoản <?=e($r['assigned_grader_username'] ?? '')?>.</span>
                <?php endif;?>
              <?php else: ?>
                <span class="text-muted small">Chờ phân công</span>
              <?php endif; ?>
            </td>
          </tr>
        <?php endforeach; ?>
        <?php if (!$rows): ?>
          <tr>
            <td colspan="8" class="text-center py-5 text-muted"><?= $periodId > 0 ? 'Không có đơn phúc khảo nào trong kỳ này.' : 'Vui lòng chọn kỳ tuyển sinh để xem danh sách.' ?></td>
          </tr>
        <?php endif; ?>
      </tbody>
    </table>
  </div>
</div>
<?php
$pagePath=$appealPaths[$appealMode];require __DIR__.'/../includes/core/list_pagination.php';workflow_layout_end();