<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/auth.php';
require_once __DIR__.'/../includes/council_service.php';
require_once __DIR__.'/../includes/council_export.php';
require_once __DIR__.'/../includes/admin_layout.php';
require_permission('council.manage');
$id=filter_var($_GET['id']??null,FILTER_VALIDATE_INT);
if(!$id || $id<1){http_response_code(404);exit('Không tìm thấy hội đồng.');}
$pdo=db();$c=council_find($pdo,$id);
if(!$c){http_response_code(404);exit('Không tìm thấy hội đồng.');}
$q=$pdo->prepare('SELECT name,academic_year FROM admission_periods WHERE id=?');$q->execute([$c['admission_period_id']]);$period=$q->fetch();
$q=$pdo->prepare('SELECT s.name FROM council_subjects cs JOIN exam_subjects s ON s.id=cs.exam_subject_id WHERE cs.council_id=? ORDER BY s.id');$q->execute([$id]);$subjects=$q->fetchAll(PDO::FETCH_COLUMN);
$cfg=period_configuration($pdo,(int)$c['admission_period_id']);$simulation=$cfg && $cfg['settings']['mode']==='simulation';
$history=council_history($pdo,$id);
$states=['draft'=>'Bản nháp','established'=>'Đã thành lập','cancelled'=>'Đã hủy'];
if(($_GET['format']??'')==='csv'){
    header('Content-Type: text/csv; charset=UTF-8');header('Content-Disposition: attachment; filename="hoi_dong_'.$id.'.csv"');header('Cache-Control: no-store');
    $out=fopen('php://output','w');fwrite($out,"\xEF\xBB\xBF");
    council_write_csv($out,$c,$period,$subjects,$simulation);
    fclose($out);exit;
}
admin_layout_start('Chi tiết hội đồng','councils',['Hội đồng'=>url('/councils/index.php?period_id='.$c['admission_period_id']),'Chi tiết'=>'']);
?>
<link rel="stylesheet" href="<?=e(url('/councils/report.css'))?>">
<section class="council-report">
<div class="council-report-tools"><a class="btn btn-outline-secondary" href="<?=e(url('/councils/index.php?period_id='.$c['admission_period_id']))?>">Quay lại danh sách</a><a class="btn btn-outline-primary" href="<?=e(url('/councils/view.php?id='.$id.'&format=csv'))?>">Xuất CSV</a><button class="btn btn-primary" type="button" onclick="window.print()">In / Lưu PDF</button></div>
<article class="card p-4 p-md-5">
<p class="text-muted mb-2">TUYỂN SINH LỚP 10 · TP.HCM</p><h1 class="h3"><?=e($c['name'])?></h1>
<?php if($simulation):?><p class="alert alert-warning">MÔ PHỎNG — Danh sách phục vụ dự án, không phải quyết định thành lập chính thức.</p><?php endif;?>
<dl class="council-report-meta"><div><dt>Kỳ tuyển sinh</dt><dd><?=e($period['name']??'')?></dd></div><div><dt>Loại hội đồng</dt><dd><?=e(council_type_label($c['council_type']))?></dd></div><div><dt>Môn phụ trách</dt><dd><?=e(implode(', ',$subjects)?:'Không áp dụng')?></dd></div><div><dt>Trạng thái</dt><dd><?=e($states[$c['status']]??$c['status'])?></dd></div><div><dt>Thời gian</dt><dd><?=e(trim(($c['start_at']??'').' – '.($c['end_at']??''),' –')?:'Chưa cập nhật')?></dd></div><div><dt>Địa điểm</dt><dd><?=e($c['location']?:'Chưa cập nhật')?></dd></div></dl>
<h2 class="h5 mt-3">Danh sách và phân công thành viên</h2>
<div class="table-responsive"><table class="table table-bordered align-middle"><thead><tr><th>STT</th><th>Họ tên</th><th>Đơn vị</th><th>Môn đang dạy</th><th>Vai trò</th><th>Nhiệm vụ</th></tr></thead><tbody><?php foreach($c['members'] as $i=>$m):?><tr><td><?=$i+1?></td><td><?=e($m['full_name'])?></td><td><?=e($m['workplace'])?></td><td><?=e(teaching_subject_label($m['teaching_subject_code']??null))?></td><td><?=e($m['role_name']?:'Chưa phân vai')?></td><td><?=e($m['task_name']?:'Chưa cập nhật')?></td></tr><?php endforeach;?></tbody></table></div>
<section class="council-history"><h2 class="h5 mt-4">Lịch sử thao tác</h2>
<?php if(!$history):?><p class="text-muted">Chưa có nhật ký. Hội đồng tạo trước khi bổ sung tính năng này không được tự gán người thực hiện.</p><?php endif;?>
<?php foreach($history as $event):$detail=json_decode($event['detail'],true)?:[];?>
<div class="border-bottom py-3"><strong><?=e($event['action']==='created'?'Thành lập hội đồng':'Hủy hội đồng')?></strong><p class="mb-1"><?=e($event['actor_name']??'Không ghi nhận tài khoản')?> · <?=e($event['created_at'])?> (giờ TP.HCM)</p><?php if(isset($detail['reason'])):?><p class="mb-0">Lý do: <?=e($detail['reason'])?></p><?php endif;?>
<?php if(!empty($detail['members'])):?><details><summary>Phân công tại thời điểm thành lập</summary><ul><?php foreach($detail['members'] as $member):?><li><?=e($member['full_name'])?> · <?=e(teaching_subject_label($member['teaching_subject_code']??null))?> · <?=e($member['role_name']??'')?></li><?php endforeach;?></ul></details><?php endif;?></div>
<?php endforeach;?></section>
</article></section>
<?php admin_layout_end(); ?>
