<?php
/**
 * FR/UC: UC31–33 — Quản lý hồ sơ thí sinh.
 * Vai trò: Quản trị có quyền; thí sinh xem hồ sơ của mình.
 * Mô tả: Phục vụ thao tác quản lý hồ sơ thí sinh.
 * Luồng: Chọn hồ sơ -> kiểm tra thông tin -> lưu hoặc hiển thị.
 * Dữ liệu: candidates, users, schools.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require __DIR__.'/../views/candidate/portal.php';
