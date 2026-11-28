<?php
/**
 * FR/UC: UC29 — Đăng nhập.
 * Vai trò: Khách; tài khoản và vai trò còn hoạt động.
 * Mô tả: Phục vụ thao tác đăng nhập.
 * Luồng: Mở cổng -> chọn thông tin -> xem dữ liệu hoặc trạng thái trống.
 * Dữ liệu: users, roles, user_roles.
 */
/**
 * Login alias: forwards or includes auth/login.php
 */
require __DIR__ . '/auth/login.php';
