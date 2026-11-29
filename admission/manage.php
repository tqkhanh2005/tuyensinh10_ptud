<?php
/**
 * FR/UC: UC20–21, UC25; FR kế hoạch kỳ — Kế hoạch và xét tuyển.
 * Vai trò: Người có quyền theo thao tác; thí sinh xem kết quả của mình.
 * Mô tả: Phục vụ thao tác kế hoạch và xét tuyển.
 * Luồng: Chọn kỳ -> kiểm tra điều kiện -> thực hiện bước và xem kết quả.
 * Dữ liệu: admission_periods, admission_period_configs, admission_runs, admission_results.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../includes/core/audit_labels.php';
require_once __DIR__.'/../includes/core/auth.php';
require_once __DIR__.'/../includes/schools/school_admission_service.php';
require_once __DIR__.'/../includes/layout/admin_layout.php';
require_permission('admission.manage');
$pdo=db(); $periodStep=$periodStep ?? 'plan';
if(in_array($periodStep,['deadlines','sources'],true))$periodStep='plan';
$periodTitles=['create'=>'Tạo kỳ tuyển sinh','plan'=>'Thiết lập kế hoạch tuyển sinh','deadlines'=>'Thời hạn tuyển sinh','sources'=>'Căn cứ và nguồn dữ liệu','status'=>'Công bố / đóng kỳ','history'=>'Lịch sử thiết lập kỳ'];
$periodPath=in_array($periodStep,['plan','create'],true)?($periodStep==='create'?'/admission/create.php':'/admission/manage.php'):'/admission/period_'.$periodStep.'.php';
$id=$periodStep==='create'?0:max(0,(int)($_POST['id'] ?? $_GET['id'] ?? $_GET['period_id'] ?? $pdo->query('SELECT MAX(id) FROM admission_periods')->fetchColumn())); $error='';
$period=$id ? admission_period_find($pdo,$id) : null;
if ($id && !$period) { http_response_code(404); exit('Không tìm thấy kỳ tuyển sinh.'); }
$cfg=$id ? period_configuration($pdo,$id) : null;
if($id && !$cfg) { http_response_code(409); exit('Kỳ cũ chưa có cấu hình theo năm. Vui lòng tạo kế hoạch mới ở trạng thái bản nháp.'); }
$data=$cfg['settings'] ?? ['name'=>'','academic_year'=>'2026-2027','mode'=>'simulation'];
if ($_SERVER['REQUEST_METHOD']==='POST') {
    require_csrf(); $action=(string)($_POST['action'] ?? 'save');
    try {
        $allowed=in_array($periodStep,['create','plan','deadlines','sources'],true)?['save']:($periodStep==='status'?['published','closed']:[]);
        if(!in_array($action,$allowed,true))throw new InvalidArgumentException('Thao tác không thuộc chức năng đang mở.');
        $actor=(int)auth_user()['user_id']; $revision=(int)($_POST['revision'] ?? 0);
        if ($action==='save') { $fields=['plan'=>['name','academic_year','mode','plan_content'],'deadlines'=>['registration_start','registration_end','adjustment_start','adjustment_end','appeal_start','appeal_end','enrollment_start','enrollment_end'],'sources'=>['source_url','schedule_source_url','quota_source_url','appeal_source_url','enrollment_source_url','reviewed']];
            $posted=$periodStep==='create'?$_POST:array_intersect_key($_POST,array_flip(($periodStep==='plan'?array_merge(...array_values($fields)):$fields[$periodStep])));
            if(in_array($periodStep,['create','plan','sources'],true))$posted['reviewed']=$_POST['reviewed'] ?? 0;
            $data=array_replace($data,$posted); $id=period_configuration_save($pdo,$id,$data,$actor,$revision); }
        elseif(in_array($action,['published','closed'],true)) period_configuration_transition($pdo,$id,$action,$actor,$revision);
        else throw new InvalidArgumentException('Thao tác không hợp lệ.');
        header('Location: '.url(($periodStep==='create'?'/admission/manage.php':$periodPath).'?id='.$id.'&saved=1'));exit;
    } catch(Throwable $e) {
        $error=$e instanceof PDOException ? 'Không thể lưu cấu hình. Vui lòng thử lại.' : $e->getMessage();
        if($e instanceof PDOException) error_log('Period configuration: '.$e->getMessage());
    }
}
$status=$period['status'] ?? 'draft'; $locked=$status!=='draft'; $policy=admission_policy();
admin_layout_start($periodTitles[$periodStep],'admission',['Xét tuyển'=>url('/admission/index.php'),'Thiết lập kế hoạch'=>'']);
?>
<?php if($periodStep!=='create'):?><form method="get" class="mb-3"><label>Kỳ tuyển sinh<select name="id" class="form-select"><?php foreach($pdo->query('SELECT id,name FROM admission_periods ORDER BY id DESC') as $pick):?><option value="<?=$pick['id']?>" <?=$pick['id']==$id?'selected':''?>><?=e($pick['name'])?></option><?php endforeach;?></select></label> <button class="btn btn-outline-primary">Chọn kỳ</button></form><?php endif;?>
<div class="d-flex flex-wrap justify-content-between gap-2 mb-3"><div><h1 class="h3"><?=e($periodTitles[$periodStep])?></h1><p class="text-muted">TP.HCM · Lớp 10 thường THPT công lập · Múi giờ Việt Nam (UTC+7)</p></div><a class="btn btn-outline-secondary align-self-start" href="<?=e(url('/admission/index.php'))?>">Danh sách kỳ</a></div>
<?php if($error):?><div class="alert alert-danger" role="alert"><?=e($error)?></div><?php endif;?>
<?php if(isset($_GET['saved'])):?><div class="alert alert-success">Đã lưu thay đổi.</div><?php endif;?>
<div class="alert <?=($data['mode'] ?? 'simulation')==='simulation'?'alert-warning':'alert-info'?>"><strong><?=($data['mode'] ?? 'simulation')==='simulation'?'MÔ PHỎNG — không phải thông báo tuyển sinh chính thức':'CHÍNH THỨC — cần đối chiếu văn bản của kỳ áp dụng'?></strong><br>Trạng thái: <?=e(['draft'=>'Bản nháp','published'=>'Đã công bố','closed'=>'Đã đóng'][$status])?>. Sau công bố, cấu hình và chỉ tiêu được khóa; đóng kỳ sẽ dừng đăng ký, điều chỉnh, phúc khảo và xác nhận nhập học.</div>
<div class="card p-3 mb-3"><h2 class="h5">Quy tắc tham chiếu 2026–2027</h2><p class="mb-1"><?=e($policy['scope'])?>.</p><p class="mb-1">Tối đa 3 nguyện vọng; <?=e($policy['formula'])?>. Ba môn hệ số 1, điểm cộng không quá 3,5; dự thi đủ môn và mọi điểm môn phải lớn hơn 0.</p><p class="mb-1"><?=e($policy['tie_note'])?></p><a href="<?=e(url('/admission/rules.php'))?>">Xem quy tắc và nguồn văn bản</a></div>
<?php if(in_array($periodStep,['create','plan','deadlines','sources'],true)):?><form method="post" action="<?=e(url($periodPath.($id?'?id='.$id:'')))?>"><?=csrf_field()?><input type="hidden" name="id" value="<?=$id?>"><input type="hidden" name="revision" value="<?=$cfg['revision'] ?? 0?>"><input type="hidden" name="action" value="save">
<fieldset <?=$locked?'disabled':''?>>
<?php if(in_array($periodStep,['create','plan'],true)):?><div class="card p-3 p-md-4 mb-3"><h2 class="h5"> Thông tin kế hoạch</h2><div class="row g-3">
<?php foreach(['name'=>'Tên kế hoạch','academic_year'=>'Năm học'] as $field=>$label):?><div class="col-md-6"><label class="form-label" for="<?=$field?>"><?=e($label)?> *</label><input id="<?=$field?>" name="<?=$field?>" class="form-control" required value="<?=e((string)($data[$field] ?? ''))?>"></div><?php endforeach;?>
<div class="col-md-6"><label class="form-label" for="mode">Chế độ</label><select name="mode" id="mode" class="form-select"><option value="simulation" <?=($data['mode'] ?? '')==='simulation'?'selected':''?>>Mô phỏng</option><option value="official" <?=($data['mode'] ?? '')==='official'?'selected':''?>>Chính thức</option></select></div>
<div class="col-12"><label class="form-label" for="plan_content">Nội dung kế hoạch</label><textarea class="form-control" id="plan_content" name="plan_content" rows="3"><?=e((string)($data['plan_content'] ?? ''))?></textarea></div></div></div>
<?php endif; if(in_array($periodStep,['create','plan','deadlines'],true)):?><div class="card p-3 p-md-4 mb-3"><h2 class="h5"> Thời hạn</h2><p class="small text-muted">Bản nháp được để trống. Công bố cần đủ bốn giai đoạn. Giai đoạn điều chỉnh chỉ cho sửa nguyện vọng đã đăng ký, không nhận đăng ký mới.</p>
<?php foreach(['registration'=>'Đăng ký ban đầu','adjustment'=>'Điều chỉnh nguyện vọng','appeal'=>'Tiếp nhận phúc khảo','enrollment'=>'Xác nhận nhập học'] as $stage=>$label):?><div class="row g-3 mb-3"><div class="col-12 fw-semibold"><?=e($label)?></div><?php foreach(['start'=>'Bắt đầu','end'=>'Kết thúc'] as $edge=>$edgeLabel):$field=$stage.'_'.$edge;?><div class="col-md-6"><label class="form-label" for="<?=$field?>"><?=e($edgeLabel)?></label><input class="form-control" id="<?=$field?>" name="<?=$field?>" type="datetime-local" value="<?=e(str_replace(' ','T',substr((string)($data[$field] ?? ''),0,16)))?>"></div><?php endforeach;?></div><?php endforeach;?></div>
<?php endif; if(in_array($periodStep,['create','plan','sources'],true)):?><div class="card p-3 p-md-4 mb-3"><h2 class="h5"> Căn cứ và nguồn dữ liệu</h2><p class="small text-muted">Bắt buộc khi công bố kỳ chính thức; mô phỏng không được hiển thị chỉ tiêu trên cổng công khai.</p>
<?php foreach(['source_url'=>'Kế hoạch / quy định áp dụng','schedule_source_url'=>'Lịch đăng ký và điều chỉnh','quota_source_url'=>'Quyết định chỉ tiêu','appeal_source_url'=>'Thời hạn phúc khảo','enrollment_source_url'=>'Thời hạn nhập học'] as $field=>$label):?><div class="mb-3"><label class="form-label" for="<?=$field?>"><?=e($label)?></label><input class="form-control" type="url" id="<?=$field?>" name="<?=$field?>" placeholder="https://..." value="<?=e((string)($data[$field] ?? ''))?>"></div><?php endforeach;?>
<label class="form-check"><input class="form-check-input" type="checkbox" name="reviewed" value="1" <?=!empty($data['reviewed'])?'checked':''?>><span class="form-check-label">Đã đối chiếu văn bản, năm áp dụng, thời hạn và chỉ tiêu.</span></label></div>
<?php endif;?><button class="btn btn-primary mb-3" type="submit">Lưu bản nháp</button></fieldset></form><?php endif;?>
<?php if($id && $periodStep==='status'):?><div class="card p-3 mb-3"><h2 class="h5"> Chỉ tiêu và trạng thái</h2><a class="mb-3" href="<?=e(url('/quotas/index.php?period_id='.$id))?>">Thiết lập chỉ tiêu từng trường THPT</a>
<?php if($status==='draft'):foreach(period_publication_errors($pdo,$id,$cfg['settings']) as $issue):?><div class="small text-danger mb-1"><?=e($issue)?></div><?php endforeach;endif;?>
<?php if(in_array($status,['draft','published'],true)):?><form method="post"><?=csrf_field()?><input type="hidden" name="id" value="<?=$id?>"><input type="hidden" name="revision" value="<?=$cfg['revision'] ?? 0?>"><button class="btn <?=$status==='draft'?'btn-success':'btn-outline-danger'?> mt-2" name="action" value="<?=$status==='draft'?'published':'closed'?>"><?=$status==='draft'?'Công bố kỳ tuyển sinh':'Đóng kỳ tuyển sinh'?></button></form><?php endif;?></div>
<?php endif; if($id && $periodStep==='history'):?><details open class="card p-3"><summary>Lịch sử thiết lập</summary><?php $q=$pdo->prepare('SELECT e.action,e.created_at,u.full_name FROM admission_period_events e LEFT JOIN users u ON u.id=e.actor_user_id WHERE admission_period_id=? ORDER BY e.id DESC LIMIT 30');$q->execute([$id]);foreach($q as $event):?><div class="small py-1"><?=e($event['created_at'].' · '.($event['full_name'] ?? 'Hệ thống').' · '.period_event_label($event['action']))?></div><?php endforeach;?></details><?php endif;?>
<?php admin_layout_end(); ?>
