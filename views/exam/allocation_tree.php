<?php
/**
 * FR/UC: UC01–02, UC04, UC16, UC37–38 — Tổ chức thi và chấm thi.
 * Vai trò: Người có quyền tương ứng; thí sinh xem phiếu của mình.
 * Mô tả: Hiển thị phần nội dung về tổ chức thi và chấm thi.
 * Luồng: Chọn kỳ và phạm vi -> kiểm tra điều kiện -> thực hiện bước đã chọn.
 * Dữ liệu: exam_sites, exam_rooms, exam_papers, scores.
 */
declare(strict_types=1);
if(!isset($pdo,$periodId,$locked,$roster))return;
$sites=exam_sites($pdo,$periodId);
$q=$pdo->prepare('SELECT r.* FROM exam_rooms r JOIN exam_sites s ON s.id=r.exam_site_id WHERE s.admission_period_id=? ORDER BY r.room_code,r.id');
$q->execute([$periodId]);$roomsBySite=[];
foreach($q as $room)$roomsBySite[(int)$room['exam_site_id']][]=$room;
$studentsByRoom=[];
foreach($roster as $student)$studentsByRoom[(int)$student['exam_room_id']][]=$student;
?>
<section class="card p-3 mb-3" aria-labelledby="allocation-heading">
<h2 class="h5" id="allocation-heading">Xếp tự động và xem danh sách thí sinh</h2>
<p>Hệ thống giữ các phân bố đã có và xếp những thí sinh còn lại. Nếu thiếu chỗ, toàn bộ lần xếp mới được hoàn tác.</p>
<form method="post" class="mb-3"><?=csrf_field()?><input type="hidden" name="period_id" value="<?=$periodId?>"><button class="btn btn-primary" name="action" value="allocate" <?=$locked?'disabled':''?>>Xếp điểm và phòng tự động</button></form>
<p>Đã xếp phòng: <strong><?=count($roster)?></strong> thí sinh. Bấm điểm thi để xem phòng, bấm phòng để xem thí sinh.</p>
<div id="allocation-tree">
<?php foreach($sites as $site):
    $siteRooms=$roomsBySite[(int)$site['id']] ?? [];$studentCount=0;
    foreach($siteRooms as $room)$studentCount+=count($studentsByRoom[(int)$room['id']] ?? []);
?>
<details class="border rounded p-3 mb-2 allocation-site">
<summary class="fw-semibold"><?=e($site['site_code'].' — '.$site['name'])?> · <?=count($siteRooms)?> phòng · <?=$studentCount?> thí sinh</summary>
<p class="text-muted mt-2"><?=e($site['address'] ?? '')?></p>
<?php foreach($siteRooms as $room):$students=$studentsByRoom[(int)$room['id']] ?? [];?>
<details class="border rounded p-2 my-2 allocation-room">
<summary><?=e($room['room_code'].' — '.$room['name'])?> · <?=count($students)?> / <?=(int)$room['capacity']?> chỗ</summary>
<div class="table-responsive mt-2"><table class="table table-striped mb-0"><thead><tr><th>STT</th><th>Mã thí sinh</th><th>SBD</th><th>Họ tên</th><th>Ngày sinh</th></tr></thead><tbody>
<?php foreach($students as $index=>$student):?><tr><td><?=$index+1?></td><td><?=e($student['candidate_code'])?></td><td><?=e($student['exam_number'] ?? 'Chưa cấp')?></td><td><?=e($student['full_name'])?></td><td><?=e($student['date_of_birth'])?></td></tr><?php endforeach;?>
<?php if(!$students):?><tr><td colspan="5">Phòng chưa có thí sinh.</td></tr><?php endif;?>
</tbody></table></div></details>
<?php endforeach;?>
<?php if(!$siteRooms):?><p class="text-muted mt-2">Điểm thi chưa có phòng.</p><?php endif;?>
</details>
<?php endforeach;?>
<?php if(!$sites):?><p class="text-muted">Kỳ tuyển sinh chưa có điểm thi. Thiết lập điểm thi và phòng trước khi xếp tự động.</p><?php endif;?>
</div></section>
