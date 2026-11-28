<?php
/**
 * FR/UC: UC09 — Thành lập hội đồng chấm thi.
 * Vai trò: council.manage.
 * Mô tả: Phục vụ thao tác thành lập hội đồng chấm thi.
 * Luồng: Chọn kỳ và loại -> chọn thành viên -> kiểm tra và lưu.
 * Dữ liệu: councils, council_members, council_subjects.
 */
declare(strict_types=1);
$councilType='grading';
require __DIR__.'/create.php';
