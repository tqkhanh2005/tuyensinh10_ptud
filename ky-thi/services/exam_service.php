<?php
/**
 * FR/UC: UC01–02, UC04, UC16, UC37–38 — Tổ chức thi và chấm thi.
 * Vai trò: Người có quyền tương ứng; thí sinh xem phiếu của mình.
 * Mô tả: Cung cấp phần dùng chung cho tổ chức thi và chấm thi.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: exam_sites, exam_rooms, exam_papers, scores.
 */
declare(strict_types=1);

require_once __DIR__ . '/../../includes/core/db.php';
require_once __DIR__ . '/exam_organization_service.php';
require_once __DIR__ . '/exam_grading_service.php';
require_once __DIR__ . '/council_score_assignment.php';
require_once __DIR__ . '/../../includes/core/excel_service.php';

function exam_sites(PDO $pdo, int $periodId): array {
    $s = $pdo->prepare('SELECT * FROM exam_sites WHERE admission_period_id=:p ORDER BY name');
    $s->execute(['p' => $periodId]);
    return $s->fetchAll();
}

function exam_rooms(PDO $pdo, int $siteId): array {
    $s = $pdo->prepare('SELECT * FROM exam_rooms WHERE exam_site_id=:s ORDER BY room_code');
    $s->execute(['s' => $siteId]);
    return $s->fetchAll();
}

function create_exam_site(PDO $pdo, array $d): int {
    $periodId = (int)($d['period_id'] ?? 0);
    $capacity = filter_var($d['capacity'] ?? null,FILTER_VALIDATE_INT);
    if($capacity===false || $capacity===null || $capacity<1) throw new InvalidArgumentException('Sức chứa phải là số nguyên dương.');
    if ($periodId < 1 || $capacity < 0 || trim((string)($d['site_code'] ?? '')) === '' || trim((string)($d['name'] ?? '')) === '') {
        throw new InvalidArgumentException('Thông tin điểm thi không hợp lệ.');
    }
    $period = $pdo->prepare('SELECT id FROM admission_periods WHERE id=:p LIMIT 1');
    $period->execute(['p' => $periodId]);
    if (!$period->fetchColumn()) {
        throw new InvalidArgumentException('Kỳ tuyển sinh không tồn tại.');
    }
    $ownTransaction = !$pdo->inTransaction();
    if ($ownTransaction) $pdo->beginTransaction();
    try {
        exam_organization_editable($pdo,$periodId);
    $s = $pdo->prepare('INSERT INTO exam_sites(admission_period_id,school_id,site_code,name,address,capacity,status)
                      VALUES(:p,:school,:code,:name,:address,:cap,"ready")');
    $s->execute([
        'p' => $periodId,
        'school' => ($d['school_id'] ?? '') !== '' ? (int)$d['school_id'] : null,
        'code' => trim((string)$d['site_code']),
        'name' => trim((string)$d['name']),
        'address' => trim((string)($d['address'] ?? '')) ?: null,
        'cap' => $capacity
    ]);
    $id=(int)$pdo->lastInsertId();if($ownTransaction)$pdo->commit();return $id;
    }catch(Throwable $e){if($ownTransaction && $pdo->inTransaction())$pdo->rollBack();throw $e;}
}

function create_exam_room(PDO $pdo, array $d): int {
    $siteId = (int)($d['site_id'] ?? 0);
    $capacity = filter_var($d['capacity'] ?? null,FILTER_VALIDATE_INT);
    if($capacity===false || $capacity===null || $capacity<1) throw new InvalidArgumentException('Sức chứa phải là số nguyên dương.');
    if ($siteId < 1 || $capacity < 0 || trim((string)($d['room_code'] ?? '')) === '' || trim((string)($d['name'] ?? '')) === '') {
        throw new InvalidArgumentException('Thông tin phòng thi không hợp lệ.');
    }
    $site = $pdo->prepare('SELECT id,admission_period_id,capacity FROM exam_sites WHERE id=:id LIMIT 1');
    $site->execute(['id' => $siteId]);
    $site=$site->fetch();
    if (!$site) {
        throw new InvalidArgumentException('Điểm thi không tồn tại.');
    }
    $ownTransaction = !$pdo->inTransaction();
    if ($ownTransaction) $pdo->beginTransaction();
    try {
        exam_organization_editable($pdo,(int)$site['admission_period_id']);
        $lock=$pdo->prepare('SELECT capacity FROM exam_sites WHERE id=? FOR UPDATE');$lock->execute([$siteId]);$cap=(int)$lock->fetchColumn();
        $used=$pdo->prepare('SELECT COALESCE(SUM(capacity),0) FROM exam_rooms WHERE exam_site_id=?');$used->execute([$siteId]);
        if((int)$used->fetchColumn()+$capacity>$cap)throw new InvalidArgumentException('Tổng sức chứa phòng vượt sức chứa điểm thi.');
    $s = $pdo->prepare('INSERT INTO exam_rooms(exam_site_id,room_code,name,capacity,status)
                      VALUES(:site,:code,:name,:cap,"ready")');
    $s->execute([
        'site' => $siteId,
        'code' => trim((string)$d['room_code']),
        'name' => trim((string)$d['name']),
        'cap' => $capacity
    ]);
    $id=(int)$pdo->lastInsertId();if($ownTransaction)$pdo->commit();return $id;
    }catch(Throwable $e){if($ownTransaction && $pdo->inTransaction())$pdo->rollBack();throw $e;}
}

/**
 * Candidate-period membership is not a first-class relation in the current schema.
 * For this batch, the existing period-scoped aspirations relation is used as the
 * source of period membership; existing allocations are also included so that
 * already-assigned candidates remain adjustable.
 * [MISSING SPECIFICATION] The requirements do not define a dedicated candidate-
 * admission-period table or another authoritative period-membership source.
 */
function candidate_rows(PDO $pdo, int $periodId): array {
    $q = $pdo->prepare("SELECT c.id,c.candidate_code,c.full_name,
                              a.exam_site_id AS allocated_site_id
                       FROM candidates c
                       LEFT JOIN exam_allocations a
                         ON a.candidate_id=c.id AND a.admission_period_id=:period
                       WHERE c.status='active' AND c.eligible=1
                         AND (a.id IS NOT NULL OR EXISTS (
                             SELECT 1 FROM aspirations asp
                             WHERE asp.candidate_id=c.id
                               AND asp.admission_period_id=:period2
                         ))
                       ORDER BY c.candidate_code,c.id");
    $q->execute(['period' => $periodId, 'period2' => $periodId]);
    return $q->fetchAll();
}

function candidate_belongs_to_period(PDO $pdo, int $periodId, int $candidateId): bool {
    $q = $pdo->prepare("SELECT 1
                        FROM candidates c
                        WHERE c.id=:candidate
                          AND c.status='active'
                          AND c.eligible=1
                          AND (
                              EXISTS (SELECT 1 FROM exam_allocations a
                                      WHERE a.admission_period_id=:period1 AND a.candidate_id=c.id)
                              OR EXISTS (SELECT 1 FROM aspirations asp
                                         WHERE asp.admission_period_id=:period2 AND asp.candidate_id=c.id)
                          )
                        LIMIT 1");
    $q->execute(['candidate' => $candidateId, 'period1' => $periodId, 'period2' => $periodId]);
    return (bool)$q->fetchColumn();
}

function allocation_preview(PDO $pdo, int $periodId): array {
    if ($periodId < 1) throw new InvalidArgumentException('Kỳ thi không hợp lệ.');
    $candidates = array_values(array_filter(candidate_rows($pdo, $periodId), static fn(array $c): bool => $c['allocated_site_id'] === null));
    $sites = exam_sites($pdo, $periodId);
    $countQ = $pdo->prepare('SELECT exam_site_id,COUNT(*) AS cnt
                             FROM exam_allocations
                             WHERE admission_period_id=:p
                             GROUP BY exam_site_id');
    $countQ->execute(['p' => $periodId]);
    $used = [];
    foreach ($sites as $site) $used[(int)$site['id']] = 0;
    foreach ($countQ as $row) {
        $siteId = (int)$row['exam_site_id'];
        if (isset($used[$siteId])) $used[$siteId] = (int)$row['cnt'];
    }

    $available = 0;
    foreach ($sites as $site) {
        $siteId = (int)$site['id'];
        $available += max(0, (int)$site['capacity'] - ($used[$siteId] ?? 0));
    }
    if (count($candidates) > $available) {
        throw new RuntimeException('Không đủ sức chứa để phân bố toàn bộ thí sinh.');
    }

    $result = [];
    $siteIndex = 0;
    while ($siteIndex < count($sites) && $used[(int)$sites[$siteIndex]['id']] >= (int)$sites[$siteIndex]['capacity']) $siteIndex++;
    foreach ($candidates as $candidate) {
        while ($siteIndex < count($sites) && $used[(int)$sites[$siteIndex]['id']] >= (int)$sites[$siteIndex]['capacity']) {
            $siteIndex++;
        }
        if ($siteIndex >= count($sites)) throw new RuntimeException('Không đủ sức chứa để phân bố toàn bộ thí sinh.');
        $siteId = (int)$sites[$siteIndex]['id'];
        $result[(int)$candidate['id']] = $siteId;
        $used[$siteId]++;
    }
    return $result;
}

/** Ghi phân điểm thi sau khi kiểm tra phạm vi kỳ và tính hợp lệ của thí sinh. */
function save_allocations(PDO $pdo, int $periodId, array $assignments): void {
    if ($periodId < 1) throw new InvalidArgumentException('Kỳ thi không hợp lệ.');
    $pdo->beginTransaction();
    try {
        exam_organization_editable($pdo,$periodId);
        $capacity = [];
        $count = [];
        $q = $pdo->prepare('SELECT id,capacity FROM exam_sites WHERE admission_period_id=:p FOR UPDATE');
        $q->execute(['p' => $periodId]);
        foreach ($q as $r) {
            $capacity[(int)$r['id']] = (int)$r['capacity'];
            $count[(int)$r['id']] = 0;
        }

        $existing = $pdo->prepare('SELECT exam_site_id FROM exam_allocations WHERE admission_period_id=:p FOR UPDATE');
        $existing->execute(['p' => $periodId]);
        foreach ($existing as $r) {
            if (isset($count[(int)$r['exam_site_id']])) $count[(int)$r['exam_site_id']]++;
        }

        $up = $pdo->prepare('INSERT INTO exam_allocations(admission_period_id,candidate_id,exam_site_id)
                           VALUES(:p,:c,:s)
                           ON DUPLICATE KEY UPDATE exam_site_id=VALUES(exam_site_id),assigned_at=CURRENT_TIMESTAMP');
        $oldStmt = $pdo->prepare('SELECT exam_site_id FROM exam_allocations WHERE admission_period_id=:p AND candidate_id=:c FOR UPDATE');

        foreach ($assignments as $candidateId => $siteId) {
            if ($siteId === '' || $siteId === null) continue;
            $candidateId = (int)$candidateId;
            $siteId = (int)$siteId;
            if ($candidateId < 1 || !candidate_belongs_to_period($pdo, $periodId, $candidateId)) {
                throw new InvalidArgumentException('Thí sinh không thuộc kỳ thi đang xử lý.');
            }
            if (!isset($capacity[$siteId])) throw new InvalidArgumentException('Điểm thi không thuộc kỳ thi.');

            $oldStmt->execute(['p' => $periodId, 'c' => $candidateId]);
            $oldSite = $oldStmt->fetchColumn();
            if ($oldSite !== false && (int)$oldSite === $siteId) continue;
            if ($oldSite !== false && isset($count[(int)$oldSite])) $count[(int)$oldSite]--;
            if ($count[$siteId] + 1 > $capacity[$siteId]) throw new RuntimeException('Điểm thi vượt sức chứa.');
            $up->execute(['p' => $periodId, 'c' => $candidateId, 's' => $siteId]);
            $count[$siteId]++;
        }
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}

function room_preview(PDO $pdo, int $periodId, int $siteId): array {
    if ($periodId < 1 || $siteId < 1) throw new InvalidArgumentException('Kỳ thi hoặc điểm thi không hợp lệ.');
    $site = $pdo->prepare('SELECT id FROM exam_sites WHERE id=:site AND admission_period_id=:period LIMIT 1');
    $site->execute(['site' => $siteId, 'period' => $periodId]);
    if (!$site->fetchColumn()) throw new InvalidArgumentException('Điểm thi không thuộc kỳ thi.');

    $q = $pdo->prepare("SELECT c.id,c.candidate_code,c.full_name,ra.exam_room_id AS assigned_room_id
                        FROM candidates c
                        JOIN exam_allocations a
                          ON a.candidate_id=c.id AND a.admission_period_id=:p AND a.exam_site_id=:s
                        LEFT JOIN room_assignments ra
                          ON ra.candidate_id=c.id AND ra.admission_period_id=:p2
                        WHERE c.status='active' AND c.eligible=1
                        ORDER BY c.candidate_code,c.id");
    $q->execute(['p' => $periodId, 's' => $siteId, 'p2' => $periodId]);
    $candidates = $q->fetchAll();
    $rooms = exam_rooms($pdo, $siteId);
    $unassigned = array_values(array_filter($candidates, static fn(array $c): bool => $c['assigned_room_id'] === null));

    $countQ = $pdo->prepare('SELECT exam_room_id,COUNT(*) AS cnt
                             FROM room_assignments
                             WHERE admission_period_id=:p AND exam_site_id=:site
                             GROUP BY exam_room_id');
    $countQ->execute(['p' => $periodId, 'site' => $siteId]);
    $used = [];
    foreach ($rooms as $room) $used[(int)$room['id']] = 0;
    foreach ($countQ as $row) {
        $roomId = (int)$row['exam_room_id'];
        if (isset($used[$roomId])) $used[$roomId] = (int)$row['cnt'];
    }

    $available = 0;
    foreach ($rooms as $room) {
        $roomId = (int)$room['id'];
        $available += max(0, (int)$room['capacity'] - ($used[$roomId] ?? 0));
    }
    if (count($unassigned) > $available) throw new RuntimeException('Không đủ sức chứa để sắp xếp toàn bộ thí sinh.');

    $result = [];
    $i = 0;
    foreach ($unassigned as $candidate) {
        while ($i < count($rooms) && $used[(int)$rooms[$i]['id']] >= (int)$rooms[$i]['capacity']) $i++;
        if ($i >= count($rooms)) throw new RuntimeException('Không đủ sức chứa để sắp xếp toàn bộ thí sinh.');
        $roomId = (int)$rooms[$i]['id'];
        $result[(int)$candidate['id']] = $roomId;
        $used[$roomId]++;
    }
    return $result;
}

/** Ghi xếp phòng sau khi kiểm tra sức chứa và phân điểm của thí sinh. */
function save_room_assignments(PDO $pdo, int $periodId, int $siteId, array $assignments): void {
    if ($periodId < 1 || $siteId < 1) throw new InvalidArgumentException('Kỳ thi hoặc điểm thi không hợp lệ.');
    $pdo->beginTransaction();
    try {
        exam_organization_editable($pdo,$periodId);
        $site = $pdo->prepare('SELECT id FROM exam_sites WHERE id=:site AND admission_period_id=:period FOR UPDATE');
        $site->execute(['site' => $siteId, 'period' => $periodId]);
        if (!$site->fetchColumn()) throw new InvalidArgumentException('Điểm thi không thuộc kỳ thi.');

        $rooms = [];
        foreach ($assignments as $roomId) {
            if ($roomId === '' || $roomId === null) continue;
            $roomId = (int)$roomId;
            if (isset($rooms[$roomId])) continue;
            $s = $pdo->prepare('SELECT id,exam_site_id,capacity FROM exam_rooms WHERE id=:id AND exam_site_id=:site FOR UPDATE');
            $s->execute(['id' => $roomId, 'site' => $siteId]);
            $row = $s->fetch();
            if (!$row) throw new InvalidArgumentException('Phòng thi không thuộc điểm thi đã chọn.');
            $rooms[$roomId] = ['site' => (int)$row['exam_site_id'], 'capacity' => (int)$row['capacity'], 'count' => 0];
        }

        // Preload existing counts for the selected site's rooms, including assignments
        // from previous requests, before processing new/changed assignments.
        $countQ = $pdo->prepare('SELECT exam_room_id,COUNT(*) AS cnt
                                 FROM room_assignments
                                 WHERE admission_period_id=:p AND exam_site_id=:site
                                 GROUP BY exam_room_id');
        $countQ->execute(['p' => $periodId, 'site' => $siteId]);
        foreach ($countQ as $row) {
            $roomId = (int)$row['exam_room_id'];
            if (isset($rooms[$roomId])) $rooms[$roomId]['count'] = (int)$row['cnt'];
        }

        $candidateQ = $pdo->prepare('SELECT a.exam_site_id,ra.exam_room_id
                                     FROM exam_allocations a
                                     LEFT JOIN room_assignments ra
                                       ON ra.admission_period_id=a.admission_period_id AND ra.candidate_id=a.candidate_id
                                     WHERE a.admission_period_id=:p AND a.candidate_id=:c
                                     FOR UPDATE');
        $up = $pdo->prepare('INSERT INTO room_assignments(admission_period_id,candidate_id,exam_site_id,exam_room_id)
                             VALUES(:p,:c,:s,:r)
                             ON DUPLICATE KEY UPDATE exam_site_id=VALUES(exam_site_id),exam_room_id=VALUES(exam_room_id),assigned_at=CURRENT_TIMESTAMP');

        foreach ($assignments as $candidateId => $roomId) {
            if ($roomId === '' || $roomId === null) continue;
            $candidateId = (int)$candidateId;
            $roomId = (int)$roomId;
            if (!isset($rooms[$roomId])) throw new InvalidArgumentException('Phòng thi không thuộc điểm thi đã chọn.');

            $candidateQ->execute(['p' => $periodId, 'c' => $candidateId]);
            $allocation = $candidateQ->fetch();
            if (!$allocation || (int)$allocation['exam_site_id'] !== $siteId) {
                throw new InvalidArgumentException('Thí sinh không thuộc điểm thi đã chọn trong kỳ thi.');
            }

            $oldRoom = $allocation['exam_room_id'];
            if ($oldRoom !== null && (int)$oldRoom === $roomId) continue;
            if ($oldRoom !== null && isset($rooms[(int)$oldRoom])) $rooms[(int)$oldRoom]['count']--;
            if ($rooms[$roomId]['count'] + 1 > $rooms[$roomId]['capacity']) throw new RuntimeException('Phòng thi vượt sức chứa.');
            $up->execute(['p' => $periodId, 'c' => $candidateId, 's' => $siteId, 'r' => $roomId]);
            $rooms[$roomId]['count']++;
        }
        if(exam_organization_schema($pdo))exam_number_generate($pdo,$periodId,'',$siteId);
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}

/** Allocate only unassigned students. A shortage anywhere rolls back the entire operation. */
function exam_organization_allocate_all(PDO $pdo,int $periodId): void {
    $pdo->beginTransaction();
    try {
        exam_organization_editable($pdo,$periodId);
        $lock=$pdo->prepare('SELECT id FROM exam_sites WHERE admission_period_id=? ORDER BY id FOR UPDATE');$lock->execute([$periodId]);$lock->fetchAll();
        $insert=$pdo->prepare('INSERT INTO exam_allocations(admission_period_id,candidate_id,exam_site_id) VALUES(?,?,?)');
        foreach(allocation_preview($pdo,$periodId) as $candidate=>$site)$insert->execute([$periodId,$candidate,$site]);
        $insert=$pdo->prepare('INSERT INTO room_assignments(admission_period_id,candidate_id,exam_site_id,exam_room_id) VALUES(?,?,?,?)');
        foreach(exam_sites($pdo,$periodId) as $site)foreach(room_preview($pdo,$periodId,(int)$site['id']) as $candidate=>$room)$insert->execute([$periodId,$candidate,$site['id'],$room]);
        if(exam_organization_schema($pdo))exam_number_generate($pdo,$periodId);
        $pdo->commit();
    } catch(Throwable $e){if($pdo->inTransaction())$pdo->rollBack();throw $e;}
}

function exam_card_for_user(PDO $pdo, int $userId, ?int $periodId=null): ?array {
    if($periodId===null){
        $select=$pdo->prepare('SELECT a.admission_period_id FROM exam_allocations a JOIN candidates c ON c.id=a.candidate_id WHERE c.user_id=? ORDER BY a.admission_period_id DESC LIMIT 1');$select->execute([$userId]);$periodId=(int)$select->fetchColumn();
    }
    if(!$periodId)return null;
    if(period_configuration($pdo,$periodId))return exam_organized_card($pdo,$userId,$periodId);
    $q = $pdo->prepare("SELECT c.id,c.full_name,c.exam_number,
                               s.name AS exam_site_name,
                               r.name AS exam_room_name,
                               GROUP_CONCAT(
                                   CONCAT(
                                       es.name,
                                       CASE WHEN es.exam_date IS NOT NULL THEN CONCAT(' - ', DATE_FORMAT(es.exam_date,'%d/%m/%Y')) ELSE '' END,
                                       CASE WHEN es.start_time IS NOT NULL THEN CONCAT(' ', TIME_FORMAT(es.start_time,'%H:%i')) ELSE '' END,
                                       CASE WHEN es.end_time IS NOT NULL THEN CONCAT('-', TIME_FORMAT(es.end_time,'%H:%i')) ELSE '' END
                                   )
                                   ORDER BY es.exam_date,es.start_time,es.id SEPARATOR ' | '
                               ) AS exam_schedule
                        FROM candidates c
                        JOIN exam_allocations a
                          ON a.candidate_id=c.id
                        JOIN exam_sites s
                          ON s.id=a.exam_site_id
                         AND s.admission_period_id=a.admission_period_id
                        JOIN room_assignments ra
                          ON ra.candidate_id=c.id
                         AND ra.admission_period_id=a.admission_period_id
                         AND ra.exam_site_id=a.exam_site_id
                        JOIN exam_rooms r
                          ON r.id=ra.exam_room_id
                         AND r.exam_site_id=ra.exam_site_id
                        LEFT JOIN exam_subjects es
                          ON es.admission_period_id=a.admission_period_id
                        WHERE c.user_id=:user_id AND a.admission_period_id=:period_id
                        GROUP BY c.id,c.full_name,c.exam_number,s.name,r.name
                        LIMIT 1");
    $q->execute(['user_id' => $userId,'period_id'=>$periodId]);
    $row = $q->fetch();
    return $row ?: null;
}

/** Cán bộ được phép phân công coi thi tại phòng: thành viên vai trò "Cán bộ coi thi" của hội đồng coi thi gắn với điểm thi của phòng. */
function invigilator_candidates(PDO $pdo,int $roomId): array {
    $q=$pdo->prepare(
        'SELECT DISTINCT st.id,st.full_name
         FROM exam_rooms r
         JOIN exam_sites s ON s.id=r.exam_site_id
         JOIN councils c ON c.council_type="invigilation" AND c.status="established" AND c.exam_site_id=s.id AND c.admission_period_id=s.admission_period_id
         JOIN council_members cm ON cm.council_id=c.id AND cm.role_name="invigilator"
         JOIN staff st ON st.id=cm.staff_id AND st.active=1
         WHERE r.id=:room ORDER BY st.full_name,st.id'
    );
    $q->execute(['room'=>$roomId]);
    return $q->fetchAll();
}

function invigilator_assert_members(PDO $pdo,int $roomId,array $staffIds): void {
    $allowed=array_map('intval',array_column(invigilator_candidates($pdo,$roomId),'id'));
    foreach($staffIds as $sid){
        if(!in_array((int)$sid,$allowed,true))throw new InvalidArgumentException('Chỉ được phân công cán bộ thuộc hội đồng coi thi của điểm thi này với vai trò Cán bộ coi thi.');
    }
}

function invigilator_assign(PDO $pdo,int $roomId,int $subjectId,int $staff1,int $staff2):void {
    if($staff1<1 || $staff2<1 || $staff1===$staff2) throw new InvalidArgumentException('Giám thị 1 và 2 phải là hai người khác nhau.');
    $context = $pdo->prepare(
        'SELECT r.id AS room_id,r.exam_site_id,s.admission_period_id,
                es.id AS subject_id,es.exam_date,es.start_time,es.end_time
         FROM exam_rooms r
         JOIN exam_sites s ON s.id=r.exam_site_id
         JOIN exam_subjects es ON es.admission_period_id=s.admission_period_id
         WHERE r.id=:room AND es.id=:subject LIMIT 1'
    );
    $context->execute(['room'=>$roomId,'subject'=>$subjectId]);
    $t=$context->fetch();
    if(!$t) throw new InvalidArgumentException('Phòng thi và môn thi không thuộc cùng kỳ tuyển sinh.');

    $staff = $pdo->prepare('SELECT id,active FROM staff WHERE id IN (:s1,:s2)');
    $staff->execute(['s1'=>$staff1,'s2'=>$staff2]);
    $active=[];
    foreach($staff as $row) $active[(int)$row['id']] = (int)$row['active'];
    foreach([$staff1,$staff2] as $sid){
        if(!isset($active[$sid])) throw new InvalidArgumentException('Cán bộ coi thi không tồn tại.');
        if($active[$sid]!==1) throw new InvalidArgumentException('Cán bộ coi thi không hoạt động.');
    }
    invigilator_assert_members($pdo,$roomId,[$staff1,$staff2]);

    $pdo->beginTransaction();
    try {
        exam_organization_editable($pdo,(int)$t['admission_period_id']);
        $context->execute(['room'=>$roomId,'subject'=>$subjectId]);$t=$context->fetch();
        if(!$t)throw new InvalidArgumentException('Phòng thi và môn thi không còn cùng kỳ.');
        $lock=$pdo->prepare('SELECT id,active FROM staff WHERE id IN (?,?) ORDER BY id FOR UPDATE');$lock->execute([$staff1,$staff2]);$locked=$lock->fetchAll();
        if(count($locked)!==2 || array_sum(array_column($locked,'active'))!==2)throw new InvalidArgumentException('Cán bộ coi thi không hoạt động.');
        if(period_configuration($pdo,(int)$t['admission_period_id']) && (!$t['exam_date'] || !$t['start_time'] || !$t['end_time']))throw new InvalidArgumentException('Cần hoàn tất lịch thi trước khi phân công.');

        $existing=$pdo->prepare('SELECT position,staff_id FROM exam_invigilator_assignments WHERE exam_room_id=:room AND exam_subject_id=:subject AND status="assigned" FOR UPDATE');
        $existing->execute(['room'=>$roomId,'subject'=>$subjectId]);
        if($existing->fetch()) throw new InvalidArgumentException('Phòng/môn này đã có phân công cán bộ coi thi. Dùng chức năng thay thế để đổi cán bộ.');

        $conflict=$pdo->prepare(
            'SELECT COUNT(*) FROM exam_invigilator_assignments a
             JOIN exam_subjects e ON e.id=a.exam_subject_id
             JOIN exam_rooms r ON r.id=a.exam_room_id
             JOIN exam_sites site ON site.id=r.exam_site_id
             WHERE a.staff_id IN (:s1,:s2)
               AND a.status="assigned"
               AND e.exam_date=:d
               AND e.start_time < :end_time
               AND e.end_time > :start_time
               AND NOT (a.exam_room_id=:room AND a.exam_subject_id=:subject)'
        );
        $conflict->execute([
            's1'=>$staff1,'s2'=>$staff2,'d'=>$t['exam_date'],
            'end_time'=>$t['end_time'],'start_time'=>$t['start_time'],
            'room'=>$roomId,'subject'=>$subjectId
        ]);
        if((int)$conflict->fetchColumn()>0) throw new RuntimeException('Cán bộ coi thi bị xung đột thời gian.');

        $up=$pdo->prepare(
            'INSERT INTO exam_invigilator_assignments(exam_room_id,exam_subject_id,staff_id,position)
             VALUES(:r,:s,:u,:pos)
             ON DUPLICATE KEY UPDATE staff_id=VALUES(staff_id),status="assigned",assigned_at=CURRENT_TIMESTAMP'
        );
        $up->execute(['r'=>$roomId,'s'=>$subjectId,'u'=>$staff1,'pos'=>'invigilator_1']);
        $up->execute(['r'=>$roomId,'s'=>$subjectId,'u'=>$staff2,'pos'=>'invigilator_2']);

        invigilator_refresh_site_status($pdo,(int)$t['exam_site_id'],(int)$t['admission_period_id']);
        invigilator_notify($pdo,[[$roomId,$subjectId,$staff1,'invigilator_1'],[$roomId,$subjectId,$staff2,'invigilator_2']],'Phân công coi thi');
        $pdo->commit();
    } catch(Throwable $e) {
        if($pdo->inTransaction()) $pdo->rollBack(); throw $e;
    }
}

/* ===================== UC04 Phân công cán bộ coi thi: hàm hỗ trợ ===================== */

/** Nhãn vị trí giám thị. */
function invigilator_position_label(string $position): string {
    return $position === 'invigilator_2' ? 'Giám thị 2' : 'Giám thị 1';
}

/**
 * Lý do không được phân công mới (null = được phép). Phân công chỉ làm TRƯỚC khi phát hành phiếu dự thi / lập bài thi
 * (tiền điều kiện UC04). Không khóa dữ liệu, chỉ để trang hiển thị trạng thái.
 */
/**
 * UC04: chế độ phân công của một môn tại thời điểm hiện tại.
 *  - normal: chưa phát hành phiếu / chưa lập bài thi -> phân công bình thường.
 *  - supplement: đã phát hành phiếu (hoặc đã lập bài thi) -> chỉ được BỔ SUNG vị trí còn trống;
 *    vị trí đã có người chỉ đổi qua luồng Thay thế (10.1).
 *  - blocked: kỳ đã đóng hoặc môn thi đã kết thúc.
 * @return array{mode:string,reason:?string}
 */
function invigilator_assign_mode(PDO $pdo,int $periodId,?array $subject=null): array {
    $own=!$pdo->inTransaction();
    if($own)$pdo->beginTransaction();
    try { exam_organization_editable($pdo,$periodId); $lock=null; }
    catch(Throwable $e){ $lock=$e->getMessage(); }
    if($own)$pdo->rollBack();
    if($lock===null)return ['mode'=>'normal','reason'=>null];
    try {
        invigilator_replace_allowed($pdo,['admission_period_id'=>$periodId,'exam_date'=>$subject['exam_date'] ?? null,'end_time'=>$subject['end_time'] ?? null]);
    } catch(Throwable $e){ return ['mode'=>'blocked','reason'=>$e->getMessage()]; }
    return ['mode'=>'supplement','reason'=>$lock];
}

/**
 * UC04 luồng 10.1: thay thế cán bộ được phép cả SAU khi phát hành phiếu dự thi (cán bộ ốm, tai nạn sát ngày thi).
 * Chỉ chặn khi kỳ đã đóng hoặc môn thi đã kết thúc (bỏ qua giới hạn thời gian khi bật chế độ thử nghiệm).
 */
function invigilator_replace_allowed(PDO $pdo,array $a): void {
    $q=$pdo->prepare('SELECT status FROM admission_periods WHERE id=?');$q->execute([(int)$a['admission_period_id']]);
    if($q->fetchColumn()==='closed')throw new RuntimeException('Kỳ tuyển sinh đã đóng, không thể thay thế cán bộ coi thi.');
    $bypass=defined('ADMISSION_BYPASS_TIME_LIMITS') && ADMISSION_BYPASS_TIME_LIMITS;
    if(!$bypass && !empty($a['exam_date']) && !empty($a['end_time'])){
        $end=strtotime($a['exam_date'].' '.$a['end_time']);
        if($end!==false && $end<time())throw new RuntimeException('Môn thi đã kết thúc, không thể thay thế cán bộ coi thi.');
    }
}

/**
 * Hậu điều kiện UC04: điểm thi chỉ "Đã phân công" khi MỌI môn thi x MỌI phòng đã tạo đều đủ Giám thị 1 và 2.
 * Nếu chưa đủ mà trạng thái đang là "assigned" thì trả về "ready".
 */
function invigilator_refresh_site_status(PDO $pdo,int $siteId,int $periodId): bool {
    $q=$pdo->prepare(
        'SELECT COUNT(*) FROM exam_rooms r
         JOIN exam_sites site ON site.id=r.exam_site_id
         JOIN exam_subjects es ON es.admission_period_id=site.admission_period_id
         WHERE site.id=:site AND site.admission_period_id=:p
           AND (SELECT COUNT(DISTINCT a.position) FROM exam_invigilator_assignments a
                WHERE a.exam_room_id=r.id AND a.exam_subject_id=es.id AND a.status="assigned") < 2'
    );
    $q->execute(['site'=>$siteId,'p'=>$periodId]);
    $complete=(int)$q->fetchColumn()===0;
    $subjects=$pdo->prepare('SELECT COUNT(*) FROM exam_subjects WHERE admission_period_id=?');$subjects->execute([$periodId]);
    if((int)$subjects->fetchColumn()===0)$complete=false;
    $rooms=$pdo->prepare('SELECT COUNT(*) FROM exam_rooms WHERE exam_site_id=?');$rooms->execute([$siteId]);
    if((int)$rooms->fetchColumn()===0)$complete=false;
    if($complete)$pdo->prepare('UPDATE exam_sites SET status="assigned" WHERE id=?')->execute([$siteId]);
    else $pdo->prepare('UPDATE exam_sites SET status="ready" WHERE id=? AND status="assigned"')->execute([$siteId]);
    return $complete;
}

/**
 * UC04 bước 10 / 10.1.3: gửi thông báo phân công đến cán bộ coi thi (ghi vào bảng thông báo của tài khoản cán bộ).
 * $items: danh sách [roomId, subjectId, staffId, position]. Trả về số cán bộ CHƯA có tài khoản (không nhận được thông báo trong hệ thống).
 */
function invigilator_notify(PDO $pdo,array $items,string $title): int {
    if(!$items)return 0;
    $info=$pdo->prepare(
        'SELECT st.user_id,st.full_name,r.name AS room_name,site.name AS site_name,es.name AS subject_name,es.exam_date,es.start_time,es.end_time
         FROM staff st, exam_rooms r JOIN exam_sites site ON site.id=r.exam_site_id, exam_subjects es
         WHERE st.id=:staff AND r.id=:room AND es.id=:subject'
    );
    $insert=$pdo->prepare('INSERT INTO notifications(user_id,title,message) VALUES(:u,:t,:m)');
    $withoutAccount=0;
    foreach($items as [$roomId,$subjectId,$staffId,$position]){
        $info->execute(['staff'=>$staffId,'room'=>$roomId,'subject'=>$subjectId]);$r=$info->fetch();
        if(!$r)continue;
        if(empty($r['user_id'])){$withoutAccount++;continue;}
        $when=$r['exam_date'] ? date('d/m/Y',strtotime((string)$r['exam_date'])) : '';
        if($r['start_time'])$when.=' '.substr((string)$r['start_time'],0,5).($r['end_time']?' - '.substr((string)$r['end_time'],0,5):'');
        $insert->execute(['u'=>(int)$r['user_id'],'t'=>$title,'m'=>sprintf('%s được phân công làm %s, %s tại %s, môn %s%s.',
            $r['full_name'],invigilator_position_label((string)$position),$r['room_name'],$r['site_name'],$r['subject_name'],$when!==''?' ('.trim($when).')':'')]);
    }
    return $withoutAccount;
}

/**
 * Tình trạng phân công theo môn tại một điểm thi (UC04 bước 2, 8.1).
 * Trả về [subjectId => ['rooms'=>[roomId=>['invigilator_1'=>row|null,'invigilator_2'=>row|null]], 'missing'=>[...], 'complete'=>bool]].
 */
function invigilator_site_overview(PDO $pdo,int $siteId,int $periodId): array {
    $rooms=$pdo->prepare('SELECT r.id,r.name,r.room_code,(SELECT COUNT(*) FROM room_assignments ra WHERE ra.exam_room_id=r.id AND ra.admission_period_id=:p) AS candidates
                          FROM exam_rooms r WHERE r.exam_site_id=:site ORDER BY r.room_code,r.id');
    $rooms->execute(['p'=>$periodId,'site'=>$siteId]);$rooms=$rooms->fetchAll();
    $subjects=$pdo->prepare('SELECT id,name,exam_date,start_time,end_time FROM exam_subjects WHERE admission_period_id=? ORDER BY exam_date,start_time,id');
    $subjects->execute([$periodId]);$subjects=$subjects->fetchAll();
    $a=$pdo->prepare('SELECT a.id,a.exam_room_id,a.exam_subject_id,a.staff_id,a.position,st.full_name
                      FROM exam_invigilator_assignments a JOIN exam_rooms r ON r.id=a.exam_room_id JOIN staff st ON st.id=a.staff_id
                      WHERE r.exam_site_id=? AND a.status="assigned"');
    $a->execute([$siteId]);
    $map=[];foreach($a as $row)$map[(int)$row['exam_subject_id']][(int)$row['exam_room_id']][$row['position']]=$row;
    $out=[];
    foreach($subjects as $sub){
        $sid=(int)$sub['id'];$entry=['subject'=>$sub,'rooms'=>[],'missing'=>[],'needed'=>0,'done'=>0,'idle'=>[]];
        foreach($rooms as $room){
            if((int)$room['candidates']===0){
                // Cho phép phân công trước cho phòng chưa có thí sinh, hoặc gỡ khi không sử dụng.
                foreach(['invigilator_1','invigilator_2'] as $pos)if(isset($map[$sid][(int)$room['id']][$pos]))$entry['idle'][]=$map[$sid][(int)$room['id']][$pos]+['room_name'=>$room['name']];
            }
            $rid=(int)$room['id'];$cell=['room'=>$room];
            foreach(['invigilator_1','invigilator_2'] as $pos){
                $cell[$pos]=$map[$sid][$rid][$pos] ?? null;
                if(!$cell[$pos])$entry['missing'][]=$room['name'].' – thiếu '.invigilator_position_label($pos);
            }
            $entry['rooms'][$rid]=$cell;$entry['needed']++;
            if($cell['invigilator_1'] && $cell['invigilator_2'])$entry['done']++;
        }
        $entry['complete']=$entry['needed']>0 && $entry['done']===$entry['needed'];
        $out[$sid]=$entry;
    }
    return $out;
}

/**
 * Cán bộ đang bận trong ca của môn thi (mọi điểm thi): [staffId => "Phòng ... (Điểm thi ...)"].
 * Dùng để làm mờ lựa chọn trên giao diện; kiểm tra chính thức vẫn ở invigilator_assign_subject.
 */
function invigilator_busy_staff(PDO $pdo,array $subject): array {
    if(empty($subject['exam_date']) || empty($subject['start_time']) || empty($subject['end_time']))return [];
    $q=$pdo->prepare('SELECT a.staff_id,r.name AS room_name,site.name AS site_name FROM exam_invigilator_assignments a
                      JOIN exam_subjects e ON e.id=a.exam_subject_id JOIN exam_rooms r ON r.id=a.exam_room_id JOIN exam_sites site ON site.id=r.exam_site_id
                      WHERE a.status="assigned" AND e.exam_date=:d AND e.start_time < :end_time AND e.end_time > :start_time');
    $q->execute(['d'=>$subject['exam_date'],'end_time'=>$subject['end_time'],'start_time'=>$subject['start_time']]);
    $out=[];foreach($q as $r)$out[(int)$r['staff_id']]=$r['room_name'].' ('.$r['site_name'].')';
    return $out;
}

/**
 * Gỡ phân công ở phòng KHÔNG có thí sinh (dữ liệu sót khi sắp xếp lại phòng), để giải phóng cán bộ.
 * Không áp dụng cho phòng có thí sinh: ở đó chỉ được Thay thế (10.1).
 */
function invigilator_release_idle(PDO $pdo,int $siteId,int $periodId,int $assignmentId): string {
    $pdo->beginTransaction();
    try{
        $q=$pdo->prepare('SELECT a.id,a.exam_room_id,a.exam_subject_id,a.staff_id,a.position,r.name AS room_name,es.name AS subject_name,es.exam_date,es.end_time,st.full_name,st.user_id
                          FROM exam_invigilator_assignments a JOIN exam_rooms r ON r.id=a.exam_room_id JOIN exam_subjects es ON es.id=a.exam_subject_id JOIN staff st ON st.id=a.staff_id
                          WHERE a.id=:id AND r.exam_site_id=:site AND es.admission_period_id=:p AND a.status="assigned" FOR UPDATE');
        $q->execute(['id'=>$assignmentId,'site'=>$siteId,'p'=>$periodId]);$a=$q->fetch();
        if(!$a)throw new InvalidArgumentException('Phân công không tồn tại hoặc không thuộc điểm thi đang phụ trách.');
        $c=$pdo->prepare('SELECT COUNT(*) FROM room_assignments WHERE exam_room_id=? AND admission_period_id=?');$c->execute([(int)$a['exam_room_id'],$periodId]);
        if((int)$c->fetchColumn()>0)throw new InvalidArgumentException('Phòng thi có thí sinh: không được gỡ, chỉ được Thay thế cán bộ.');
        invigilator_replace_allowed($pdo,['admission_period_id'=>$periodId,'exam_date'=>$a['exam_date'],'end_time'=>$a['end_time']]);
        $pdo->prepare('UPDATE exam_invigilator_assignments SET status="cancelled" WHERE id=?')->execute([$assignmentId]);
        if(!empty($a['user_id']))$pdo->prepare('INSERT INTO notifications(user_id,title,message) VALUES(?,?,?)')->execute([(int)$a['user_id'],'Hủy phân công coi thi',
            sprintf('%s không còn coi %s môn %s (phòng không có thí sinh).',$a['full_name'],$a['room_name'],$a['subject_name'])]);
        invigilator_refresh_site_status($pdo,$siteId,$periodId);
        $pdo->commit();
        return $a['full_name'].' – '.$a['room_name'];
    }catch(Throwable $e){if($pdo->inTransaction())$pdo->rollBack();throw $e;}
}

/**
 * UC04 bước 5–10 theo MÔN THI: phân công nhiều phòng cùng lúc tại điểm thi.
 * $rows = [roomId => ['invigilator_1'=>staffId|0,'invigilator_2'=>staffId|0]] cho các phòng CHƯA phân công.
 * Kiểm tra toàn bộ trước khi lưu (lỗi gộp theo phòng, không lưu gì nếu có lỗi):
 *   5.2 trùng người trong cùng phòng; 5.1 một người ở 2 phòng cùng ca (trong lần lưu này hoặc với phân công đã có);
 *   phòng chỉ chọn 1 trong 2 vị trí. Phòng để trống cả 2 vị trí được bỏ qua và báo trong danh sách còn thiếu (8.1).
 * Trả về ['saved'=>số phòng, 'no_account'=>số cán bộ chưa có tài khoản, 'complete'=>điểm thi đã đủ].
 */
function invigilator_assign_subject(PDO $pdo,int $siteId,int $periodId,int $subjectId,array $rows): array {
    $sub=$pdo->prepare('SELECT id,name,exam_date,start_time,end_time FROM exam_subjects WHERE id=? AND admission_period_id=?');
    $sub->execute([$subjectId,$periodId]);$subject=$sub->fetch();
    if(!$subject)throw new InvalidArgumentException('Môn thi không thuộc kỳ tuyển sinh của điểm thi.');
    $roomQ=$pdo->prepare('SELECT id,name FROM exam_rooms WHERE exam_site_id=?');$roomQ->execute([$siteId]);
    $roomNames=[];foreach($roomQ as $r)$roomNames[(int)$r['id']]=(string)$r['name'];

    $errors=[];$picked=[];
    foreach($rows as $roomId=>$pair){
        $roomId=(int)$roomId;
        if(!isset($roomNames[$roomId]))throw new InvalidArgumentException('Phòng thi không thuộc điểm thi đang phụ trách.');
        $sel=[];
        foreach(['invigilator_1','invigilator_2'] as $pos){$v=(int)($pair[$pos] ?? 0);if($v>0)$sel[$pos]=$v;}
        if($sel)$picked[$roomId]=$sel;
    }
    if(!$picked)throw new InvalidArgumentException('Chưa chọn cán bộ coi thi cho phòng nào.');

    $pdo->beginTransaction();
    try{
        $mode=invigilator_assign_mode($pdo,$periodId,$subject);
        if($mode['mode']==='blocked')throw new RuntimeException((string)$mode['reason']);
        if(period_configuration($pdo,$periodId) && (!$subject['exam_date'] || !$subject['start_time'] || !$subject['end_time']))throw new InvalidArgumentException('Cần hoàn tất lịch thi trước khi phân công.');
        $staffName=$pdo->prepare('SELECT full_name FROM staff WHERE id=?');
        $nameOf=static function(int $id) use ($staffName):string{$staffName->execute([$id]);return (string)($staffName->fetchColumn() ?: ('#'.$id));};
        $posLabel=['invigilator_1'=>'Giám thị 1','invigilator_2'=>'Giám thị 2'];
        $existingQ=$pdo->prepare('SELECT position,staff_id FROM exam_invigilator_assignments WHERE exam_room_id=? AND exam_subject_id=? AND status="assigned" FOR UPDATE');
        $conflict=$pdo->prepare(
            'SELECT r.name AS room_name,site.name AS site_name,e.name AS subject_name FROM exam_invigilator_assignments a
             JOIN exam_subjects e ON e.id=a.exam_subject_id JOIN exam_rooms r ON r.id=a.exam_room_id JOIN exam_sites site ON site.id=r.exam_site_id
             WHERE a.staff_id=:staff AND a.status="assigned" AND e.exam_date=:d AND e.start_time < :end_time AND e.end_time > :start_time LIMIT 1');
        $plan=[];$usedInBatch=[];
        foreach($picked as $roomId=>$sel){
            $name=$roomNames[$roomId];
            $existingQ->execute([$roomId,$subjectId]);
            $have=[];foreach($existingQ->fetchAll() as $x)$have[(string)$x['position']]=(int)$x['staff_id'];
            $bad=false;
            foreach($sel as $pos=>$sid)if(isset($have[$pos])){$errors[]=$name.': '.$posLabel[$pos].' đã có cán bộ, dùng chức năng Thay thế để đổi.';$bad=true;}
            if($bad)continue;
            $final=$have+$sel;
            // Hậu điều kiện: sau khi lưu, phòng phải đủ cả 2 vị trí.
            foreach($posLabel as $pos=>$label)if(!isset($final[$pos])){$errors[]=$name.': cần chọn đủ cả Giám thị 1 và Giám thị 2 (còn thiếu '.$label.').';$bad=true;}
            if($bad)continue;
            if($final['invigilator_1']===$final['invigilator_2']){$errors[]=$name.': không thể chọn cùng một cán bộ cho cả Giám thị 1 và Giám thị 2.';continue;}
            try{invigilator_assert_members($pdo,$roomId,array_values($sel));}catch(Throwable $e){$errors[]=$name.': '.$e->getMessage();continue;}
            $plan[$roomId]=$sel;
            foreach($sel as $sid)$usedInBatch[$sid][]=$name;
        }
        // 5.1 trong cùng lần lưu: một người được chọn ở nhiều phòng của cùng môn (cùng ca).
        foreach($usedInBatch as $sid=>$rooms)if(count($rooms)>1)$errors[]=$nameOf((int)$sid).': bị chọn ở nhiều phòng cùng ca ('.implode(', ',$rooms).').';
        // 5.1 so với phân công đã có.
        foreach(array_keys($usedInBatch) as $sid){
            $conflict->execute(['staff'=>$sid,'d'=>$subject['exam_date'],'end_time'=>$subject['end_time'],'start_time'=>$subject['start_time']]);
            if($c=$conflict->fetch())$errors[]=$nameOf((int)$sid).': xung đột lịch, đang coi '.$c['room_name'].' ('.$c['site_name'].') môn '.$c['subject_name'].' cùng ca.';
        }
        if($errors)throw new InvalidArgumentException(implode("\n",array_values(array_unique($errors))));

        $ins=$pdo->prepare('INSERT INTO exam_invigilator_assignments(exam_room_id,exam_subject_id,staff_id,position) VALUES(:r,:s,:u,:pos)
                            ON DUPLICATE KEY UPDATE staff_id=VALUES(staff_id),status="assigned",assigned_at=CURRENT_TIMESTAMP');
        $notify=[];
        foreach($plan as $roomId=>$sel)foreach($sel as $pos=>$sid){
            $ins->execute(['r'=>$roomId,'s'=>$subjectId,'u'=>$sid,'pos'=>$pos]);
            $notify[]=[$roomId,$subjectId,$sid,$pos];
        }
        $complete=invigilator_refresh_site_status($pdo,$siteId,$periodId);
        $noAccount=invigilator_notify($pdo,$notify,$mode['mode']==='supplement'?'Phân công coi thi (bổ sung)':'Phân công coi thi');
        $pdo->commit();
        return ['saved'=>count($plan),'no_account'=>$noAccount,'complete'=>$complete,'mode'=>$mode['mode']];
    }catch(Throwable $e){
        if($pdo->inTransaction())$pdo->rollBack();throw $e;
    }
}

function invigilator_replace(PDO $pdo,int $assignmentId,int $replacementStaffId):void {
    if($assignmentId<1 || $replacementStaffId<1) throw new InvalidArgumentException('Thông tin thay thế không hợp lệ.');
    $pdo->beginTransaction();
    try {
        $q=$pdo->prepare(
            'SELECT a.id,a.exam_room_id,a.exam_subject_id,a.staff_id,a.position,a.status,
                    es.admission_period_id,es.exam_date,es.start_time,es.end_time
             FROM exam_invigilator_assignments a
             JOIN exam_subjects es ON es.id=a.exam_subject_id
             WHERE a.id=:id FOR UPDATE'
        );
        $q->execute(['id'=>$assignmentId]); $a=$q->fetch();
        if(!$a) throw new InvalidArgumentException('Phân công không tồn tại.');
        invigilator_replace_allowed($pdo,$a);
        if($a['status']!=='assigned') throw new InvalidArgumentException('Phân công hiện tại không còn ở trạng thái được thay thế.');
        if((int)$a['staff_id']===$replacementStaffId) throw new InvalidArgumentException('Cán bộ thay thế phải khác cán bộ hiện tại.');
        invigilator_assert_members($pdo,(int)$a['exam_room_id'],[$replacementStaffId]);

        $s=$pdo->prepare('SELECT id,active FROM staff WHERE id=:id LIMIT 1 FOR UPDATE');$s->execute(['id'=>$replacementStaffId]);$staff=$s->fetch();
        if(!$staff) throw new InvalidArgumentException('Cán bộ thay thế không tồn tại.');
        if((int)$staff['active']!==1) throw new InvalidArgumentException('Cán bộ thay thế không hoạt động.');

        $conflict=$pdo->prepare(
            'SELECT COUNT(*) FROM exam_invigilator_assignments x
             JOIN exam_subjects es ON es.id=x.exam_subject_id
             WHERE x.staff_id=:staff AND x.status="assigned"
               AND es.exam_date=:d AND es.start_time < :end_time AND es.end_time > :start_time
               AND x.id<>:id'
        );
        $conflict->execute(['staff'=>$replacementStaffId,'d'=>$a['exam_date'],'end_time'=>$a['end_time'],'start_time'=>$a['start_time'],'id'=>$assignmentId]);
        if((int)$conflict->fetchColumn()>0) throw new RuntimeException('Cán bộ thay thế bị xung đột thời gian.');

        $history=$pdo->prepare('INSERT INTO exam_invigilator_assignment_history(assignment_id,exam_room_id,exam_subject_id,staff_id,position,event_type) VALUES(:a,:r,:s,:staff,:pos,"replaced")');
        $history->execute(['a'=>$assignmentId,'r'=>$a['exam_room_id'],'s'=>$a['exam_subject_id'],'staff'=>$a['staff_id'],'pos'=>$a['position']]);
        $u=$pdo->prepare('UPDATE exam_invigilator_assignments SET staff_id=:staff,status="assigned",assigned_at=CURRENT_TIMESTAMP WHERE id=:id');
        $u->execute(['staff'=>$replacementStaffId,'id'=>$assignmentId]);
        invigilator_notify($pdo,[[(int)$a['exam_room_id'],(int)$a['exam_subject_id'],$replacementStaffId,(string)$a['position']]],'Phân công coi thi (thay thế)');
        $pdo->commit();
    } catch(Throwable $e) {
        if($pdo->inTransaction()) $pdo->rollBack(); throw $e;
    }
}

function exam_subject_context(PDO $pdo, int $periodId, int $subjectId): array {
    $q = $pdo->prepare('SELECT id,admission_period_id,name,subject_code,max_score,component_count FROM exam_subjects WHERE id=:s AND admission_period_id=:p LIMIT 1');
    $q->execute(['s' => $subjectId, 'p' => $periodId]);
    $row = $q->fetch();
    if (!$row) throw new InvalidArgumentException('Môn thi không thuộc kỳ thi đang xử lý.');
    return $row;
}

function generate_exam_papers(PDO $pdo, int $periodId, int $subjectId, int $roomId): int {
    $pdo->beginTransaction();
    try {
        grading_editable($pdo,$periodId);
        $subject = exam_subject_context($pdo, $periodId, $subjectId);
        $room = $pdo->prepare('SELECT r.id,r.exam_site_id FROM exam_rooms r JOIN exam_sites s ON s.id=r.exam_site_id WHERE r.id=:r AND s.admission_period_id=:p FOR UPDATE');
        $room->execute(['r' => $roomId, 'p' => $periodId]);
        $roomRow = $room->fetch();
        if (!$roomRow) throw new InvalidArgumentException('Phòng thi không thuộc kỳ thi.');

        $q = $pdo->prepare('SELECT ra.candidate_id FROM room_assignments ra
                            WHERE ra.admission_period_id=:p AND ra.exam_site_id=:site AND ra.exam_room_id=:room
                            ORDER BY ra.candidate_id FOR UPDATE');
        $q->execute(['p' => $periodId, 'site' => (int)$roomRow['exam_site_id'], 'room' => $roomId]);
        $find = $pdo->prepare('SELECT id,exam_room_id,paper_status,anonymous_code FROM exam_papers WHERE admission_period_id=:p AND candidate_id=:c AND exam_subject_id=:s FOR UPDATE');
        $insert = $pdo->prepare('INSERT INTO exam_papers(admission_period_id,candidate_id,exam_subject_id,exam_room_id) VALUES(:p,:c,:s,:r)');
        $created = 0;
        foreach ($q as $row) {
            $candidateId = (int)$row['candidate_id'];
            $find->execute(['p' => $periodId, 'c' => $candidateId, 's' => $subjectId]);
            $existing = $find->fetch();
            if ($existing) {
                if ((int)$existing['exam_room_id'] !== $roomId) {
                    throw new InvalidArgumentException('Bài thi đã tồn tại ở phòng khác; không tự động chuyển bài thi giữa các phòng.');
                }
                continue;
            }
            $insert->execute(['p' => $periodId, 'c' => $candidateId, 's' => $subjectId, 'r' => $roomId]);
            $created++;
        }
        $pdo->commit();
        return $created;
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}

function paper_rows(PDO $pdo, int $periodId, int $subjectId, int $roomId): array {
    $number=exam_organization_schema($pdo) ? 'COALESCE(n.exam_number,c.candidate_code)' : 'c.candidate_code';
    $join=exam_organization_schema($pdo) ? ' LEFT JOIN exam_candidate_numbers n ON n.admission_period_id=p.admission_period_id AND n.candidate_id=p.candidate_id ' : '';
    $q = $pdo->prepare(
        'SELECT p.id,' . $number . ' AS candidate_code,c.full_name,p.candidate_id,p.exam_room_id,
                p.attendance_status,p.penalty_percent,p.anonymous_code,p.paper_status,
                es.subject_code,es.name AS subject_name,es.max_score,es.component_count
         FROM exam_papers p
         JOIN candidates c ON c.id=p.candidate_id' . $join . '
         JOIN exam_subjects es ON es.id=p.exam_subject_id AND es.admission_period_id=p.admission_period_id
         JOIN exam_rooms r ON r.id=p.exam_room_id
         JOIN exam_sites site ON site.id=r.exam_site_id AND site.admission_period_id=p.admission_period_id
         JOIN room_assignments ra ON ra.admission_period_id=p.admission_period_id
                                AND ra.candidate_id=p.candidate_id
                                AND ra.exam_site_id=site.id
                                AND ra.exam_room_id=p.exam_room_id
         WHERE p.admission_period_id=:p AND p.exam_subject_id=:s AND p.exam_room_id=:r
         ORDER BY ' . $number . ',c.id'
    );
    $q->execute(['p' => $periodId, 's' => $subjectId, 'r' => $roomId]);
    return $q->fetchAll();
}

function save_attendance(PDO $pdo, int $periodId, int $subjectId, int $roomId, array $attendance): void {
    $allowed = ['present', 'present_penalty', 'absent'];
    $penalties = [25, 50, 100];
    $rows = paper_rows($pdo, $periodId, $subjectId, $roomId);
    if (!$rows) throw new InvalidArgumentException('Chưa có bài thi cho phòng/môn được chọn.');
    $expected = array_fill_keys(array_map(static fn(array $r): int => (int)$r['id'], $rows), true);
    if (count($attendance) !== count($expected) || array_diff_key($expected, $attendance)) {
        throw new InvalidArgumentException('Phải cập nhật điểm danh cho toàn bộ danh sách bài thi.');
    }
    $pdo->beginTransaction();
    try {
        grading_editable($pdo,$periodId,$subjectId,'attendance');
        $locked=$pdo->prepare('SELECT id,attendance_status,penalty_percent,anonymous_code,paper_status FROM exam_papers WHERE admission_period_id=? AND exam_subject_id=? AND exam_room_id=? ORDER BY id FOR UPDATE');$locked->execute([$periodId,$subjectId,$roomId]);$existing=[];foreach($locked as $row)$existing[(int)$row['id']]=$row; $roomCoded=false;foreach($existing as $o){if($o['anonymous_code']!==null || in_array($o['paper_status'],['scored','matched'],true)){$roomCoded=true;break;}}
        $u = $pdo->prepare('UPDATE exam_papers SET attendance_status=:status,penalty_percent=:penalty
                            WHERE id=:id AND admission_period_id=:p AND exam_subject_id=:s AND exam_room_id=:r');
        foreach ($attendance as $paperId => $data) {
            $status = (string)($data['status'] ?? '');
            $penalty = isset($data['penalty']) && $data['penalty'] !== '' ? filter_var($data['penalty'], FILTER_VALIDATE_INT) : null;
            if (!in_array($status, $allowed, true)) throw new InvalidArgumentException('Trạng thái điểm danh không hợp lệ.');
            if ($status === 'present_penalty' && !in_array($penalty, $penalties, true)) throw new InvalidArgumentException('Mức trừ điểm không hợp lệ.');
            if ($status !== 'present_penalty') $penalty = null;
            $old=$existing[(int)$paperId] ?? null;
            if(!$old)throw new InvalidArgumentException('Bài thi đã thay đổi.');
            if($roomCoded && ($old['attendance_status']!==$status || (int)($old['penalty_percent'] ?? 0)!==(int)($penalty ?? 0)))throw new RuntimeException('Phòng/môn đã đánh phách; điểm danh và xử phạt đã được chốt, không thể thay đổi.');
            $u->execute(['status' => $status, 'penalty' => $penalty, 'id' => (int)$paperId, 'p' => $periodId, 's' => $subjectId, 'r' => $roomId]);
            // rowCount() is not an ownership/existence check in MySQL: an UPDATE
            // that writes the same values may legitimately report 0 affected rows.
            // Membership was already validated against paper_rows()/expected above,
            // so do not reject an unchanged but valid paper as "không thuộc lựa chọn hiện tại".
        }
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}

function preview_random_codes(PDO $pdo, int $periodId, int $subjectId, int $roomId, int $length = 6): array {
    if ($length < 1 || $length > 9) throw new InvalidArgumentException('[MISSING SPECIFICATION] Độ dài số phách chưa được quy định; độ dài kỹ thuật hiện tại phải từ 1 đến 9 chữ số.');
    $rows = paper_rows($pdo, $periodId, $subjectId, $roomId);
    if (!$rows) throw new InvalidArgumentException('Chưa có bài thi cho phòng/môn được chọn.');
    $space=10 ** $length;$needed=count(array_filter($rows,static fn($r)=>$r['attendance_status']!=='absent' && empty($r['anonymous_code'])));
    $count=$pdo->prepare('SELECT COUNT(*) FROM exam_papers WHERE admission_period_id=? AND anonymous_code REGEXP ?');$count->execute([$periodId,'^[0-9]{'.$length.'}$']);if($needed>$space-(int)$count->fetchColumn())throw new RuntimeException('Không đủ số phách với độ dài đã chọn.');
    $used = [];
    $check = $pdo->prepare('SELECT 1 FROM exam_papers WHERE admission_period_id=:p AND anonymous_code=:code LIMIT 1');
    foreach ($rows as $row) {
        if ($row['attendance_status'] === 'absent') continue;
        if(period_configuration($pdo,$periodId) && !in_array($row['attendance_status'],['present','present_penalty'],true))throw new RuntimeException('Cần điểm danh toàn bộ phòng trước khi đánh phách.');
        if(!empty($row['anonymous_code'])){$result[(int)$row['id']]=$row['anonymous_code'];continue;}
        $code = '';
        do {
            $code = str_pad((string)random_int(0, (10 ** $length) - 1), $length, '0', STR_PAD_LEFT);
            $check->execute(['p' => $periodId, 'code' => $code]);
        } while ($check->fetchColumn() || isset($used[$code]));
        $used[$code] = true;
        $result[(int)$row['id']] = $code;
    }
    return $result ?? [];
}

/** Lưu phách khi đáp ứng điều kiện bài thi và tránh mã trùng. */
function save_codes(PDO $pdo, int $periodId, int $subjectId, int $roomId, array $codes): void {
    $rows = paper_rows($pdo, $periodId, $subjectId, $roomId);
    if (!$rows) throw new InvalidArgumentException('Chưa có bài thi cho phòng/môn được chọn.');
    $expected = [];
    foreach ($rows as $row) {
        if ($row['attendance_status'] !== 'absent') $expected[(int)$row['id']] = true;
    }
    if (array_diff_key($expected, $codes) || array_diff_key($codes, $expected)) throw new InvalidArgumentException('Phải cung cấp số phách cho toàn bộ bài thi có mặt.');
    $pdo->beginTransaction();
    try {
        grading_editable($pdo,$periodId,$subjectId,'codes');
        $seen = [];
        $check = $pdo->prepare('SELECT id FROM exam_papers WHERE admission_period_id=:p AND anonymous_code=:code AND id<>:id LIMIT 1');
        $q = $pdo->prepare('SELECT id,attendance_status,paper_status,anonymous_code FROM exam_papers WHERE id=:id AND admission_period_id=:p AND exam_subject_id=:s AND exam_room_id=:r FOR UPDATE');
        $u = $pdo->prepare('UPDATE exam_papers SET anonymous_code=:code,paper_status="coded" WHERE id=:id AND attendance_status<>"absent"');
        foreach ($codes as $paperId => $code) {
            $code = trim((string)$code);
            if ($code === '') throw new InvalidArgumentException('Số phách không được để trống.');
            if (isset($seen[$code])) throw new InvalidArgumentException('Số phách bị trùng.');
            $seen[$code] = true;
            $q->execute(['id' => (int)$paperId, 'p' => $periodId, 's' => $subjectId, 'r' => $roomId]);
            $paper = $q->fetch();
            if (!$paper || $paper['attendance_status'] === 'absent') throw new InvalidArgumentException('Bài thi không hợp lệ để đánh phách.');
            if(period_configuration($pdo,$periodId)){
                if(!in_array($paper['attendance_status'],['present','present_penalty'],true))throw new RuntimeException('Chưa điểm danh.');
                if($paper['anonymous_code']!==null){if((string)$paper['anonymous_code']!==$code)throw new RuntimeException('Đã cấp phách; không đánh lại số phách.');continue;}
                if($paper['paper_status']!=='waiting')throw new RuntimeException('Bài thi không còn được đánh phách.');
                if(!preg_match('/^[A-Za-z0-9]{1,30}$/',$code))throw new InvalidArgumentException('Phách gồm 1–30 chữ/số.');
            }

            $check->execute(['p' => $periodId, 'code' => $code, 'id' => (int)$paperId]);
            if ($check->fetchColumn()) throw new InvalidArgumentException('Số phách đã tồn tại trong kỳ thi.');
            $u->execute(['code' => $code, 'id' => (int)$paperId]);
            if ($u->rowCount() !== 1) throw new InvalidArgumentException('Không thể cập nhật số phách.');
        }
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}

function generate_codes(PDO $pdo, int $periodId, int $subjectId, int $roomId, int $length = 6): array {
    $codes = preview_random_codes($pdo, $periodId, $subjectId, $roomId, $length);
    save_codes($pdo, $periodId, $subjectId, $roomId, $codes);
    return paper_rows($pdo, $periodId, $subjectId, $roomId);
}

function save_manual_codes(PDO $pdo, int $periodId, int $subjectId, int $roomId, array $codes): void {
    save_codes($pdo, $periodId, $subjectId, $roomId, $codes);
}

function validate_score_value(float $score, ?float $max): bool {
    return is_finite($score) && $score >= 0 && ($max === null || $score <= $max);
}

/** Chuẩn hóa ô điểm: bỏ khoảng trắng, chấp nhận dấu phẩy thập phân kiểu Việt Nam (7,5 -> 7.5). */
function score_cell_normalize($v): string {
    $v = trim((string)$v);
    if (preg_match('/^-?\d+,\d+$/', $v)) $v = str_replace(',', '.', $v);
    return $v;
}

/**
 * Kiểm tra từng dòng điểm theo số phách (UC02 bước 8).
 * Mỗi dòng GỘP tất cả lỗi tìm được (ngăn cách bằng "; ") thay vì dừng ở lỗi đầu tiên.
 * Số phách dạng số bị Excel cắt số 0 đầu (077804 -> 77804) vẫn được nhận nếu khớp duy nhất.
 */
function validate_score_rows(PDO $pdo, int $periodId, int $subjectId, array $input, bool $correction = false): array {
    $subject = exam_subject_context($pdo, $periodId, $subjectId);
    $q = $pdo->prepare(
        'SELECT p.id,p.anonymous_code,p.paper_status,p.attendance_status,es.max_score,es.component_count
         FROM exam_papers p JOIN exam_subjects es ON es.id=p.exam_subject_id AND es.admission_period_id=p.admission_period_id
         JOIN exam_rooms r ON r.id=p.exam_room_id
         JOIN exam_sites site ON site.id=r.exam_site_id AND site.admission_period_id=p.admission_period_id
         JOIN room_assignments ra ON ra.admission_period_id=p.admission_period_id AND ra.candidate_id=p.candidate_id
                                        AND ra.exam_site_id=site.id AND ra.exam_room_id=p.exam_room_id
         WHERE p.admission_period_id=:p AND p.exam_subject_id=:s AND p.anonymous_code IS NOT NULL'
    );
    $q->execute(['p' => $periodId, 's' => $subjectId]);
    $papers = []; $byDigits = [];
    foreach ($q as $row) {
        $papers[$row['anonymous_code']] = $row;
        if (ctype_digit((string)$row['anonymous_code'])) $byDigits[ltrim((string)$row['anonymous_code'], '0')][] = (string)$row['anonymous_code'];
    }
    $maxDefault = (float)$subject['max_score'];
    $stepped = (bool)period_configuration($pdo, $periodId);

    $valid = []; $errors = []; $seen = [];
    foreach ($input as $code => $value) {
        if(is_array($value) && !array_filter($value,static fn($v)=>$v!=='' && $v!==null))continue;
        $code = trim((string)$code);
        if ($code === '') continue;
        $inputCode = $code;
        // Khôi phục số 0 đầu bị Excel cắt mất, chỉ khi khớp duy nhất một số phách của môn.
        if (!isset($papers[$code]) && ctype_digit($code) && count($byDigits[ltrim($code, '0')] ?? []) === 1) $code = $byDigits[ltrim($code, '0')][0];
        if (isset($seen[$code])) { $errors[] = ['code' => $code, 'input_code' => $inputCode, 'error' => 'Số phách bị trùng trong dữ liệu nhập.']; continue; }
        $seen[$code] = true;

        $rowErrors = [];
        $paper = $papers[$code] ?? null;
        if (!$paper) $rowErrors[] = 'Số phách không tồn tại hoặc không thuộc môn thi.';
        elseif ($paper['attendance_status'] === 'absent') $rowErrors[] = 'Bài thi vắng mặt không được nhập điểm.';
        elseif ($correction ? !in_array($paper['paper_status'], ['scored', 'matched'], true) : $paper['paper_status'] !== 'coded') $rowErrors[] = 'Trạng thái bài thi không cho phép thao tác này.';
        $max = $paper ? (float)$paper['max_score'] : $maxDefault;

        $data = is_array($value) ? $value : ['total_score' => $value];
        foreach (['score_1', 'score_2', 'total_score'] as $k) if (array_key_exists($k, $data)) $data[$k] = score_cell_normalize($data[$k]);
        $has1 = ($data['score_1'] ?? '') !== '';
        $has2 = ($data['score_2'] ?? '') !== '';
        $hasTotal = ($data['total_score'] ?? '') !== '';
        $s1 = $has1 && is_numeric($data['score_1']) ? (float)$data['score_1'] : null;
        $s2 = $has2 && is_numeric($data['score_2']) ? (float)$data['score_2'] : null;
        $total = $hasTotal && is_numeric($data['total_score']) ? (float)$data['total_score'] : null;

        if (($has1 && $s1 === null) || ($has2 && $s2 === null) || ($hasTotal && $total === null)) {
            $rowErrors[] = 'Điểm phải là số.';
        } else {
            if ($total !== null && $s2 === null && ($s1 === null || abs($s1-$total)<0.00001)) {
                $s1 = $total; // Tổng điểm là dữ liệu nhập chính; giữ score_1 tương thích dữ liệu cũ.
            } elseif ((int)$subject['component_count'] === 1) {
                if ($total === null && $s1 !== null) $total = $s1;
                if ($s1 === null && $total !== null) $s1 = $total;
                if ($total === null) $rowErrors[] = 'Chưa nhập điểm.';
            } else {
                if ($s1 === null || $s2 === null || $total === null) $rowErrors[] = 'Môn có nhiều phần phải có đủ điểm thành phần và tổng điểm.';
                elseif (abs(($s1 + $s2) - $total) > 0.0001) $rowErrors[] = 'Tổng điểm không khớp tổng các điểm thành phần.';
            }
            if ((int)$subject['component_count'] > 1 && (($s1 !== null && !validate_score_value($s1, $max)) || ($s2 !== null && !validate_score_value($s2, $max)))) $rowErrors[] = 'Điểm thành phần nằm ngoài thang điểm cho phép.';
            if ($total !== null && !validate_score_value((float)$total, $max)) $rowErrors[] = 'Tổng điểm nằm ngoài thang điểm cho phép (0 - ' . rtrim(rtrim(number_format($max, 2, ',', ''), '0'), ',') . ').';
            elseif ($total !== null && $stepped && !grading_score_valid($pdo,$periodId,(float)$total)) $rowErrors[] = 'Tổng điểm phải theo bước 0,25 (ví dụ: 7; 7,25; 7,5; 7,75).';
            if ((int)$subject['component_count']===1 && $total !== null && ($s2!==null || abs((float)$s1-(float)$total)>0.00001)) $rowErrors[] = 'Chỉ nhập tổng điểm của bài thi, không nhập điểm thành phần.';
        }
        if ($rowErrors) { $errors[] = ['code' => $code, 'input_code' => $inputCode, 'error' => implode('; ', array_values(array_unique($rowErrors)))]; continue; }
        $valid[] = ['paper_id' => (int)$paper['id'], 'code' => $code, 'input_code' => $inputCode, 'score_1' => $s1, 'score_2' => $s2, 'total_score' => $total];
    }
    return ['valid' => $valid, 'errors' => $errors];
}

function match_scores_if_complete(PDO $pdo, int $periodId, int $subjectId): bool {
    $pdo->beginTransaction();
    try {
        $subject = exam_subject_context($pdo, $periodId, $subjectId);
        // UC02 bước 12: chỉ ghép phách khi TOÀN BỘ bài thi của môn đã có điểm, nghĩa là:
        // (1) mọi thí sinh được xếp phòng trong kỳ đều đã có bài thi môn này (mọi phòng đã lập danh sách),
        // (2) mọi bài thi đã được điểm danh (không còn bài chưa có trạng thái dự thi),
        // (3) mọi bài có mặt/bị trừ điểm đã có điểm (kiểm tra bên dưới).
        // Tránh ghép sớm khi mới xong một vài phòng, làm lộ danh tính trong lúc các phòng khác còn chấm.
        $missing = $pdo->prepare('SELECT COUNT(*) FROM room_assignments ra
                                  LEFT JOIN exam_papers ep ON ep.admission_period_id=ra.admission_period_id
                                       AND ep.candidate_id=ra.candidate_id AND ep.exam_subject_id=:s
                                  WHERE ra.admission_period_id=:p AND ep.id IS NULL');
        $missing->execute(['p' => $periodId, 's' => $subjectId]);
        if ((int)$missing->fetchColumn() > 0) { $pdo->commit(); return false; }
        $pending = $pdo->prepare('SELECT COUNT(*) FROM exam_papers WHERE admission_period_id=:p AND exam_subject_id=:s AND attendance_status IS NULL');
        $pending->execute(['p' => $periodId, 's' => $subjectId]);
        if ((int)$pending->fetchColumn() > 0) { $pdo->commit(); return false; }
        $q = $pdo->prepare('SELECT p.id,p.candidate_id FROM exam_papers p
                            WHERE p.admission_period_id=:p AND p.exam_subject_id=:s AND p.attendance_status IN ("present","present_penalty") FOR UPDATE');
        $q->execute(['p' => $periodId, 's' => $subjectId]);
        $papers = $q->fetchAll();
        if (!$papers) { $pdo->commit(); return false; }
        $check = $pdo->prepare('SELECT COUNT(*) FROM scores WHERE exam_paper_id=:id');
        $ids = [];
        foreach ($papers as $paper) { $check->execute(['id' => (int)$paper['id']]); if ((int)$check->fetchColumn() !== 1) { $pdo->commit(); return false; } $ids[] = (int)$paper['id']; }
        $in = implode(',', array_fill(0, count($ids), '?'));
        $u = $pdo->prepare('UPDATE exam_papers SET paper_status="matched" WHERE admission_period_id=? AND exam_subject_id=? AND id IN (' . $in . ')');
        $u->execute(array_merge([$periodId, $subjectId], $ids));
        $pdo->commit();
        return true;
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}

/** Kiểm tra lại dữ liệu điểm khi lưu, không chỉ tin kết quả xem trước. */
function save_scores(PDO $pdo, int $userId, int $periodId, int $subjectId, array $valid): void {
    if ($userId < 1) throw new InvalidArgumentException('Người nhập điểm không hợp lệ.');
    $pdo->beginTransaction();
    try {
        grading_editable($pdo,$periodId,$subjectId,'scores');
        $subject = exam_subject_context($pdo, $periodId, $subjectId);
        $input=[];foreach($valid as $row)$input[(string)$row['code']]=['score_1'=>$row['score_1'] ?? '', 'score_2'=>$row['score_2'] ?? '', 'total_score'=>$row['total_score'] ?? ''];
        $fresh=validate_score_rows($pdo,$periodId,$subjectId,$input);$validated=[];foreach($fresh['valid'] as $r)$validated[(string)$r['code']]=$r;
        if($fresh['errors'] || count($validated)!==count($valid))throw new InvalidArgumentException('Điểm không hợp lệ hoặc dữ liệu đã thay đổi.');
        $paperQ = $pdo->prepare('SELECT id,anonymous_code,paper_status,attendance_status FROM exam_papers WHERE id=:id AND admission_period_id=:p AND exam_subject_id=:s FOR UPDATE');
        $insert = $pdo->prepare('INSERT INTO scores(exam_paper_id,anonymous_code,score_1,score_2,total_score,entered_by) VALUES(:paper,:code,:s1,:s2,:total,:user)');
        $update = $pdo->prepare('UPDATE exam_papers SET paper_status="scored" WHERE id=:id AND admission_period_id=:p AND exam_subject_id=:s AND paper_status="coded"');
        foreach ($valid as $row) {
            $paperQ->execute(['id' => (int)$row['paper_id'], 'p' => $periodId, 's' => $subjectId]);
            $paper = $paperQ->fetch();
            if (!$paper || $paper['paper_status'] !== 'coded' || $paper['attendance_status'] === 'absent' || (string)$paper['anonymous_code'] !== (string)$row['code']) {
                throw new InvalidArgumentException('Bài thi không thuộc đúng kỳ/môn hoặc đã thay đổi trạng thái.');
            }
            if(!isset($validated[(string)$row['code']]) || (int)$validated[(string)$row['code']]['paper_id']!==(int)$row['paper_id'])throw new InvalidArgumentException('Điểm không hợp lệ hoặc dữ liệu đã thay đổi.');
            council_score_assignment($pdo,(int)$paper['id'],$userId);
            if(period_configuration($pdo,$periodId)){$g=$pdo->prepare('SELECT 1 FROM exam_paper_grader_assignments WHERE exam_paper_id=?');$g->execute([$paper['id']]);if(!$g->fetchColumn())throw new RuntimeException('Chưa phân công người chấm ban đầu.');}
            $insert->execute(['paper' => (int)$row['paper_id'], 'code' => (string)$row['code'], 's1' => $row['score_1'], 's2' => $row['score_2'], 'total' => (float)$row['total_score'], 'user' => $userId]);
            $update->execute(['id' => (int)$row['paper_id'], 'p' => $periodId, 's' => $subjectId]);
            if ($update->rowCount() !== 1) throw new InvalidArgumentException('Bài thi không còn ở trạng thái cho phép nhập điểm.');
        }
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
    match_scores_if_complete($pdo, $periodId, $subjectId);
}

function correct_entered_score(PDO $pdo, int $userId, int $periodId, int $subjectId, int $scoreId, string $total, string $previous, string $reason): void {
    require_permission('score.enter');
    if ($userId < 1 || $userId !== (int)auth_user()['id']) throw new InvalidArgumentException('Người sửa điểm không hợp lệ.');
    $reason = trim($reason);
    if ($reason === '' || mb_strlen($reason) > 500) throw new InvalidArgumentException('Nhập lý do sửa điểm (tối đa 500 ký tự).');
    $pdo->beginTransaction();
    try {
        grading_editable($pdo, $periodId, $subjectId, 'scores');
        if (grading_state($pdo, $periodId)) throw new RuntimeException('Điểm đã được rà soát và khóa.');
        $q = $pdo->prepare('SELECT sc.*,p.anonymous_code AS paper_code FROM scores sc JOIN exam_papers p ON p.id=sc.exam_paper_id WHERE sc.id=? AND sc.entered_by=? AND p.admission_period_id=? AND p.exam_subject_id=? FOR UPDATE');
        $q->execute([$scoreId, $userId, $periodId, $subjectId]);
        $old = $q->fetch();
        if (!$old) throw new InvalidArgumentException('Không tìm thấy điểm do bạn nhập trong môn thi này.');
        if (!is_numeric($previous) || abs((float)$old['total_score'] - (float)$previous) > 0.00001) throw new RuntimeException('Điểm đã thay đổi. Tải lại trang trước khi sửa.');
        council_score_assignment($pdo, (int)$old['exam_paper_id'], $userId);
        $check = validate_score_rows($pdo, $periodId, $subjectId, [(string)$old['paper_code'] => ['total_score' => $total]], true);
        if ($check['errors']) throw new InvalidArgumentException($check['errors'][0]['error']);
        if (count($check['valid']) !== 1) throw new InvalidArgumentException('Chưa nhập điểm mới.');
        $row = $check['valid'][0];
        $pdo->prepare('UPDATE scores SET score_1=?,score_2=?,total_score=? WHERE id=?')->execute([$row['score_1'], $row['score_2'], $row['total_score'], $scoreId]);
        period_event($pdo, $periodId, $userId, 'score_correction', ['score_id'=>$scoreId, 'subject_id'=>$subjectId, 'anonymous_code'=>$old['paper_code'], 'old'=>['score_1'=>$old['score_1'], 'score_2'=>$old['score_2'], 'total_score'=>$old['total_score']], 'new'=>$row['total_score'], 'reason'=>$reason]);
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}

function create_score_import_batch(PDO $pdo, int $userId, int $periodId, int $subjectId, string $fileName, array $parsedRows): int {
    if (!$parsedRows) throw new InvalidArgumentException('File không có dữ liệu.');
    // Chấp nhận tiêu đề tiếng Việt của file mẫu/file lỗi; cột "Dòng", "Lỗi" của file lỗi được bỏ qua khi tải lại (UC02 luồng 9.1).
    $aliases = ['số phách' => 'anonymous_code', 'so phach' => 'anonymous_code', 'tổng điểm' => 'total_score', 'tong diem' => 'total_score',
                'điểm' => 'total_score', 'điểm thành phần 1' => 'score_1', 'điểm thành phần 2' => 'score_2',
                'dòng' => '_ignore_row', 'row' => '_ignore_row', 'lỗi' => '_ignore_error', 'error' => '_ignore_error'];
    $headers = array_map(static function ($h) use ($aliases): string {
        $k = mb_strtolower(excel_normalize_header((string)$h), 'UTF-8');
        return $aliases[$k] ?? $k;
    }, $parsedRows[0]);
    while ($headers && end($headers) === '') array_pop($headers);
    $allowedHeaders = ['anonymous_code', 'score_1', 'score_2', 'total_score', '_ignore_row', '_ignore_error'];
    if (count($headers) !== count(array_unique($headers))) throw new InvalidArgumentException('File có tên cột bị trùng.');
    foreach ($headers as $h) if (!in_array($h, $allowedHeaders, true)) throw new InvalidArgumentException('File có cột không đúng mẫu: "' . $h . '". Hãy dùng file mẫu.');
    if (!in_array('anonymous_code', $headers, true)) throw new InvalidArgumentException('File thiếu cột Số phách (anonymous_code). Hãy dùng file mẫu.');
    if (!in_array('total_score', $headers, true) && !in_array('score_1', $headers, true)) throw new InvalidArgumentException('File thiếu cột Tổng điểm (total_score). Hãy dùng file mẫu.');
    $idx = array_flip($headers);
    $rowMeta = [];
    foreach (array_slice($parsedRows, 1) as $n => $row) {
        $line = $n + 2;
        while (count($row) > count($headers) && trim((string)end($row)) === '') array_pop($row);
        if (!array_filter($row, static fn($v) => trim((string)$v) !== '')) continue; // bỏ qua dòng trống hoàn toàn (thường ở cuối file)
        if (count($row) > count($headers)) throw new InvalidArgumentException('Dòng ' . $line . ' có số cột nhiều hơn file mẫu.');
        $value = [];
        if (isset($idx['score_1'])) $value['score_1'] = $row[$idx['score_1']] ?? '';
        if (isset($idx['score_2'])) $value['score_2'] = $row[$idx['score_2']] ?? '';
        if (isset($idx['total_score'])) $value['total_score'] = $row[$idx['total_score']] ?? '';
        $rowMeta[] = ['line' => $line, 'code' => trim((string)($row[$idx['anonymous_code']] ?? '')), 'value' => $value];
    }
    $input=[];foreach($rowMeta as $m)if($m['code']!=='' && !array_key_exists($m['code'],$input))$input[$m['code']]=$m['value'];
    $all=validate_score_rows($pdo,$periodId,$subjectId,$input);$validByCode=[];$errorByCode=[];$resolved=[];foreach($all['valid'] as $r){$validByCode[$r['input_code'] ?? $r['code']]=$r;$resolved[$r['input_code'] ?? $r['code']]=$r['code'];}foreach($all['errors'] as $r){$errorByCode[$r['input_code'] ?? $r['code']]=$r['error'];$resolved[$r['input_code'] ?? $r['code']]=$r['code'];}
    $validRows = []; $errors = []; $seenCodes = [];
    foreach ($rowMeta as $meta) {
        $code = $meta['code'];
        if ($code === '') { $errors[$meta['line']] = 'Số phách không được để trống.'; continue; }
        if (isset($seenCodes[$code])) { $errors[$meta['line']] = 'Số phách bị trùng trong cùng file.'; continue; }
        $seenCodes[$code] = true;
        if(isset($validByCode[$code]))$validRows[$meta['line']]=$validByCode[$code];
        else $errors[$meta['line']]=$errorByCode[$code] ?? 'Chưa nhập điểm.';
    }

    $pdo->beginTransaction();
    try {
        grading_editable($pdo,$periodId,$subjectId,'scores');
        $b = $pdo->prepare('INSERT INTO exam_score_import_batches(user_id,admission_period_id,exam_subject_id,file_name,valid_rows,invalid_rows,status) VALUES(:u,:p,:s,:f,0,0,"previewed")');
        $b->execute(['u' => $userId, 'p' => $periodId, 's' => $subjectId, 'f' => basename($fileName)]);
        $batchId = (int)$pdo->lastInsertId();
        $ins = $pdo->prepare('INSERT INTO exam_score_import_rows(batch_id,`row_number`,anonymous_code,score_1,score_2,total_score,error_message,is_valid) VALUES(:b,:n,:c,:s1,:s2,:t,:e,:v)');
        foreach ($rowMeta as $meta) {
            $line = $meta['line']; $v = $validRows[$line] ?? null; $err = $errors[$line] ?? null;
            $ins->execute(['b' => $batchId, 'n' => $line, 'c' => ($resolved[$meta['code']] ?? $meta['code']) ?: null, 's1' => $v['score_1'] ?? null, 's2' => $v['score_2'] ?? null, 't' => $v['total_score'] ?? null, 'e' => $err, 'v' => $v ? 1 : 0]);
        }
        $u = $pdo->prepare('UPDATE exam_score_import_batches SET valid_rows=:v,invalid_rows=:e WHERE id=:id');
        $u->execute(['v' => count($validRows), 'e' => count($errors), 'id' => $batchId]);
        $pdo->commit();
        return $batchId;
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}

function save_score_import_batch(PDO $pdo, int $batchId, int $userId): void {
    $pdo->beginTransaction();
    try {
        $b = $pdo->prepare('SELECT * FROM exam_score_import_batches WHERE id=:id AND user_id=:u AND status="previewed" FOR UPDATE');
        $b->execute(['id' => $batchId, 'u' => $userId]); $batch = $b->fetch();
        if (!$batch) throw new InvalidArgumentException('Batch nhập điểm không tồn tại hoặc đã được xử lý.');
        grading_editable($pdo,(int)$batch['admission_period_id'],(int)$batch['exam_subject_id'],'scores');
        $rows = $pdo->prepare('SELECT * FROM exam_score_import_rows WHERE batch_id=:b AND is_valid=1 ORDER BY `row_number`');
        $rows->execute(['b' => $batchId]); $valid = [];
        foreach ($rows as $r) $valid[] = ['paper_id' => null, 'code' => $r['anonymous_code'], 'score_1' => $r['score_1'] !== null ? (float)$r['score_1'] : null, 'score_2' => $r['score_2'] !== null ? (float)$r['score_2'] : null, 'total_score' => (float)$r['total_score']];
        if (!$valid) throw new InvalidArgumentException('Không có dữ liệu hợp lệ để lưu.');
        $lookup = $pdo->prepare('SELECT p.id,p.paper_status,p.admission_period_id,p.exam_subject_id FROM exam_papers p WHERE p.anonymous_code=:c AND p.admission_period_id=:p AND p.exam_subject_id=:s FOR UPDATE');
        foreach ($valid as &$row) { $lookup->execute(['c' => $row['code'], 'p' => $batch['admission_period_id'], 's' => $batch['exam_subject_id']]); $p = $lookup->fetch(); if (!$p || $p['paper_status'] !== 'coded') throw new InvalidArgumentException('Dữ liệu preview đã thay đổi, vui lòng tải lại file.'); $row['paper_id'] = (int)$p['id']; }
        unset($row);
        $input=[];foreach($valid as $row)$input[$row['code']]=['score_1'=>$row['score_1'] ?? '', 'score_2'=>$row['score_2'] ?? '', 'total_score'=>$row['total_score']];
        $check=validate_score_rows($pdo,(int)$batch['admission_period_id'],(int)$batch['exam_subject_id'],$input);if($check['errors'] || count($check['valid'])!==count($valid))throw new RuntimeException('Dữ liệu preview đã thay đổi; kiểm tra lại điểm danh và điểm.');
        if(period_configuration($pdo,(int)$batch['admission_period_id'])){$g=$pdo->prepare('SELECT 1 FROM exam_paper_grader_assignments WHERE exam_paper_id=?');foreach($valid as $row){council_score_assignment($pdo,(int)$row['paper_id'],$userId);$g->execute([$row['paper_id']]);if(!$g->fetchColumn())throw new RuntimeException('Chưa phân công người chấm ban đầu.');}}
        $insert = $pdo->prepare('INSERT INTO scores(exam_paper_id,anonymous_code,score_1,score_2,total_score,entered_by) VALUES(:p,:c,:s1,:s2,:t,:u)');
        $update = $pdo->prepare('UPDATE exam_papers SET paper_status="scored" WHERE id=:id AND paper_status="coded"');
        foreach ($valid as $row) { $insert->execute(['p' => $row['paper_id'], 'c' => $row['code'], 's1' => $row['score_1'], 's2' => $row['score_2'], 't' => $row['total_score'], 'u' => $userId]); $update->execute(['id' => $row['paper_id']]); if ($update->rowCount() !== 1) throw new InvalidArgumentException('Trạng thái bài thi đã thay đổi.'); }
        $u = $pdo->prepare('UPDATE exam_score_import_batches SET status="saved" WHERE id=:id'); $u->execute(['id' => $batchId]);
        $pdo->commit();
        match_scores_if_complete($pdo, (int)$batch['admission_period_id'], (int)$batch['exam_subject_id']);
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}
