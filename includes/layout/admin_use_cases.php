<?php
declare(strict_types=1);
require_once __DIR__.'/role_navigation.php';

/**
 * Menu bên trái của Sở GD&ĐT.
 * - Nhóm "KỲ THI" (khôi phục theo bản cũ): Kế hoạch kỳ tuyển sinh + Tổ chức thi (lịch thi, điểm thi).
 * - Nhóm "CHỨC NĂNG": các chức năng theo ma trận use case hiện tại.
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
        $definitions=[
            ['Kế hoạch kỳ tuyển sinh',[
                ['Danh sách kỳ','/admission/index.php','admission.manage'],
                ['Thiết lập kế hoạch tuyển sinh','/admission/manage.php','admission.manage'],
                ['Thiết lập chỉ tiêu','/quotas/index.php','admission.manage'],
                ['Công bố / đóng kỳ','/admission/period_status.php','admission.manage'],
            ]],
            ['Tổ chức thi',[
                ['Thiết lập lịch thi (môn thi)','/exam/organization_schedule.php','exam.manage'],
                ['Quản lý điểm thi','/exam/sites.php','exam.manage'],
            ]],
        ];
        $items=[];
        foreach($definitions as [$label,$entries]){
            $children=[];
            foreach($entries as [$name,$path,$permission]){
                if(!auth_has_permission($permission))continue;
                $params=($period && $path!=='/admission/create.php')?['period_id'=>$period]:[];
                $children[]=['title'=>$name,'url'=>url($path.($params?'?'.http_build_query($params):'')),'active'=>str_ends_with($requestPath,$path)];
            }
            if($children)$items[]=['title'=>$label,'children'=>$children,'active'=>(bool)array_filter($children,static fn($c)=>$c['active'])];
        }
        if($items)$groups[]=['title'=>'KỲ THI','items'=>$items];
    }

    $items=[];
    foreach(role_navigation() as [$label,$path]){
        if(auth_actor()==='so_gdtd' && $path==='/quotas/index.php')continue; // đã có "Thiết lập chỉ tiêu" trong Kế hoạch kỳ tuyển sinh
        $items[]=['title'=>$label,'url'=>url($path),'active'=>str_contains($_SERVER['REQUEST_URI'] ?? '',$path)];
    }
    $groups[]=['title'=>'CHỨC NĂNG','items'=>$items];
    return $groups;
}