<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);
require_permission('invigilation.assign');
require_once __DIR__.'/../includes/exam/exam_service.php';
require_once __DIR__.'/../includes/layout/workflow_layout.php';
$scope=auth_council_scope();$rooms=exam_rooms(db(),(int)$scope['exam_site_id']);
workflow_layout_start('Phân công cán bộ/giáo viên','exam');
echo '<h1 class="h3">Phân công cán bộ/giáo viên</h1><div class="list-group">';
foreach($rooms as $room)echo '<a class="list-group-item" href="'.e(url('/exam/invigilators.php?room_id='.(int)$room['id'])).'">'.e($room['name']).'</a>';
if(!$rooms)echo '<p>Chưa có phòng thi tại điểm thi của hội đồng.</p>';
echo '</div>';workflow_layout_end();