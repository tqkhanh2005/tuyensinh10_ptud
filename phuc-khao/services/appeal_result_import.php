<?php
/**
 * FR/UC: UC03 — Cập nhật kết quả phúc khảo (theo đặc tả, nhập theo môn thi bằng file Excel).
 * Vai trò: Hội đồng chấm thi phúc khảo (appeal.manage), trong phạm vi môn của hội đồng.
 * Luồng: (2) môn có đơn chờ -> (4) tải mẫu: số phách, SBD, điểm cũ, người chấm theo phân công
 *        -> (6–9) tải lên, kiểm tra cấu trúc + từng dòng, xem trước -> (10–13) lưu dòng hợp lệ,
 *        hoàn tất đơn, cập nhật điểm chính thức + log nếu điểm đổi, gửi thông báo.
 * Dữ liệu: appeal_requests, appeal_results, appeal_grader_assignments, scores, score_change_logs, notifications.
 */
declare(strict_types=1);
require_once __DIR__ . '/appeal_service.php';

const UC03_TEMPLATE_HEADERS = ['Số phách', 'SBD', 'Điểm cũ', 'Người chấm phúc khảo', 'Điểm mới', 'Lý do/biên bản thay đổi'];
const UC03_ERROR_HEADERS = ['Dòng', 'Số phách', 'SBD', 'Điểm cũ', 'Người chấm phúc khảo', 'Điểm mới', 'Lý do/biên bản thay đổi', 'Lỗi'];

/** Cán bộ Hội đồng phúc khảo đang đăng nhập (null nếu không phải appeal_officer). */
function uc03_officer_context(): ?array
{
    if (auth_actor() !== 'appeal_officer') return null;
    $scope = auth_council_scope();
    if (!$scope) return null;
    $user = auth_user();
    $q = db()->prepare('SELECT full_name FROM staff WHERE id=?');
    $q->execute([(int)$scope['staff_id']]);
    return [
        'member_id' => (int)$scope['member_id'],
        'staff_id'  => (int)$scope['staff_id'],
        'user_id'   => (int)($user['user_id'] ?? $user['id'] ?? 0),
        'name'      => (string)($q->fetchColumn() ?: ''),
    ];
}

/** Đơn phúc khảo của một môn kèm người chấm theo phân công và người chấm ban đầu. */
function uc03_subject_appeals(PDO $pdo, int $periodId, int $subjectId): array
{
    $q = $pdo->prepare(
        'SELECT ar.id, ar.status, ar.original_score, ar.exam_paper_id, ar.candidate_id,
                p.anonymous_code, c.candidate_code, c.user_id AS candidate_user_id,
                r.id AS result_id,
                aga.council_member_id AS grader_member_id, gst.id AS grader_staff_id, gst.full_name AS grader_name,
                COALESCE((SELECT ca.user_id FROM council_member_accounts ca WHERE ca.council_member_id=gcm.id), gst.user_id) AS grader_user_id,
                ist.id AS initial_staff_id
         FROM appeal_requests ar
         JOIN exam_papers p ON p.id = ar.exam_paper_id
         JOIN candidates c ON c.id = ar.candidate_id
         LEFT JOIN appeal_results r ON r.appeal_request_id = ar.id
         LEFT JOIN appeal_grader_assignments aga ON aga.appeal_request_id = ar.id
         LEFT JOIN council_members gcm ON gcm.id = aga.council_member_id
         LEFT JOIN staff gst ON gst.id = gcm.staff_id
         LEFT JOIN exam_paper_grader_assignments ig ON ig.exam_paper_id = ar.exam_paper_id
         LEFT JOIN council_members icm ON icm.id = ig.council_member_id
         LEFT JOIN staff ist ON ist.id = icm.staff_id
         WHERE ar.admission_period_id = :p AND ar.exam_subject_id = :s AND ar.status <> "cancelled"
         ORDER BY p.anonymous_code, ar.id'
    );
    $q->execute(['p' => $periodId, 's' => $subjectId]);
    $rows = $q->fetchAll();
    $n = $pdo->prepare('SELECT exam_number FROM exam_candidate_numbers WHERE admission_period_id=? AND candidate_id=?');
    $me = uc03_officer_context();
    foreach ($rows as &$r) {
        try { $n->execute([$periodId, $r['candidate_id']]); $num = $n->fetchColumn(); if ($num !== false && $num !== null) $r['candidate_code'] = $num; } catch (Throwable $e) {}
        $r['done'] = $r['status'] === 'completed' || !empty($r['result_id']);
        // Thành viên Hội đồng phúc khảo: đơn chưa phân công thì tự nhận (lưu phân công khi bấm Lưu);
        // đơn đã giao cho cán bộ khác thì không được cập nhật.
        $r['other'] = false; $r['claim'] = false;
        if ($me) {
            if (empty($r['grader_member_id'])) {
                $r['grader_member_id'] = $me['member_id']; $r['grader_staff_id'] = $me['staff_id'];
                $r['grader_name'] = $me['name']; $r['grader_user_id'] = $me['user_id']; $r['claim'] = true;
            } elseif ((int)$r['grader_member_id'] !== $me['member_id']) {
                $r['other'] = true;
            }
        }
        // Đơn sẵn sàng: chưa có kết quả, đã có người chấm theo phân công và người đó không phải người chấm bài ban đầu.
        $r['conflict'] = !empty($r['grader_member_id']) && !empty($r['initial_staff_id']) && (int)$r['initial_staff_id'] === (int)$r['grader_staff_id'];
        $r['ready'] = !$r['done'] && !empty($r['grader_member_id']) && !$r['conflict'] && !$r['other'];
    }
    unset($r);
    return $rows;
}

/** Bước 2: các môn trong phạm vi kèm số đơn chờ cập nhật kết quả. */
function uc03_subject_overview(PDO $pdo, int $periodId, array $subjects): array
{
    $out = [];
    foreach ($subjects as $s) {
        $rows = uc03_subject_appeals($pdo, $periodId, (int)$s['id']);
        $ready = count(array_filter($rows, static fn($r) => $r['ready']));
        $unassigned = count(array_filter($rows, static fn($r) => !$r['done'] && !$r['ready']));
        $done = count(array_filter($rows, static fn($r) => $r['done']));
        $out[] = ['id' => (int)$s['id'], 'name' => (string)$s['name'], 'ready' => $ready, 'unassigned' => $unassigned, 'done' => $done, 'total' => count($rows)];
    }
    return $out;
}

/** Bước 4: dữ liệu file mẫu (chỉ các đơn đang chờ kết quả và đã có người chấm theo phân công). */
function uc03_template_data(PDO $pdo, int $periodId, int $subjectId): array
{
    $out = [];
    foreach (uc03_subject_appeals($pdo, $periodId, $subjectId) as $r) {
        if (!$r['ready']) continue;
        $out[] = [(string)$r['anonymous_code'], (string)$r['candidate_code'], uc03_fmt_score((float)$r['original_score']), (string)$r['grader_name'], '', ''];
    }
    return $out;
}

function uc03_fmt_score(float $v): string
{
    return rtrim(rtrim(number_format($v, 2, ',', ''), '0'), ',');
}

function uc03_norm_header(string $v): string
{
    $v = preg_replace('/\xEF\xBB\xBF/', '', $v) ?? $v;
    $v = preg_replace('/\s+/u', ' ', trim($v)) ?? $v;
    return mb_strtolower($v, 'UTF-8');
}

/**
 * Bước 7–9: kiểm tra cấu trúc cột và từng dòng; ghi nhận đầy đủ mọi lỗi của mỗi dòng.
 * Chấp nhận cả file lỗi tải về (có thêm cột "Dòng" và "Lỗi") để sửa rồi tải lại (9.1).
 * @return array{valid:array,errors:array,total:int}
 */
function uc03_check_file(PDO $pdo, int $periodId, int $subjectId, array $parsed): array
{
    // Bỏ dòng trống đầu file.
    while ($parsed && implode('', array_map(static fn($c) => trim((string)$c), $parsed[0])) === '') array_shift($parsed);
    if (!$parsed) throw new InvalidArgumentException('File không có dữ liệu. Vui lòng tải đúng file mẫu.');

    $map = [
        'số phách' => 'code', 'sbd' => 'sbd', 'số báo danh' => 'sbd', 'điểm cũ' => 'old', 'người chấm phúc khảo' => 'grader',
        'điểm mới' => 'new', 'lý do/biên bản thay đổi' => 'reason', 'lý do' => 'reason', 'dòng' => '_row', 'lỗi' => '_error',
    ];
    $cols = [];
    foreach ($parsed[0] as $i => $h) {
        $key = uc03_norm_header((string)$h);
        if ($key === '') continue;
        if (!isset($map[$key])) throw new InvalidArgumentException('Sai cấu trúc cột: cột "' . trim((string)$h) . '" không có trong file mẫu. Vui lòng tải lại đúng file mẫu.');
        $cols[$map[$key]] = $i;
    }
    $missing = [];
    foreach (['code' => 'Số phách', 'new' => 'Điểm mới', 'reason' => 'Lý do/biên bản thay đổi'] as $k => $label) if (!isset($cols[$k])) $missing[] = $label;
    if ($missing) throw new InvalidArgumentException('Sai cấu trúc cột: thiếu cột ' . implode(', ', $missing) . '. Vui lòng tải lại đúng file mẫu.');

    $appeals = [];
    $byDigits = [];
    foreach (uc03_subject_appeals($pdo, $periodId, $subjectId) as $a) {
        $code = (string)$a['anonymous_code'];
        $appeals[$code] = $a;
        $byDigits[ltrim($code, '0')][] = $code;
    }
    $max = 10.0;
    $q = $pdo->prepare('SELECT max_score FROM exam_subjects WHERE id=?');
    $q->execute([$subjectId]);
    if (($m = $q->fetchColumn()) !== false && $m !== null) $max = (float)$m;

    $valid = []; $errors = []; $seen = []; $total = 0;
    foreach (array_slice($parsed, 1) as $i => $row) {
        $get = static fn(string $k): string => isset($cols[$k]) ? trim((string)($row[$cols[$k]] ?? '')) : '';
        if (implode('', array_map(static fn($k) => $get($k), ['code', 'sbd', 'old', 'grader', 'new', 'reason'])) === '') continue;
        $total++;
        $fileRow = $i + 2;
        $code = $get('code');
        $newRaw = str_replace(',', '.', $get('new'));
        $reason = $get('reason');
        $errs = [];

        // Khôi phục số 0 đầu nếu Excel đã đổi số phách thành số (077804 -> 77804).
        if ($code !== '' && !isset($appeals[$code]) && ctype_digit($code) && count($byDigits[ltrim($code, '0')] ?? []) === 1) $code = $byDigits[ltrim($code, '0')][0];
        $a = $appeals[$code] ?? null;
        if ($code === '') $errs[] = 'Thiếu số phách.';
        elseif (!$a) $errs[] = 'Không tìm thấy đơn phúc khảo của môn thi có số phách này.';
        elseif (isset($seen[$code])) $errs[] = 'Số phách bị lặp trong file (đã có ở dòng ' . $seen[$code] . ').';
        if ($a) {
            if ($a['done']) $errs[] = 'Đơn đã có kết quả, không thể cập nhật lại.';
            elseif (!empty($a['other'])) $errs[] = 'Đơn do cán bộ phúc khảo khác phụ trách, bạn không thể cập nhật.';
            elseif (empty($a['grader_member_id'])) $errs[] = 'Đơn chưa có người chấm phúc khảo theo phân công.';
            elseif (!empty($a['initial_staff_id']) && (int)$a['initial_staff_id'] === (int)$a['grader_staff_id']) $errs[] = 'Người chấm phúc khảo trùng người chấm bài ban đầu.';
        }
        if ($reason === '') $errs[] = 'Thiếu lý do/biên bản thay đổi.';
        $score = null;
        if ($newRaw === '') $errs[] = 'Chưa nhập điểm mới.';
        elseif (!is_numeric($newRaw)) $errs[] = 'Điểm mới không phải là số.';
        else {
            $score = (float)$newRaw;
            if ($score < 0 || $score > $max) $errs[] = 'Điểm mới nằm ngoài thang điểm cho phép (0 - ' . uc03_fmt_score($max) . ').';
            elseif (!grading_score_valid($pdo, $periodId, $score)) $errs[] = 'Điểm mới phải theo bước 0,25 (ví dụ 7; 7,25; 7,5; 7,75).';
        }
        if ($code !== '' && $a && !isset($seen[$code])) $seen[$code] = $fileRow;

        $display = [$code !== '' ? $code : $get('code'), $get('sbd') !== '' ? $get('sbd') : (string)($a['candidate_code'] ?? ''), $get('old') !== '' ? $get('old') : ($a ? uc03_fmt_score((float)$a['original_score']) : ''), $get('grader') !== '' ? $get('grader') : (string)($a['grader_name'] ?? ''), $get('new'), $reason];
        if ($errs) {
            $errors[] = ['line' => $fileRow, 'cells' => $display, 'errors' => $errs];
        } else {
            $valid[] = ['line' => $fileRow, 'appeal_id' => (int)$a['id'], 'code' => $code, 'sbd' => $display[1], 'old_score' => (float)$a['original_score'], 'new_score' => $score, 'grader_name' => (string)$a['grader_name'], 'reason' => $reason];
        }
    }
    if ($total === 0) throw new InvalidArgumentException('File không có dòng dữ liệu nào. Vui lòng điền điểm mới và lý do vào file mẫu.');
    return ['valid' => $valid, 'errors' => $errors, 'total' => $total];
}

/**
 * Bước 11–13: lưu các dòng hợp lệ trong một transaction (kiểm tra lại từng đơn với khóa dòng).
 * Kết quả ghi theo NGƯỜI CHẤM THEO PHÂN CÔNG; người tải file được ghi trong log sửa điểm.
 * Thông báo gửi sau khi đã cập nhật xong điểm chính thức của mọi đơn.
 * @return array{saved:int,changed:int,notified:int}
 */
function uc03_save_results(PDO $pdo, int $periodId, int $subjectId, array $items, int $uploaderUserId): array
{
    if (!$items) throw new InvalidArgumentException('Không có dữ liệu hợp lệ để lưu.');
    $pdo->beginTransaction();
    try {
        $lock = $pdo->prepare(
            'SELECT ar.id, ar.status, ar.original_score, ar.exam_paper_id, ar.exam_subject_id, ar.admission_period_id,
                    c.user_id AS candidate_user_id, s.name AS subject_name,
                    aga.council_member_id,
                    COALESCE((SELECT ca.user_id FROM council_member_accounts ca WHERE ca.council_member_id=gcm.id), gst.user_id) AS grader_user_id,
                    gst.id AS grader_staff_id, ist.id AS initial_staff_id
             FROM appeal_requests ar
             JOIN candidates c ON c.id = ar.candidate_id
             JOIN exam_subjects s ON s.id = ar.exam_subject_id
             LEFT JOIN appeal_grader_assignments aga ON aga.appeal_request_id = ar.id
             LEFT JOIN council_members gcm ON gcm.id = aga.council_member_id
             LEFT JOIN staff gst ON gst.id = gcm.staff_id
             LEFT JOIN exam_paper_grader_assignments ig ON ig.exam_paper_id = ar.exam_paper_id
             LEFT JOIN council_members icm ON icm.id = ig.council_member_id
             LEFT JOIN staff ist ON ist.id = icm.staff_id
             WHERE ar.id = :id FOR UPDATE'
        );
        $dup = $pdo->prepare('SELECT 1 FROM appeal_results WHERE appeal_request_id=?');
        $scoreQ = $pdo->prepare('SELECT total_score FROM scores WHERE exam_paper_id=? FOR UPDATE');
        $insResult = $pdo->prepare('INSERT INTO appeal_results(appeal_request_id,old_score,new_score,grader_user_id,change_reason) VALUES(?,?,?,?,?)');
        $done = $pdo->prepare('UPDATE appeal_requests SET status="completed", completed_at=CURRENT_TIMESTAMP WHERE id=? AND status IN ("pending","grading")');
        $updScore = $pdo->prepare('UPDATE scores SET total_score=?, score_1=? WHERE exam_paper_id=?');
        $log = $pdo->prepare('INSERT INTO score_change_logs(exam_paper_id,appeal_request_id,old_score,new_score,changed_by_user_id,reason) VALUES(?,?,?,?,?,?)');

        $notices = []; $changed = 0;
        foreach ($items as $it) {
            $id = (int)$it['appeal_id'];
            $new = (float)$it['new_score'];
            $reason = trim((string)$it['reason']);
            $lock->execute(['id' => $id]);
            $a = $lock->fetch();
            $label = 'Đơn số phách ' . ($it['code'] ?? $id);
            if (!$a || (int)$a['admission_period_id'] !== $periodId || (int)$a['exam_subject_id'] !== $subjectId) throw new RuntimeException($label . ': không thuộc môn thi đang cập nhật.');
            $dup->execute([$id]);
            if (!in_array($a['status'], ['pending', 'grading'], true) || $dup->fetchColumn()) throw new RuntimeException($label . ': đơn đã có kết quả (có thể vừa được cập nhật ở phiên khác). Vui lòng tải lên lại để kiểm tra.');
            $me = uc03_officer_context();
            if ($me) {
                if (empty($a['council_member_id'])) {
                    // Cán bộ tự nhận đơn chưa phân công.
                    if (!empty($a['initial_staff_id']) && (int)$a['initial_staff_id'] === $me['staff_id']) throw new RuntimeException($label . ': người chấm phúc khảo trùng người chấm bài ban đầu.');
                    appeal_assert_separate_staff($pdo, $id, $me['user_id']);
                    $pdo->prepare('INSERT INTO appeal_grader_assignments(appeal_request_id,council_member_id,assigned_by_user_id) VALUES(?,?,?)')->execute([$id, $me['member_id'], $me['user_id']]);
                    $a['council_member_id'] = $me['member_id']; $a['grader_user_id'] = $me['user_id']; $a['grader_staff_id'] = $me['staff_id'];
                } elseif ((int)$a['council_member_id'] !== $me['member_id']) {
                    throw new RuntimeException($label . ': đơn do cán bộ phúc khảo khác phụ trách.');
                }
            }
            if (empty($a['council_member_id']) || empty($a['grader_user_id'])) throw new RuntimeException($label . ': chưa có người chấm phúc khảo theo phân công.');
            if (!empty($a['initial_staff_id']) && (int)$a['initial_staff_id'] === (int)$a['grader_staff_id']) throw new RuntimeException($label . ': người chấm phúc khảo trùng người chấm bài ban đầu.');
            if ($reason === '') throw new InvalidArgumentException($label . ': thiếu lý do/biên bản thay đổi.');
            // Kiểm tra kỳ/công bố/thang điểm và tài khoản người chấm còn hoạt động.
            $overlay = grading_appeal_guard($pdo, $periodId, (int)$a['grader_user_id'], (int)$a['council_member_id'], $new);

            $old = (float)$a['original_score'];
            $scoreQ->execute([(int)$a['exam_paper_id']]);
            $current = $scoreQ->fetchColumn();
            if ($current === false) throw new RuntimeException($label . ': không tìm thấy điểm chính thức của bài thi.');
            if (abs((float)$current - $old) > 0.00001) throw new RuntimeException($label . ': điểm hiện tại không còn khớp điểm cũ của đơn.');

            $insResult->execute([$id, $old, $new, (int)$a['grader_user_id'], $reason]);
            $done->execute([$id]);
            if ($done->rowCount() !== 1) throw new RuntimeException($label . ': đơn đã được xử lý ở phiên khác.');
            $isChanged = abs($new - $old) > 0.00001;
            if ($isChanged) {
                // Sau khi công bố, bảng điểm bị khóa (trigger); điểm chính thức lấy theo kết quả phúc khảo.
                if (!$overlay) $updScore->execute([$new, $new, (int)$a['exam_paper_id']]);
                $log->execute([(int)$a['exam_paper_id'], $id, $old, $new, $uploaderUserId, $reason]);
                $changed++;
            }
            if (!empty($a['candidate_user_id'])) {
                $notices[] = [(int)$a['candidate_user_id'], sprintf('Đơn phúc khảo môn %s đã hoàn tất. Điểm cũ: %s; điểm sau phúc khảo: %s. %s',
                    $a['subject_name'], uc03_fmt_score($old), uc03_fmt_score($new), $isChanged ? 'Điểm chính thức đã được cập nhật.' : 'Điểm chính thức giữ nguyên.')];
            }
        }
        // Bước 13: thông báo sau khi điểm chính thức đã cập nhật xong.
        $notify = $pdo->prepare('INSERT INTO notifications(user_id,title,message) VALUES(?,?,?)');
        foreach ($notices as [$uid, $msg]) $notify->execute([$uid, 'Kết quả phúc khảo', $msg]);
        $pdo->commit();
        return ['saved' => count($items), 'changed' => $changed, 'notified' => count($notices)];
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}