<?php
declare(strict_types=1);

// Cho phép phát hành phiếu khi chưa hoàn tất điều kiện tổ chức thi để chạy thử.
if (!defined('ADMISSION_BYPASS_CARD_RELEASE_CHECKS')) {
    define('ADMISSION_BYPASS_CARD_RELEASE_CHECKS', true);
}

// Tạm bỏ giới hạn ngày/giờ tuyển sinh để kiểm thử. Đổi thành false để bật lại.
// Vẫn giữ kiểm tra cấu hình lịch, quyền, hồ sơ và trạng thái nghiệp vụ.
if (!defined('ADMISSION_BYPASS_TIME_LIMITS')) {
    define('ADMISSION_BYPASS_TIME_LIMITS', true);
}

// Tạm bỏ 4 kiểm tra đủ thời hạn và xác nhận đối chiếu khi công bố kỳ.
// Đổi thành false để khôi phục; không tự đánh dấu văn bản đã được đối chiếu.
if (!defined('ADMISSION_BYPASS_PERIOD_PUBLICATION_CHECKS')) {
    define('ADMISSION_BYPASS_PERIOD_PUBLICATION_CHECKS', true);
}
