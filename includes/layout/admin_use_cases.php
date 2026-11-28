<?php
/**
 * FR/UC: FR giao diện dùng chung — Hiển thị bố cục và điều hướng.
 * Vai trò: Người xem trang theo quyền đã kiểm tra.
 * Mô tả: Cung cấp phần dùng chung cho hiển thị bố cục và điều hướng.
 * Luồng: Nhận trang và quyền -> dựng điều hướng -> hiển thị nội dung.
 * Dữ liệu: Dữ liệu do trang truyền vào; quyền từ tài khoản.
 */
declare(strict_types=1);
// Menu use cases shared by all Sở GD&ĐT screens. Routes retain authorization.
function admin_use_case_groups(): array {
    $period=(int)($_POST['period_id'] ?? $_GET['period_id'] ?? 0);
    $requestPath=(string)(parse_url($_SERVER['REQUEST_URI'] ?? $_SERVER['SCRIPT_NAME'] ?? '',PHP_URL_PATH) ?? '');
    if(!$period && (str_contains($requestPath,'/admission/manage.php') || str_contains($requestPath,'/admission/period_')))$period=(int)($_POST['id'] ?? $_GET['id'] ?? 0);
    foreach(['/exam/attendance.php'=>'/exam/papers.php','/exam/scores_import.php'=>'/exam/scores.php','/appeals/import.php'=>'/appeals/update_result.php','/admission/period_deadlines.php'=>'/admission/manage.php','/admission/period_sources.php'=>'/admission/manage.php','/admission/selection_review.php'=>'/admission/calculate.php','/admission/selection_report.php'=>'/admission/calculate.php','/admission/selection_bonus.php'=>'/admission/calculate.php'] as $alias=>$canonical){if(str_ends_with($requestPath,$alias)){$requestPath=$canonical;break;}}
    $subject=(int)($_POST['subject_id'] ?? $_GET['subject_id'] ?? 0);
    if(str_ends_with($requestPath,'/exam/organization_release.php'))$requestPath='/exam/organization_number.php';
    foreach(['/exam/rooms.php'=>'/exam/room_directory.php','/exam/rooms_assign.php'=>'/exam/room_allocation.php','/exam/invigilators.php'=>'/exam/organization_invigilators.php'] as $detail=>$parent){
        if(str_ends_with($requestPath,$detail)){$requestPath=$parent;break;}
    }
    if(!$period)$period=(int)db()->query('SELECT MAX(id) FROM admission_periods')->fetchColumn();
    $definitions=[
    [
        'KỲ THI',
        [
            [
                'Kế hoạch kỳ tuyển sinh',
                [
                    [
                        'Danh sách kỳ',
                        '/admission/index.php',
                        'admission.manage'
                    ],
                    [
                        'Tạo kỳ tuyển sinh',
                        '/admission/create.php',
                        'admission.manage'
                    ],
                    [
                        'Thiết lập kế hoạch tuyển sinh',
                        '/admission/manage.php',
                        'admission.manage'
                    ],
                    [
                        'Thiết lập chỉ tiêu',
                        '/quotas/index.php',
                        'admission.manage'
                    ],
                    [
                        'Công bố / đóng kỳ',
                        '/admission/period_status.php',
                        'admission.manage'
                    ],
                    [
                        'Lịch sử thiết lập',
                        '/admission/period_history.php',
                        'admission.manage'
                    ]
                ]
            ],
            [
                'Tổ chức thi',
                [
                    [
                        'Thiết lập lịch thi',
                        '/exam/organization_schedule.php',
                        'exam.manage'
                    ],
                    [
                        'Quản lý điểm thi',
                        '/exam/sites.php',
                        'exam.manage'
                    ],
                    [
                        'Quản lý phòng thi',
                        '/exam/room_directory.php',
                        'exam.manage'
                    ],
                    [
                        'Phân bố thí sinh vào điểm thi',
                        '/exam/allocate.php',
                        'exam.allocate'
                    ],
                    [
                        'Xếp thí sinh vào phòng thi',
                        '/exam/room_allocation.php',
                        'exam.allocate'
                    ],
                    [
                        'Xếp điểm và phòng tự động',
                        '/exam/organization_allocate.php',
                        'exam.allocate'
                    ],
                    [
                        'Cấp SBD và phát hành phiếu',
                        '/exam/organization_number.php',
                        'exam.manage'
                    ],
                    [
                        'Phân công coi thi',
                        '/exam/organization_invigilators.php',
                        'exam.manage'
                    ],
                    [
                        'Danh sách xếp phòng',
                        '/exam/organization_roster.php',
                        'exam.manage'
                    ]
                ]
            ],
            [
                'Hội đồng thi',
                [
                    [
                        'Danh sách hội đồng',
                        '/councils/index.php',
                        'council.manage'
                    ],
                    [
                        'Thành lập hội đồng ra đề',
                        '/councils/create_question.php',
                        'council.manage'
                    ],
                    ['Thành lập hội đồng coi thi','/councils/create_invigilation.php','council.manage'],
                    ['Thành lập hội đồng chấm thi','/councils/create_grading.php','council.manage'],
                    ['Thành lập hội đồng phúc khảo','/councils/create_appeal.php','council.manage'
                    ]
                ]
            ],
            [
                'Chấm thi',
                [
                    [
                        'Điểm danh và đánh phách',
                        '/exam/papers.php',
                        'paper.manage'
                    ],
                    [
                        'Phân công người chấm',
                        '/exam/grading_assignments.php',
                        'council.manage'
                    ],
                    [
                        'Nhập điểm theo phách',
                        '/exam/scores.php',
                        'score.enter'
                    ],
                    [
                        'Công bố điểm thi',
                        '/publication/exam.php',
                        'publication.manage'
                    ]
                ]
            ],
            [
                'Phúc khảo',
                [
                    [
                        'Danh sách đơn',
                        '/appeals/requests.php',
                        'appeal.manage'
                    ],
                    [
                        'Phân công chấm phúc khảo',
                        '/appeals/assignments.php',
                        'council.manage'
                    ],
                    [
                        'Cập nhật kết quả phúc khảo',
                        '/appeals/update_result.php',
                        'appeal.manage'
                    ],
                ]
            ]
        ]
    ],
    [
        'XÉT TUYỂN',
        [
            [
                'Xét tuyển',
                [
                    [
                        'Quy tắc xét tuyển',
                        '/admission/rules.php',
                        'admission.manage'
                    ],
                    [
                        'Xét tuyển thí sinh',
                        '/admission/calculate.php',
                        'admission.manage'
                    ],
                    [
                        'Công bố kết quả',
                        '/publication/admission.php',
                        'publication.manage'
                    ]
                ]
            ],
            [
                'Nhập học và báo cáo',
                [
                    [
                        'Theo dõi nhập học',
                        '/admitted/index.php',
                        'admitted.view'
                    ],
                    [
                        'Thống kê - báo cáo',
                        '/statistics/index.php',
                        'statistics.view'
                    ],
                    [
                        'Nhật ký kỳ tuyển sinh',
                        '/admin/audit.php',
                        'admission.manage'
                    ]
                ]
            ]
        ]
    ]
];
    $groups=[];
    foreach($definitions as [$title,$menus]){
        $items=[];
        foreach($menus as [$label,$entries]){
            $children=[];
            foreach($entries as [$name,$path,$permission]){
                if(!auth_has_permission($permission))continue;
                $params=[];
                if($period && $path!=='/admission/create.php')$params['period_id']=$period;
                if($subject)$params['subject_id']=$subject;
                $children[]=['title'=>$name,'url'=>url($path.($params?'?'.http_build_query($params):'')),'active'=>str_ends_with($requestPath,$path)];
            }
            if($children)$items[]=['title'=>$label,'children'=>$children,'active'=>(bool)array_filter($children,static fn($c)=>$c['active'])];
        }
        if($items)$groups[]=['title'=>$title,'items'=>$items];
    }
    return $groups;
}
