<?php
/**
 * FR/UC: UC08 — Thành lập hội đồng coi thi.
 * Vai trò: council.manage.
 * Mô tả: Phục vụ thao tác thành lập hội đồng coi thi.
 * Luồng: Chọn kỳ và loại -> chọn thành viên -> kiểm tra và lưu.
 * Dữ liệu: councils, council_members, exam_sites.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

$councilType='invigilation';
require __DIR__.'/create.php';
