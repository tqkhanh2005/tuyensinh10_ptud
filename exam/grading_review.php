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

require_once __DIR__.'/../includes/core/auth.php';
require_permission('publication.manage');
if($_SERVER['REQUEST_METHOD']==='POST'){
    http_response_code(410);
    exit('Đã bỏ bước rà soát riêng. Điểm được chốt khi công bố điểm thi.');
}
header('Location: '.url('/publication/exam.php?period_id='.(int)($_GET['period_id'] ?? 0)));
exit;
