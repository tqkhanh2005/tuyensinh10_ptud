<?php
/**
 * FR/UC: UC04 — Phân công coi thi.
 * Vai trò: invigilation.assign.
 * Mô tả: Phục vụ thao tác phân công coi thi.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: exam_invigilator_assignments, council_members.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/../includes/exam/exam_service.php';
require_permission('invigilation.assign');
$pdo=db();
$roomId=(int)($_GET['room_id']??$_POST['room_id']??0);
$subjectId=(int)($_GET['subject_id']??$_POST['subject_id']??0);
$q=$pdo->prepare('SELECT r.name AS room_name,r.exam_site_id,s.name AS site_name,s.admission_period_id FROM exam_rooms r JOIN exam_sites s ON s.id=r.exam_site_id WHERE r.id=?');
$q->execute([$roomId]);$roomContext=$q->fetch();
$periodId=$roomContext?(int)$roomContext['admission_period_id']:0;
// Chủ tịch chỉ phân công ở phòng thuộc điểm thi của hội đồng mình.
$councilScope=auth_council_scope();
if($councilScope && $roomContext && (int)$roomContext['exam_site_id']!==(int)$councilScope['exam_site_id'])rbac_forbidden();
$subjects=[];
if($roomContext){
    $q=$pdo->prepare('SELECT id,name FROM exam_subjects WHERE admission_period_id=? ORDER BY exam_date,start_time,id');
    $q->execute([$periodId]);$subjects=$q->fetchAll();
}
$error='';$message='';
if($_SERVER['REQUEST_METHOD']==='POST'){
    require_csrf();
    try{
        if(($_POST['action']??'assign')==='replace') invigilator_replace($pdo,(int)$_POST['assignment_id'],(int)$_POST['replacement_staff_id']);
        else invigilator_assign($pdo,$roomId,$subjectId,(int)$_POST['staff1'],(int)$_POST['staff2']);
        $message='Phân công cán bộ coi thi thành công.';
    }catch(Throwable $e){$error=$e->getMessage();}
}
// Chỉ cán bộ thuộc hội đồng coi thi (vai trò Cán bộ coi thi) mới được chọn.
$staff=array_map(static fn(array $r):array=>$r+['active'=>1],$roomContext?invigilator_candidates($pdo,$roomId):[]);
$assignments=[];
if($roomId>0&&$subjectId>0){
    $q=$pdo->prepare('SELECT a.id,a.staff_id,a.position,a.status,s.full_name FROM exam_invigilator_assignments a JOIN staff s ON s.id=a.staff_id WHERE a.exam_room_id=:r AND a.exam_subject_id=:s ORDER BY a.position');$q->execute(['r'=>$roomId,'s'=>$subjectId]);$assignments=$q->fetchAll();
}
?>
<?php require_once __DIR__ . '/../includes/layout/workflow_layout.php'; workflow_layout_start('Phân công coi thi', 'exam'); ?>
<h1>Phân công cán bộ coi thi</h1>
<p><a class="btn btn-outline-secondary" href="<?=e(url('/exam/organization_invigilators.php'.($periodId?'?period_id='.$periodId:'')))?>">Quay lại danh sách điểm thi / phòng thi</a></p>
<?php if($roomContext):?>
<p><strong><?=e($roomContext['site_name'])?></strong> — <?=e($roomContext['room_name'])?></p>
<form method="get" class="d-flex flex-wrap align-items-end gap-2 mb-3">
<input type="hidden" name="room_id" value="<?=$roomId?>">
<label class="form-label">Môn thi<select class="form-select" name="subject_id" required><option value="">-- Chọn môn --</option><?php foreach($subjects as $subject):?><option value="<?=(int)$subject['id']?>" <?=(int)$subject['id']===$subjectId?'selected':''?>><?=e($subject['name'])?></option><?php endforeach;?></select></label>
<button class="btn btn-outline-primary" type="submit">Xem / phân công môn</button>
</form>
<p class="text-muted">Lưu phân công môn hiện tại trước khi chuyển môn. Có thể phân công cùng giáo viên cho nhiều môn nếu không trùng lịch.</p>
<?php endif;?>
<?php if($message):?><p><?=e($message)?></p><?php endif;?><?php if($error):?><p><?=e($error)?></p><?php endif;?>
<?php if($roomContext && !$staff):?><p class="alert alert-warning">Hội đồng coi thi của điểm thi này chưa có thành viên vai trò Cán bộ coi thi. Nhờ Sở GD&amp;ĐT bổ sung thành viên vào hội đồng.</p><?php endif;?>
<?php if($roomContext && in_array($subjectId,array_map('intval',array_column($subjects,'id')),true)):?>
<form method="post"><?=csrf_field()?><input type="hidden" name="room_id" value="<?=$roomId?>"><input type="hidden" name="subject_id" value="<?=$subjectId?>">
<label>Giám thị 1 <select name="staff1" required><option value="">-- Chọn --</option><?php foreach($staff as $s): if((int)$s['active']!==1)continue;?><option value="<?=$s['id']?>"><?=e($s['full_name'])?></option><?php endforeach;?></select></label>
<label>Giám thị 2 <select name="staff2" required><option value="">-- Chọn --</option><?php foreach($staff as $s): if((int)$s['active']!==1)continue;?><option value="<?=$s['id']?>"><?=e($s['full_name'])?></option><?php endforeach;?></select></label><button type="submit">Lưu phân công</button></form>
<h2>Phân công hiện tại</h2>
<table border="1"><tr><th>Vị trí</th><th>Cán bộ</th><th>Trạng thái</th><th>Thay thế</th></tr>
<?php foreach($assignments as $a):?><tr><td><?=e($a['position'])?></td><td><?=e($a['full_name'])?></td><td><?=e($a['status'])?></td><td><form method="post"><?=csrf_field()?><input type="hidden" name="action" value="replace"><input type="hidden" name="assignment_id" value="<?=$a['id']?>"><input type="hidden" name="room_id" value="<?=$roomId?>"><input type="hidden" name="subject_id" value="<?=$subjectId?>"><select name="replacement_staff_id" required><?php foreach($staff as $s): if((int)$s['active']!==1 && (int)$s['id']!==(int)$a['staff_id'])continue; if((int)$s['id']===(int)$a['staff_id'])continue;?><option value="<?=$s['id']?>"><?=e($s['full_name'])?></option><?php endforeach;?></select><button type="submit">Thay thế</button></form></td></tr><?php endforeach;?>
<?php if(!$assignments):?><tr><td colspan="4">Chưa có phân công.</td></tr><?php endif;?></table>
<?php else:?><p class="alert alert-warning">Chọn phòng thi và môn thi hợp lệ để phân công.</p><?php endif;?>
<?php workflow_layout_end(); ?>