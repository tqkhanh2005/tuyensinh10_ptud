<?php
/**
 * FR/UC: UC34 — Danh sách trúng tuyển và nhập học.
 * Vai trò: admitted.view; giáo viên theo trường.
 * Mô tả: Phục vụ thao tác danh sách trúng tuyển và nhập học.
 * Luồng: Chọn kỳ -> lọc danh sách -> xem hoặc tải dữ liệu.
 * Dữ liệu: admission_results, enrollment_confirmations.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);
require_once __DIR__.'/../cong-bo/services/publication_service.php';
require_once __DIR__.'/../nhap-hoc/services/enrollment_export.php';
require_once __DIR__.'/../includes/portal/portal_helper.php';
require_permission('admitted.view');
$scope=auth_school_scope();
$pdo=db();$periods=$pdo->query('SELECT * FROM admission_periods ORDER BY (status="published") DESC,id DESC')->fetchAll();
$pid=(int)($_GET['period_id']??($periods[0]['id']??0));$schoolId=isset($_GET['school_id']) && $_GET['school_id']!==''?(int)$_GET['school_id']:null;
if($schoolId!==null)auth_assert_school($schoolId);$schoolId=$scope;
$enroll=($_GET['enrollment_status']??'')!==''?(string)$_GET['enrollment_status']:null;$error='';$rows=[];$all=[];
$gender=in_array($_GET['gender']??'',['Nam','Nữ'],true)?(string)$_GET['gender']:null;$thcsId=(int)($_GET['middle_school_id']??0);$thcsOptions=[];
$p=null;foreach($periods as $item)if((int)$item['id']===$pid)$p=$item;
$cfg=period_configuration($pdo,$pid);$end=$p['enrollment_end']??null;
try{
    if(!$p)throw new RuntimeException('Vui lòng chọn kỳ tuyển sinh.');
    $all=admitted_list($pdo,$pid,$schoolId);
    if($enroll!==null && !in_array($enroll,['pending','confirmed','expired'],true))throw new InvalidArgumentException('Trạng thái không hợp lệ.');
    foreach($all as $item)if(!empty($item['middle_school_id']))$thcsOptions[(int)$item['middle_school_id']]=(string)$item['middle_school_name'];asort($thcsOptions);
    $rows=array_values(array_filter($all,static fn($r)=>($enroll===null || ($enroll==='expired'?($r['enrollment_status']==='pending' && $end && $end<date('Y-m-d H:i:s')):$r['enrollment_status']===$enroll)) && ($gender===null || ($r['gender']??'')===$gender) && ($thcsId<1 || (int)($r['middle_school_id']??0)===$thcsId)));
    if(($_GET['download']??'')!=='')enrollment_roster_download((string)$_GET['download'],$pid,$rows,$end);
}catch(Throwable $e){$error=$e->getMessage();$rows=[];if(isset($_GET['download']))http_response_code(400);}
$total=count($all);$confirmed=count(array_filter($all,static fn($r)=>$r['enrollment_status']==='confirmed'));$pending=$total-$confirmed;
$pageCount=max(1,(int)ceil(count($rows)/50));$page=min($pageCount,max(1,(int)($_GET['page']??1)));$shown=array_slice($rows,($page-1)*50,50);$pagePath='/trung-tuyen/index.php';
$schools=$pdo->query('SELECT id,name FROM schools WHERE level="THPT" AND id='.(int)$scope.' ORDER BY name')->fetchAll();
$exportUrl=static fn($format)=>'?'.http_build_query(['period_id'=>$pid,'school_id'=>$schoolId??'','enrollment_status'=>$enroll??'','gender'=>$gender??'','middle_school_id'=>$thcsId>0?$thcsId:'','download'=>$format]);
require_once __DIR__.'/../includes/layout/workflow_layout.php';workflow_layout_start('Theo dõi xác nhận nhập học','admitted');
?><h1>Theo dõi xác nhận nhập học</h1>
<form method="get" class="row g-2 mb-3"><div class="col-md-4"><label for="period">Kỳ tuyển sinh</label><select id="period" name="period_id" class="form-select"><?php foreach($periods as $item):?><option value="<?=$item['id']?>" <?=$pid===(int)$item['id']?'selected':''?>><?=e($item['name'].' — '.$item['academic_year'])?></option><?php endforeach;?></select></div><div class="col-md-4"><label for="school">Trường THPT</label><select id="school" name="school_id" class="form-select"><?php foreach($schools as $s):?><option value="<?=$s['id']?>" <?=$schoolId===(int)$s['id']?'selected':''?>><?=e($s['name'])?></option><?php endforeach;?></select></div><div class="col-md-4"><label for="status">Trạng thái</label><select id="status" name="enrollment_status" class="form-select"><option value="">Tất cả trạng thái</option><?php foreach(['pending'=>'Chưa xác nhận','confirmed'=>'Đã xác nhận','expired'=>'Quá hạn chưa xác nhận'] as $key=>$label):?><option value="<?=$key?>" <?=$enroll===$key?'selected':''?>><?=$label?></option><?php endforeach;?></select></div><div class="col-md-3"><label for="gender">Giới tính</label><select id="gender" name="gender" class="form-select"><option value="">Tất cả</option><?php foreach(['Nam','Nữ'] as $g):?><option value="<?=e($g)?>" <?=$gender===$g?'selected':''?>><?=e($g)?></option><?php endforeach;?></select></div><div class="col-md-4"><label for="thcs">Trường THCS</label><select id="thcs" name="middle_school_id" class="form-select"><option value="">Tất cả trường THCS</option><?php foreach($thcsOptions as $id=>$name):?><option value="<?=$id?>" <?=$thcsId===$id?'selected':''?>><?=e($name)?></option><?php endforeach;?></select></div><div class="col-md-1 d-flex align-items-end"><button class="btn btn-primary">Lọc</button></div></form>
<?php if($error):?><div class="alert alert-info"><?=e($error)?></div><?php else:?>
<p>Trúng tuyển: <strong><?=$total?></strong> · Đã xác nhận: <strong><?=$confirmed?></strong> · Chưa xác nhận: <strong><?=$pending?></strong> · Quá hạn chưa xác nhận: <strong><?=$end && $end<date('Y-m-d H:i:s')?$pending:0?></strong></p>
<p>Thời hạn: <?=e($p['enrollment_start']??'Chưa thiết lập')?> đến <?=e($end??'Chưa thiết lập')?> (giờ Việt Nam). Trạng thái quá hạn không tự động thay đổi kết quả trúng tuyển.</p>
<p><a class="btn btn-outline-primary" href="<?=e($exportUrl('csv'))?>">Tải CSV</a> <a class="btn btn-outline-primary" href="<?=e($exportUrl('xlsx'))?>">Tải XLSX</a> · <?=count($rows)?> học sinh theo bộ lọc</p>
<?php require __DIR__.'/../includes/core/list_pagination.php';?>
<div class="table-responsive"><table class="table table-striped align-middle"><thead><tr><th>SBD</th><th>Họ tên</th><th>Ngày sinh</th><th>Giới tính</th><th>Trường THCS</th><th>Trường</th><th>NV</th><th>Điểm</th><th>Nhập học</th><th>Thời điểm xác nhận</th></tr></thead><tbody><?php foreach($shown as $r):?><tr><td class="text-nowrap"><?=e($r['candidate_code'])?></td><td><?=e($r['full_name'])?></td><td class="text-nowrap"><?=e((string)($r['date_of_birth']??'—'))?></td><td><?=e((string)($r['gender']??'—'))?></td><td><?=e((string)($r['middle_school_name']??'—'))?></td><td><?=e($r['school_name'])?></td><td><?=e((string)$r['priority_order'])?></td><td><?=e((string)$r['admission_score'])?></td><td><?=e(enrollment_state_label($r['enrollment_status'],$end))?></td><td><?=e($r['confirmed_at']??'—')?></td></tr><?php endforeach;?><?php if(!$shown):?><tr><td colspan="10">Không có học sinh phù hợp.</td></tr><?php endif;?></tbody></table></div><?php endif;?>
<?php workflow_layout_end(); ?>
