<?php
/**
 * FR/UC: UC21 — Xét tuyển mô phỏng.
 * Vai trò: admission.manage.
 * Mô tả: Phục vụ thao tác xét tuyển mô phỏng.
 * Luồng: Chọn kỳ -> kiểm tra điều kiện -> thực hiện bước và xem kết quả.
 * Dữ liệu: admission_runs, admission_results, admission_run_snapshots, admission_tie_resolutions.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

$selectionStep='review';
require __DIR__.'/calculate.php';
