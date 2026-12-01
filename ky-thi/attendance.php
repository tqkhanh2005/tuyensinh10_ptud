<?php
/**
 * FR/UC: UC01 — Quản lý phách.
 * Vai trò: paper.manage.
 * Mô tả: Phục vụ thao tác quản lý phách.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: exam_papers, scores.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

$paperTask='attendance';
require __DIR__.'/papers.php';
