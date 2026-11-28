<?php
/**
 * FR/UC: UC20–21, UC25; FR kế hoạch kỳ — Kế hoạch và xét tuyển.
 * Vai trò: Người có quyền theo thao tác; thí sinh xem kết quả của mình.
 * Mô tả: Phục vụ thao tác kế hoạch và xét tuyển.
 * Luồng: Chọn kỳ -> kiểm tra điều kiện -> thực hiện bước và xem kết quả.
 * Dữ liệu: admission_periods, admission_period_configs, admission_runs, admission_results.
 */
declare(strict_types=1);
$periodStep='deadlines';
require __DIR__.'/manage.php';
