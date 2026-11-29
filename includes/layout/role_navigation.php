<?php
declare(strict_types=1);
require_once __DIR__.'/../core/auth.php';

function role_navigation(): array
{
    $staff=['Quản lý cán bộ giáo viên','/staff/index.php'];
    $items=[
        'so_gdtd'=>[['Quản lý danh sách trường','/schools/index.php'],['Đặt chỉ tiêu tuyển sinh','/quotas/index.php'],['Thành lập hội đồng','/councils/index.php'],['Phân bổ thí sinh vào điểm thi','/exam/allocate.php'],['Công bố kết quả thi','/publication/exam.php'],['Công bố kết quả tuyển sinh','/publication/admission.php'],['Xem thống kê','/statistics/index.php'],$staff],
        'teacher_thcs'=>[['Quản lý thí sinh của trường','/candidates/index.php'],$staff,['Duyệt yêu cầu chỉnh sửa hồ sơ','/adjustments/index.php']],
        'teacher_thpt'=>[['Học sinh trúng tuyển của trường','/teacher/admitted.php'],$staff],
        'candidate'=>[['Đăng ký nguyện vọng','/aspirations/index.php'],['Xem thư dự thi','/exam/card.php'],['Xem kết quả thi','/results/exam.php'],['Xem kết quả tuyển sinh','/admission/results.php'],['Xem chỉ tiêu','/quotas/public.php'],['Gửi yêu cầu chỉnh sửa','/adjustments/create.php'],['Theo dõi phúc khảo','/appeals/track.php']],
        'council_chair'=>[['Tạo phòng thi','/exam/rooms.php'],['Sắp xếp thí sinh vào phòng thi','/exam/rooms_assign.php'],['Phân công cán bộ/giáo viên','/exam/organization_invigilators.php']],
        'paper_officer'=>[['Quản lý phách','/exam/papers.php']],
        'score_officer'=>[['Nhập điểm','/exam/scores.php']],
        'appeal_officer'=>[['Cập nhật kết quả đã phúc khảo','/appeals/update_result.php']],
    ][auth_actor()] ?? [];
    return $items;
}

function role_dashboard(): void
{
    require_once __DIR__.'/workflow_layout.php';
    $title=role_policy()[auth_actor()]['label'];
    workflow_layout_start($title,'dashboard');
    echo '<h1 class="h3">'.e($title).'</h1><div class="row g-3">';
    foreach(role_navigation() as [$label,$route])echo '<div class="col-md-6"><a class="card p-4 h-100 text-decoration-none" href="'.e(url($route)).'">'.e($label).'</a></div>';
    echo '</div>';
    workflow_layout_end();
}