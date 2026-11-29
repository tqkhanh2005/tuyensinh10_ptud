<?php
/**
 * FR/UC: FR giao diện dùng chung — Hiển thị bố cục và điều hướng.
 * Vai trò: Người xem trang theo quyền đã kiểm tra.
 * Mô tả: Cung cấp phần dùng chung cho hiển thị bố cục và điều hướng.
 * Luồng: Nhận trang và quyền -> dựng điều hướng -> hiển thị nội dung.
 * Dữ liệu: Dữ liệu do trang truyền vào; quyền từ tài khoản.
 */
declare(strict_types=1);

require_once __DIR__ . '/../core/auth.php';
require_once __DIR__ . '/../portal/portal_helper.php';

/** Sở GD&ĐT và 4 vai trò hội đồng dùng khung có sidebar chức năng (admin_layout). */
function workflow_uses_admin_shell(): bool
{
    return auth_is_admin() || in_array(auth_actor(), ['council_chair','paper_officer','score_officer','appeal_officer'], true);
}

/** Shared presentation for workflow pages. Each route retains its own permission checks. */
function workflow_layout_start(string $title, string $activePage = ''): void
{
    if (workflow_uses_admin_shell()) {
        require_once __DIR__ . '/admin_layout.php';
        admin_layout_start($title, $activePage);
    } elseif (auth_is_teacher()) {
        require_once __DIR__ . '/teacher_layout.php';
        teacher_layout_start($title, $activePage);
    } else {
        $pageTitle = $title . ' - ' . SITE_NAME;
        require __DIR__ . '/header.php';
        require __DIR__ . '/navbar.php';
        echo '<main class="container py-4 py-md-5" style="margin-top:5rem">';
    }
    echo '<div class="workflow-content">';
    require_once __DIR__.'/../admission/admission_period_configuration.php';
    $contextPeriod=(int)($_GET['period_id'] ?? $_POST['period_id'] ?? 0);
    $contextConfig=$contextPeriod>0 ? period_configuration(db(),$contextPeriod) : null;
    if($contextConfig && $contextConfig['settings']['mode']==='simulation') echo '<div class="alert alert-warning"><strong>MÔ PHỎNG</strong> — Dữ liệu trong kỳ này không phải kết quả hoặc thông báo tuyển sinh chính thức.</div>';
}

function workflow_layout_end(): void
{
    echo '</div>';
    if (workflow_uses_admin_shell()) {
        admin_layout_end();
    } elseif (auth_is_teacher()) {
        teacher_layout_end();
    } else {
        echo '</main>';
        require __DIR__ . '/footer.php';
        require __DIR__ . '/scripts.php';
        echo '</body></html>';
    }
}