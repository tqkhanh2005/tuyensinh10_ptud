<?php
/**
 * FR/UC: UC20–21, UC25; FR kế hoạch kỳ — Kế hoạch và xét tuyển.
 * Vai trò: Người có quyền theo thao tác; thí sinh xem kết quả của mình.
 * Mô tả: Phục vụ thao tác kế hoạch và xét tuyển.
 * Luồng: Chọn kỳ -> kiểm tra điều kiện -> thực hiện bước và xem kết quả.
 * Dữ liệu: admission_periods, admission_period_configs, admission_runs, admission_results.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../includes/core/auth.php';
require_permission('admission.manage');
if($_SERVER['REQUEST_METHOD']!=='GET'){http_response_code(405);header('Allow: GET');exit('Chức năng đối chiếu điểm cộng đã được bỏ.');}
$periodId=(int)($_GET['period_id'] ?? 0);
header('Location: '.url('/admission/calculate.php'.($periodId?'?period_id='.$periodId:'')));
exit;
