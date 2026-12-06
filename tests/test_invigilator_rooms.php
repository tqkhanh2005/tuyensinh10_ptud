<?php
declare(strict_types=1);

require_once __DIR__ . '/../ky-thi/services/exam_service.php';

// Isolated database: never changes the application's data.
$pdo = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC]);
$pdo->exec('CREATE TABLE exam_sites (id INTEGER, admission_period_id INTEGER, status TEXT);
CREATE TABLE exam_rooms (id INTEGER, exam_site_id INTEGER, name TEXT, room_code TEXT);
CREATE TABLE room_assignments (exam_room_id INTEGER, admission_period_id INTEGER);
CREATE TABLE exam_subjects (id INTEGER, admission_period_id INTEGER, name TEXT, exam_date TEXT, start_time TEXT, end_time TEXT);
CREATE TABLE staff (id INTEGER, full_name TEXT);
CREATE TABLE exam_invigilator_assignments (id INTEGER, exam_room_id INTEGER, exam_subject_id INTEGER, staff_id INTEGER, position TEXT, status TEXT);
INSERT INTO exam_sites VALUES (1,1,"ready"),(2,1,"ready");
INSERT INTO exam_rooms VALUES (11,1,"Phòng 1","01"),(12,1,"Phòng 2","02"),(21,2,"Phòng khác","01");
INSERT INTO exam_subjects VALUES (1,1,"Toán","2027-06-01","08:00","10:00");
INSERT INTO staff VALUES (1,"A"),(2,"B"),(3,"C"),(4,"D");');

function check_rooms(bool $condition, string $message): void {
    if (!$condition) throw new RuntimeException($message);
    echo "PASS: $message\n";
}

$overview = invigilator_site_overview($pdo, 1, 1)[1];
check_rooms(array_keys($overview['rooms']) === [11, 12], 'Both empty rooms appear; rooms from other sites are excluded');
check_rooms($overview['needed'] === 2 && count($overview['missing']) === 4, 'Both rooms require two invigilators');
check_rooms(!invigilator_refresh_site_status($pdo, 1, 1), 'Empty unassigned rooms do not mark the site complete');
$pdo->exec('INSERT INTO exam_invigilator_assignments VALUES (1,11,1,1,"invigilator_1","assigned"),(2,11,1,2,"invigilator_2","assigned")');
check_rooms(!invigilator_refresh_site_status($pdo, 1, 1), 'One assigned room is insufficient for a two-room site');
$pdo->exec('INSERT INTO exam_invigilator_assignments VALUES (3,12,1,3,"invigilator_1","assigned"),(4,12,1,4,"invigilator_2","assigned")');
check_rooms(invigilator_site_overview($pdo, 1, 1)[1]['complete'] && invigilator_refresh_site_status($pdo, 1, 1), 'Overview and site status agree when both rooms are assigned');
$pdo->exec('INSERT INTO room_assignments VALUES (11,1)');
check_rooms(count(invigilator_site_overview($pdo, 1, 1)[1]['rooms']) === 2, 'Rooms remain visible when only one has candidates');
check_rooms(!invigilator_refresh_site_status($pdo, 3, 1), 'A site without rooms is not complete');
