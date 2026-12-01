<?php
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

/**
 * FR/UC: UC12 — Đăng xuất.
 * Vai trò: Người dùng đang có phiên.
 * Mô tả: Phục vụ thao tác đăng xuất.
 * Luồng: Nhập thông tin -> kiểm tra tài khoản -> thông báo kết quả.
 * Dữ liệu: Phiên đăng nhập; không ghi bảng nghiệp vụ.
 */
require_once __DIR__.'/../includes/core/config.php';
require_once __DIR__.'/../includes/core/auth.php';
auth_logout();
header('Location: '.url('/tai-khoan/login'));
exit;
