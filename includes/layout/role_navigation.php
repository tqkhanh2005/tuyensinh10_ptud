<?php
declare(strict_types=1);
require_once __DIR__.'/../core/auth.php';

function role_navigation(): array
{
    $staff=['Quản lý cán bộ giáo viên','/can-bo/index.php'];
    $items=[
        'so_gdtd'=>[['Quản lý danh sách trường','/truong/danh-sach.php'],['Đặt chỉ tiêu tuyển sinh','/chi-tieu/index.php'],['Thành lập hội đồng','/hoi-dong/index.php'],['Phân bổ thí sinh vào điểm thi','/ky-thi/allocate.php'],['Công bố kết quả thi','/cong-bo/exam.php'],['Công bố kết quả tuyển sinh','/cong-bo/admission.php'],['Xem thống kê','/thong-ke/index.php'],$staff],
        'teacher_thcs'=>[['Quản lý thí sinh của trường','/thi-sinh/index.php'],$staff,['Duyệt yêu cầu chỉnh sửa hồ sơ','/dieu-chinh/index.php']],
        'teacher_thpt'=>[['Học sinh trúng tuyển của trường','/giao-vien/admitted.php'],$staff],
        'candidate'=>[['Đăng ký nguyện vọng','/nguyen-vong/index.php'],['Xem thư dự thi','/ky-thi/card.php'],['Xem kết quả thi','/ket-qua/exam.php'],['Xem kết quả tuyển sinh','/tuyen-sinh/results.php'],['Xem chỉ tiêu','/chi-tieu/public.php'],['Gửi yêu cầu chỉnh sửa','/dieu-chinh/create.php'],['Theo dõi phúc khảo','/phuc-khao/track.php']],
        'council_chair'=>[['Tạo phòng thi','/ky-thi/rooms.php'],['Sắp xếp thí sinh vào phòng thi','/ky-thi/rooms_assign.php'],['Phân công cán bộ/giáo viên','/ky-thi/organization_invigilators.php']],
        'paper_officer'=>[['Quản lý phách','/ky-thi/papers.php']],
        'score_officer'=>[['Nhập điểm','/ky-thi/scores.php']],
        'appeal_officer'=>[['Cập nhật kết quả đã phúc khảo','/phuc-khao/update_result.php']],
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