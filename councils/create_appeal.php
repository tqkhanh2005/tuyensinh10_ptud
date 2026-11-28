<?php
/**
 * FR/UC: UC10 — Thành lập hội đồng phúc khảo.
 * Vai trò: council.manage.
 * Mô tả: Phục vụ thao tác thành lập hội đồng phúc khảo.
 * Luồng: Chọn kỳ và loại -> chọn thành viên -> kiểm tra và lưu.
 * Dữ liệu: councils, council_members, council_subjects.
 */
declare(strict_types=1);
$councilType='appeal';
require __DIR__.'/create.php';
