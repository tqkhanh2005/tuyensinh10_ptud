<?php
/**
 * FR/UC: UC01–02, UC04, UC16, UC37–38 — Tổ chức thi và chấm thi.
 * Vai trò: Người có quyền tương ứng; thí sinh xem phiếu của mình.
 * Mô tả: Phục vụ thao tác tổ chức thi và chấm thi.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: exam_sites, exam_rooms, exam_papers, scores.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../includes/exam/exam_service.php';
require_once __DIR__.'/../includes/layout/workflow_layout.php';
$roomDirectoryMode='assign';
require_permission('room.assign');
$directoryTitle=$roomDirectoryMode==='assign'?'Xếp thí sinh vào phòng thi':'Quản lý phòng thi';
$pdo=db();$periods=$pdo->query('SELECT id,name FROM admission_periods ORDER BY id DESC')->fetchAll();
$periodId=(int)($_GET['period_id'] ?? ($periods[0]['id'] ?? 0));
$sites=exam_sites($pdo,$periodId);
workflow_layout_start($directoryTitle,'councils');
?>
<h1 class="h3"><?=e($directoryTitle)?></h1>
<form method="get" class="mb-3"><label>Kỳ tuyển sinh<select name="period_id" class="form-select"><?php foreach($periods as $p):?><option value="<?=$p['id']?>" <?=$p['id']===$periodId?'selected':''?>><?=e($p['name'])?></option><?php endforeach;?></select></label> <button class="btn btn-outline-primary">Chọn kỳ</button></form>
<p><?=$roomDirectoryMode==='assign'?'Chọn điểm thi để xếp thí sinh đã được phân bổ vào từng phòng.':'Chọn điểm thi để xem danh sách và tạo phòng thi.'?></p>
<div class="list-group"><?php foreach($sites as $site):?><a class="list-group-item list-group-item-action" href="<?=e(url(($roomDirectoryMode==='assign'?'/exam/rooms_assign.php':'/exam/rooms.php').'?site_id='.$site['id'].'&period_id='.$periodId))?>"><?=e($site['name'])?></a><?php endforeach;?></div>
<?php if(!$sites):?><p class="alert alert-info">Chưa có điểm thi trong kỳ này.</p><a href="<?=e(url('/exam/sites.php?period_id='.$periodId))?>">Thiết lập điểm thi</a><?php endif;?>
<?php workflow_layout_end();?>
