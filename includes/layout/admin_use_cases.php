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
        if(!$period && (str_contains($requestPath,'/admission/manage.php') || str_contains($requestPath,'/admission/period_')))$period=(int)($_POST['id'] ?? $_GET['id'] ?? 0);
        if(!$period)$period=(int)db()->query('SELECT MAX(id) FROM admission_periods')->fetchColumn();
        // Các trang con được tô sáng theo trang cha trong menu.
        foreach(['/admission/period_deadlines.php'=>'/admission/manage.php','/admission/period_sources.php'=>'/admission/manage.php','/exam/organization_release.php'=>'/exam/organization_number.php'] as $alias=>$canonical){
            if(str_ends_with($requestPath,$alias)){$requestPath=$canonical;break;}
        }
        // Mỗi mục: [tên, đường dẫn, quyền] hoặc nhóm [tên, [các mục con]].
        $build=static function(array $definitions,bool $withPeriod) use ($requestPath,$period):array{
            $make=static function(array $entry) use ($requestPath,$period,$withPeriod):?array{
                [$name,$path,$permission]=$entry;
                if(!auth_has_permission($permission))return null;
                $params=($withPeriod && $period && $path!=='/admission/create.php')?['period_id'=>$period]:[];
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
                ['Danh sách kỳ','/admission/index.php','admission.manage'],
                ['Thiết lập kế hoạch tuyển sinh','/admission/manage.php','admission.manage'],
                ['Thiết lập chỉ tiêu','/quotas/index.php','admission.manage'],
                ['Công bố / đóng kỳ','/admission/period_status.php','admission.manage'],
            ]],
            ['Tổ chức thi',[
                ['Thiết lập lịch thi (môn thi)','/exam/organization_schedule.php','exam.manage'],
                ['Quản lý điểm thi','/exam/sites.php','exam.manage'],
                ['Phân bổ thí sinh vào điểm thi','/exam/allocate.php','exam.allocate'],
                ['Cấp SBD và phát hành phiếu dự thi','/exam/organization_number.php','exam.manage'],
            ]],
            ['Chạy xét tuyển','/admission/calculate.php','admission.manage'],
        ],true);
        if($examItems)$groups[]=['title'=>'KỲ THI','items'=>$examItems];

        $functionItems=$build([
            ['Quản lý',[
                ['Quản lý danh sách trường','/schools/index.php','school.manage'],
                ['Quản lý cán bộ giáo viên','/staff/index.php','staff.manage'],
            ]],
            ['Thành lập hội đồng','/councils/index.php','council.manage'],
            ['Công bố',[
                ['Công bố kết quả thi','/publication/exam.php','publication.manage'],
                ['Công bố kết quả tuyển sinh','/publication/admission.php','publication.manage'],
            ]],
            ['Xem thống kê','/statistics/index.php','statistics.view'],
        ],false);
        $groups[]=['title'=>'CHỨC NĂNG','items'=>$functionItems];
        return $groups;
    }

    $items=[];
    foreach(role_navigation() as [$label,$path])$items[]=['title'=>$label,'url'=>url($path),'active'=>str_contains($_SERVER['REQUEST_URI'] ?? '',$path)];
    $groups[]=['title'=>'CHỨC NĂNG','items'=>$items];
    return $groups;
}