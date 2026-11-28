<?php
/**
 * FR/UC: UC11 — Thành lập hội đồng ra đề.
 * Vai trò: council.manage.
 * Mô tả: Phục vụ thao tác thành lập hội đồng ra đề.
 * Luồng: Chọn kỳ và loại -> chọn thành viên -> kiểm tra và lưu.
 * Dữ liệu: councils, council_members, council_subjects.
 */
declare(strict_types=1);
$councilType='question';
require __DIR__.'/create.php';
