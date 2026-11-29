<?php
/**
 * FR/UC: UC03 — Cập nhật phúc khảo.
 * Vai trò: appeal.manage hoặc giáo viên được phân công.
 * Mô tả: Phục vụ thao tác cập nhật phúc khảo.
 * Luồng: Chọn đơn -> kiểm tra hạn và phân công -> xử lý hoặc xem trạng thái.
 * Dữ liệu: appeal_requests, appeal_results, score_change_logs, appeal_grader_assignments.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

$appealMode='assign';
require __DIR__.'/update_result.php';
