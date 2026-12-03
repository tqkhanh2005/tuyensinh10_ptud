<?php
/**
 * FR/UC: UC33 — Ngừng hoạt động thí sinh.
 * Vai trò: candidate.delete.
 * Mô tả: Phục vụ thao tác ngừng hoạt động thí sinh.
 * Luồng: Chọn hồ sơ -> kiểm tra thông tin -> lưu hoặc hiển thị.
 * Dữ liệu: candidates, users và các phụ thuộc.
 */

declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);


require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/services/candidate_service.php';

require_permission('candidate.delete');

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    exit('Method Not Allowed');
}

require_csrf();
$id = filter_input(INPUT_POST, 'id', FILTER_VALIDATE_INT);
if (!$id || $id <= 0) {
    header('Location: ' . url('/thi-sinh/index.php?delete_error=1'));
    exit;
}

try {
    candidate_deactivate((int) $id);
    header('Location: ' . url('/thi-sinh/index.php?deleted=1'));
    exit;
} catch (RuntimeException $e) {
    error_log('Candidate delete rejected: ' . $e->getMessage());
    $_SESSION['candidate_delete_error'] = $e->getMessage();
    header('Location: ' . url('/thi-sinh/index.php?delete_error=1'));
    exit;
} catch (Throwable $e) {
    error_log('Candidate delete error: ' . $e->getMessage());
    header('Location: ' . url('/thi-sinh/index.php?delete_error=1'));
    exit;
}
