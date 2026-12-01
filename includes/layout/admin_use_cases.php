<?php
declare(strict_types=1);
require_once __DIR__.'/role_navigation.php';

/**
 * Menu bên trái của Sở GD&ĐT, gom theo nhóm để gọn:
 * - KỲ THI: Kế hoạch kỳ tuyển sinh, Tổ chức thi (gồm phân bổ thí sinh vào điểm thi), Chạy xét tuyển.
 * - CHỨC NĂNG: Quản lý (trường, cán bộ giáo viên), Thành lập hội đồng, Công bố (kết quả thi, kết quả tuyển sinh), Xem thống kê.
 * Quyền vẫn do require_route_role + auth_has_permission kiểm tra; menu chỉ hiển thị.
 */
function admin_use_case_groups(): array {
    $requestPath=(string)(parse_url($_SERVER['REQUEST_URI'] ?? $_SERVER['SCRIPT_NAME'] ?? '',PHP_URL_PATH) ?? '');
    $groups=[];

    if(auth_actor()==='so_gdtd'){
        // Kỳ đang xem: lấy từ period_id, hoặc id khi đang ở trang thiết lập kỳ, mặc định kỳ mới nhất.
        $period=(int)($_POST['period_id'] ?? $_GET['period_id'] ?? 0);
        if(!$period && (str_contains($requestPath,'/tuyen-sinh/manage.php') || str_contains($requestPath,'/tuyen-sinh/period_')))$period=(int)($_POST['id'] ?? $_GET['id'] ?? 0);
        if(!$period)$period=(int)db()->query('SELECT MAX(id) FROM admission_periods')->fetchColumn();
        // Các trang con được tô sáng theo trang cha trong menu.
        foreach(['/tuyen-sinh/period_deadlines.php'=>'/tuyen-sinh/manage.php','/tuyen-sinh/period_sources.php'=>'/tuyen-sinh/manage.php','/ky-thi/organization_release.php'=>'/ky-thi/organization_number.php'] as $alias=>$canonical){
            if(str_ends_with($requestPath,$alias)){$requestPath=$canonical;break;}
        }
        // Mỗi mục: [tên, đường dẫn, quyền] hoặc nhóm [tên, [các mục con]].
        $build=static function(array $definitions,bool $withPeriod) use ($requestPath,$period):array{
            $make=static function(array $entry) use ($requestPath,$period,$withPeriod):?array{
                [$name,$path,$permission]=$entry;
                if(!auth_has_permission($permission))return null;
                $params=($withPeriod && $period && $path!=='/tuyen-sinh/create.php')?['period_id'=>$period]:[];
                return ['title'=>$name,'url'=>url($path.($params?'?'.http_build_query($params):'')),'active'=>str_ends_with($requestPath,$path)];
            };
            $items=[];
            foreach($definitions as $definition){
                if(is_array($definition[1])){
                    $children=array_values(array_filter(array_map($make,$definition[1])));
                    if($children)$items[]=['title'=>$definition[0],'children'=>$children,'active'=>(bool)array_filter($children,static fn($c)=>$c['active'])];
                }elseif($item=$make($definition))$items[]=$item;
            }
            return $items;
        };
        $examItems=$build([
            ['Kế hoạch kỳ tuyển sinh',[
                ['Danh sách kỳ','/tuyen-sinh/index.php','admission.manage'],
                ['Thiết lập kế hoạch tuyển sinh','/tuyen-sinh/manage.php','admission.manage'],
                ['Thiết lập chỉ tiêu','/chi-tieu/index.php','admission.manage'],
                ['Công bố / đóng kỳ','/tuyen-sinh/period_status.php','admission.manage'],
            ]],
            ['Tổ chức thi',[
                ['Thiết lập lịch thi (môn thi)','/ky-thi/organization_schedule.php','exam.manage'],
                ['Quản lý điểm thi','/ky-thi/sites.php','exam.manage'],
                ['Phân bổ thí sinh vào điểm thi','/ky-thi/allocate.php','exam.allocate'],
                ['Cấp SBD và phát hành phiếu dự thi','/ky-thi/organization_number.php','exam.manage'],
            ]],
            ['Chạy xét tuyển','/tuyen-sinh/calculate.php','admission.manage'],
        ],true);
        if($examItems)$groups[]=['title'=>'KỲ THI','items'=>$examItems];

        $functionItems=$build([
            ['Quản lý',[
                ['Quản lý danh sách trường','/truong/danh-sach.php','school.manage'],
                ['Quản lý cán bộ giáo viên','/can-bo/index.php','staff.manage'],
            ]],
            ['Thành lập hội đồng','/hoi-dong/index.php','council.manage'],
            ['Công bố',[
                ['Công bố kết quả thi','/cong-bo/exam.php','publication.manage'],
                ['Công bố kết quả tuyển sinh','/cong-bo/admission.php','publication.manage'],
            ]],
            ['Xem thống kê','/thong-ke/index.php','statistics.view'],
        ],false);
        $groups[]=['title'=>'CHỨC NĂNG','items'=>$functionItems];
        return $groups;
    }

    $items=[];
    foreach(role_navigation() as [$label,$path])$items[]=['title'=>$label,'url'=>url($path),'active'=>str_contains($_SERVER['REQUEST_URI'] ?? '',$path)];
    $groups[]=['title'=>'CHỨC NĂNG','items'=>$items];
    return $groups;
}