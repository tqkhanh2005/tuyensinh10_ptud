<?php
/**
 * FR/UC: UC02 — Nhập điểm.
 * Vai trò: score.enter.
 * Mô tả: Phục vụ thao tác nhập điểm.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: scores, exam_score_import_batches, exam_score_import_rows.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

$scoreMode='import';
require __DIR__.'/scores.php';
