<?php
/**
 * FR/UC: FR cổng công khai — Thông tin tuyển sinh TP.HCM.
 * Vai trò: Khách và người dùng theo quyền.
 * Mô tả: Phục vụ thao tác thông tin tuyển sinh tp.hcm.
 * Luồng: Mở cổng -> chọn thông tin -> xem dữ liệu hoặc trạng thái trống.
 * Dữ liệu: Dữ liệu TP.HCM và bản ghi đã công bố; không tự tạo dữ liệu khi trống.
 */
/**
 * Trang chủ Tuyển sinh Lớp 10 - TP.HCM
 */
require_once __DIR__ . '/includes/core/config.php';

$pageTitle = SITE_NAME;
$activePage = 'home';

require __DIR__ . '/includes/layout/header.php';
require __DIR__ . '/includes/layout/navbar.php';

// Các phân đoạn trang chủ theo bố cục rõ ràng:
// 1. Giới thiệu ngắn
require __DIR__ . '/views/home/hero.php';
// Bảng thông tin thí sinh (chỉ hiển thị khi thí sinh đăng nhập)
require __DIR__ . '/views/candidate/home_dashboard.php';
require __DIR__ . '/views/exam/allocation_tree.php';
// 2. Hướng dẫn thao tác
require __DIR__ . '/views/home/guides.php';
// 3. Chỉ tiêu tuyển sinh & Danh sách trường
require __DIR__ . '/views/home/targets.php';
require __DIR__ . '/views/home/schools.php';
require __DIR__ . '/views/home/video.php';

require __DIR__ . '/includes/layout/footer.php';
require __DIR__ . '/includes/layout/scripts.php';
require __DIR__ . '/views/home/home_scripts.php';
?>
</body>
</html>
