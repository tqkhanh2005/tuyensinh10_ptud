<?php
/**
 * FR/UC: UC17–19 — Danh mục trường TP.HCM.
 * Vai trò: Người có quyền school.manage.
 * Mô tả: Cung cấp phần dùng chung cho danh mục trường tp.hcm.
 * Luồng: Chọn trường -> kiểm tra thông tin -> lưu kết quả.
 * Dữ liệu: schools.
 */
declare(strict_types=1);

require_once __DIR__ . '/../core/db.php';
require_once __DIR__ . '/../admission/admission_period_configuration.php';

function school_validate(array $data, bool $isUpdate = false): array
{
    $errors = [];
    $required = ['school_code', 'name', 'level'];

    foreach ($required as $field) {
        if (trim((string)($data[$field] ?? '')) === '') {
            $errors[$field] = 'Trường bắt buộc nhập thông tin này.';
        }
    }

    if (!in_array(($data['level'] ?? ''), ['THCS', 'THPT'], true)) {
        $errors['level'] = 'Cấp học không hợp lệ.';
    }

    if (isset($data['email']) && trim((string)$data['email']) !== '' &&
        !filter_var($data['email'], FILTER_VALIDATE_EMAIL)) {
        $errors['email'] = 'Email không hợp lệ.';
    }

    if (isset($data['phone']) && trim((string)$data['phone']) !== '' &&
        !preg_match('/^[0-9+().\-\s]{7,30}$/', (string)$data['phone'])) {
        $errors['phone'] = 'Số điện thoại không hợp lệ.';
    }

    return $errors;
}

function school_list(PDO $pdo, string $q = '', string $level = '', string $area = ''): array
{
    $sql = 'SELECT * FROM schools WHERE 1=1';
    $params = [];

    if ($q !== '') {
        $sql .= ' AND (school_code LIKE :q_code OR name LIKE :q_name OR district LIKE :q_district)';
        $params['q_code'] = '%' . $q . '%';
        $params['q_name'] = '%' . $q . '%';
        $params['q_district'] = '%' . $q . '%';
    }
    if (in_array($level, ['THCS', 'THPT'], true)) {
        $sql .= ' AND level = :level';
        $params['level'] = $level;
    }
    if ($area !== '') {
        $sql .= ' AND admission_area = :area';
        $params['area'] = $area;
    }

    $sql .= ' ORDER BY level, name';
    $stmt = $pdo->prepare($sql);
    $stmt->execute($params);
    return $stmt->fetchAll();
}

function school_find(PDO $pdo, int $id): ?array
{
    $stmt = $pdo->prepare('SELECT * FROM schools WHERE id = :id');
    $stmt->execute(['id' => $id]);
    $row = $stmt->fetch();
    return $row ?: null;
}

function school_create(PDO $pdo, array $data): int
{
    $stmt = $pdo->prepare(
        'INSERT INTO schools
        (school_code, name, level, address, district, admission_area, phone, email)
        VALUES (:school_code, :name, :level, :address, :district, :admission_area, :phone, :email)'
    );
    $stmt->execute([
        'school_code' => trim($data['school_code']),
        'name' => trim($data['name']),
        'level' => $data['level'],
        'address' => trim((string)($data['address'] ?? '')) ?: null,
        'district' => trim((string)($data['district'] ?? '')) ?: null,
        'admission_area' => trim((string)($data['admission_area'] ?? '')) ?: null,
        'phone' => trim((string)($data['phone'] ?? '')) ?: null,
        'email' => trim((string)($data['email'] ?? '')) ?: null,
    ]);
    return (int)$pdo->lastInsertId();
}

function school_update(PDO $pdo, int $id, array $data): void
{
    $stmt = $pdo->prepare(
        'UPDATE schools SET school_code=:school_code, name=:name, level=:level,
         address=:address, district=:district, admission_area=:admission_area,
         phone=:phone, email=:email WHERE id=:id'
    );
    $stmt->execute([
        'id' => $id,
        'school_code' => trim($data['school_code']),
        'name' => trim($data['name']),
        'level' => $data['level'],
        'address' => trim((string)($data['address'] ?? '')) ?: null,
        'district' => trim((string)($data['district'] ?? '')) ?: null,
        'admission_area' => trim((string)($data['admission_area'] ?? '')) ?: null,
        'phone' => trim((string)($data['phone'] ?? '')) ?: null,
        'email' => trim((string)($data['email'] ?? '')) ?: null,
    ]);
}

function school_delete(PDO $pdo, int $id): void
{
    $pdo->beginTransaction();
    try {
        $lock = $pdo->prepare('SELECT id FROM schools WHERE id = ? FOR UPDATE');
        $lock->execute([$id]);
        if ($lock->fetchColumn() === false) {
            throw new OutOfBoundsException('Không tìm thấy trường học. Trường có thể đã bị xóa.');
        }
        // Check every school FK in the supplied schema, including SET NULL links.
        // Historical links are also retained; deleting them would alter related records.
        $references = [
            'admission_quotas' => 'school_id',
            'admission_results' => 'school_id',
            'aspirations' => 'school_id',
            'candidates' => 'middle_school_id',
            'enrollment_confirmations' => 'school_id',
            'exam_sites' => 'school_id',
            'staff' => 'school_id',
        ];
        foreach ($references as $table => $column) {
            $check = $pdo->prepare("SELECT $column FROM $table WHERE $column = ? LIMIT 1 FOR UPDATE");
            $check->execute([$id]);
            if ($check->fetchColumn() !== false) {
                throw new DomainException('Không thể xóa trường đang có dữ liệu liên quan');
            }
        }
        $stmt = $pdo->prepare('DELETE FROM schools WHERE id = :id');
        $stmt->execute(['id' => $id]);
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        if ($e instanceof PDOException && (int)($e->errorInfo[1] ?? 0) === 1451) {
            throw new DomainException('Không thể xóa trường đang có dữ liệu liên quan', 0, $e);
        }
        throw $e;
    }
}

function admission_period_list(PDO $pdo): array
{
    return $pdo->query('SELECT * FROM admission_periods ORDER BY academic_year DESC, id DESC')->fetchAll();
}

function admission_period_find(PDO $pdo, int $id): ?array
{
    $stmt = $pdo->prepare('SELECT * FROM admission_periods WHERE id=:id');
    $stmt->execute(['id' => $id]);
    $row = $stmt->fetch();
    return $row ?: null;
}

function admission_period_create(PDO $pdo, array $data): int
{
    $stmt = $pdo->prepare(
        'INSERT INTO admission_periods
        (name, academic_year, admission_method, plan_content, registration_start, registration_end, status)
        VALUES (:name,:academic_year,:admission_method,:plan_content,:registration_start,:registration_end,:status)'
    );
    $stmt->execute([
        'name' => trim($data['name']),
        'academic_year' => trim($data['academic_year']),
        'admission_method' => trim((string)($data['admission_method'] ?? '')) ?: null,
        'plan_content' => trim((string)($data['plan_content'] ?? '')) ?: null,
        'registration_start' => ($data['registration_start'] ?? '') !== '' ? $data['registration_start'] : null,
        'registration_end' => ($data['registration_end'] ?? '') !== '' ? $data['registration_end'] : null,
        'status' => in_array(($data['status'] ?? ''), ['draft','published','closed'], true) ? $data['status'] : 'draft',
    ]);
    return (int)$pdo->lastInsertId();
}

function quota_rows(PDO $pdo, int $periodId, string $q = '', string $area = ''): array
{
    $sql = 'SELECT s.id AS school_id, s.school_code, s.name, s.admission_area,
                   COALESCE(aq.quota, 0) AS quota,
                   COALESCE(aq.status, "not_set") AS quota_status
            FROM schools s
            LEFT JOIN admission_quotas aq
              ON aq.school_id=s.id AND aq.admission_period_id=:period_id
            WHERE s.level="THPT" AND s.active=1';
    $params = ['period_id' => $periodId];

    if ($q !== '') {
        $sql .= ' AND (s.school_code LIKE :q_code OR s.name LIKE :q_name)';
        $params['q_code'] = '%' . $q . '%';
        $params['q_name'] = '%' . $q . '%';
    }
    if ($area !== '') {
        $sql .= ' AND s.admission_area=:area';
        $params['area'] = $area;
    }
    $sql .= ' ORDER BY s.name';

    $stmt = $pdo->prepare($sql);
    $stmt->execute($params);
    return $stmt->fetchAll();
}

/** Lưu chỉ tiêu của kỳ sau khi đối chiếu dữ liệu và điều kiện được phép sửa. */
function quota_save_all(
    PDO $pdo,
    int $periodId,
    array $quotas,
    ?int $expectedRevision = null,
    ?string $expectedSnapshot = null
): void {
    $pdo->beginTransaction();

    try {
        $periodQuery=$pdo->prepare('SELECT status FROM admission_periods WHERE id=? FOR UPDATE');
        $periodQuery->execute([$periodId]); $periodStatus=$periodQuery->fetchColumn();
        if (!$periodStatus) throw new InvalidArgumentException('Không tìm thấy kỳ tuyển sinh.');
        $blocked = quota_edit_block_reason($pdo, $periodId);
        if ($blocked !== '') throw new RuntimeException($blocked);
        if ($expectedSnapshot !== null && !hash_equals($expectedSnapshot, quota_snapshot(quota_rows($pdo, $periodId)))) {
            throw new RuntimeException('Danh sách trường hoặc chỉ tiêu đã thay đổi. Vui lòng tải lại trang và rà soát trước khi lưu.');
        }
        if (period_configuration($pdo,$periodId) && $periodStatus!=='draft') throw new RuntimeException('Chỉ sửa chỉ tiêu khi kỳ còn là bản nháp.');
        $cfg=period_configuration($pdo,$periodId);
        if($cfg && $expectedRevision!==null && $cfg['revision']!==$expectedRevision) throw new RuntimeException('Chỉ tiêu hoặc cấu hình đã thay đổi. Vui lòng tải lại trước khi lưu.');
        if (!$quotas) throw new InvalidArgumentException('Chưa nhập chỉ tiêu.');
        $schoolQuery=$pdo->prepare('SELECT 1 FROM schools WHERE id=? AND level="THPT" AND active=1 FOR UPDATE');
        $stmt = $pdo->prepare(
            'INSERT INTO admission_quotas
                (
                    admission_period_id,
                    school_id,
                    quota,
                    status
                )
             VALUES
                (
                    :period_id,
                    :school_id,
                    :quota,
                    "set"
                )
             ON DUPLICATE KEY UPDATE
                quota=VALUES(quota),
                status="set",
                updated_at=CURRENT_TIMESTAMP'
        );

        foreach ($quotas as $schoolId => $quota) {
            if (
                !ctype_digit((string)$schoolId)
                || !quota_positive_integer($quota)
            ) {
                throw new InvalidArgumentException(
                    'Chỉ tiêu phải là số nguyên dương.'
                );
            }

            $schoolQuery->execute([(int)$schoolId]);
            if (!$schoolQuery->fetchColumn()) throw new InvalidArgumentException('Chỉ tiêu chỉ dành cho trường THPT đang hoạt động.');

            $stmt->execute([
                'period_id' => $periodId,
                'school_id' => (int)$schoolId,
                'quota' => (int)$quota,
            ]);
        }

        if (period_configuration($pdo,$periodId)) {
            $pdo->prepare('UPDATE admission_quotas SET published_at=NULL WHERE admission_period_id=?')->execute([$periodId]);
            $pdo->prepare('UPDATE admission_period_configs SET revision=revision+1 WHERE admission_period_id=?')->execute([$periodId]);
            if (function_exists('auth_user') && (int)(auth_user()['user_id'] ?? 0)>0) period_event($pdo,$periodId,(int)auth_user()['user_id'],'quota_saved',['quotas'=>$quotas]);
        }

        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }

        throw $e;
    }
}

function quota_positive_integer($value): bool
{
    if (!is_string($value) && !is_int($value)) return false;
    $value = ltrim((string)$value, '0');
    return $value !== '' && ctype_digit($value)
        && (strlen($value) < 10 || (strlen($value) === 10 && strcmp($value, '4294967295') <= 0));
}

function quota_snapshot(array $rows): string
{
    $snapshot = [];
    foreach ($rows as $row) $snapshot[(int)$row['school_id']] = [(string)$row['school_code'], (string)$row['name'], (string)$row['quota'], (string)$row['quota_status']];
    ksort($snapshot);
    return hash('sha256', json_encode($snapshot, JSON_THROW_ON_ERROR));
}

function quota_edit_block_reason(PDO $pdo, int $periodId): string
{
    $period = admission_period_find($pdo, $periodId);
    if (!$period) return 'Không tìm thấy kỳ tuyển sinh.';
    if ($period['status'] !== 'draft') return 'Chỉ sửa chỉ tiêu khi kỳ còn là bản nháp.';
    $q = $pdo->prepare('SELECT exam_date,start_time,status FROM exam_subjects WHERE admission_period_id=?');
    $q->execute([$periodId]);
    $now = new DateTimeImmutable('now', new DateTimeZone('Asia/Ho_Chi_Minh'));
    foreach ($q->fetchAll() as $subject) {
        if ($subject['status'] === 'completed') return 'Kỳ thi đã diễn ra, không thể thay đổi chỉ tiêu.';
        if ($subject['exam_date'] !== null) {
            $start = new DateTimeImmutable($subject['exam_date'] . ' ' . ($subject['start_time'] ?: '00:00:00'), new DateTimeZone('Asia/Ho_Chi_Minh'));
            if (!ADMISSION_BYPASS_TIME_LIMITS && $now >= $start) return 'Kỳ thi đã bắt đầu, không thể thay đổi chỉ tiêu.';
        }
    }
    return '';
}

function quota_publish(PDO $pdo, int $periodId): void
{
    $pdo->beginTransaction();
    try {
        $q=$pdo->prepare('SELECT status FROM admission_periods WHERE id=? FOR UPDATE');$q->execute([$periodId]);$status=$q->fetchColumn();
        $cfg=period_configuration($pdo,$periodId);
        if (!$status) throw new InvalidArgumentException('Không tìm thấy kỳ tuyển sinh.');
        if (!$cfg || $status!=='published' || $cfg['settings']['mode']!=='official') throw new RuntimeException('Chỉ công bố chỉ tiêu của kỳ chính thức đang công bố.');
        $q=$pdo->prepare('SELECT COUNT(*) FROM admission_quotas WHERE admission_period_id=? AND status="set" AND quota>0');$q->execute([$periodId]);
        if (!(int)$q->fetchColumn()) throw new RuntimeException('Chưa có chỉ tiêu để công bố.');
        $pdo->prepare('UPDATE admission_quotas SET published_at=CURRENT_TIMESTAMP WHERE admission_period_id=?')->execute([$periodId]);
        if ($cfg && function_exists('auth_user') && (int)(auth_user()['user_id'] ?? 0)>0) period_event($pdo,$periodId,(int)auth_user()['user_id'],'quota_published',[]);
        $pdo->commit();
    } catch(Throwable $e) { if($pdo->inTransaction())$pdo->rollBack(); throw $e; }
}
