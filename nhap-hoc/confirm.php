<?php
/**
 * FR/UC: UC26 — Xác nhận nhập học.
 * Vai trò: enrollment.confirm; chính chủ.
 * Mô tả: Phục vụ thao tác xác nhận nhập học.
 * Luồng: Chọn kết quả -> kiểm tra điều kiện nhập học -> xác nhận hoặc xem biên nhận.
 * Dữ liệu: enrollment_confirmations, admission_results.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__.'/../tuyen-sinh/services/admission_service.php';
require_once __DIR__.'/../thi-sinh/services/candidate_service.php';
require_permission('enrollment.confirm');
$u=auth_user();$candidate=candidate_find_by_user((int)$u['id']);
if(!$candidate){http_response_code(404);exit('Không tìm thấy hồ sơ.');}
foreach([$_GET,$_POST] as $input)foreach(['candidate_id','id'] as $key)if(isset($input[$key]) && (int)$input[$key] !== (int)$candidate['id']){http_response_code(403);exit('Không có quyền truy cập hồ sơ khác.');}
$pdo=db();$periods=enrollment_periods_for_candidate($pdo,(int)$candidate['id']);
$periodId=(int)($_POST['period_id']??$_GET['period_id']??($periods[0]['id']??0));$error='';
if($_SERVER['REQUEST_METHOD']==='POST'){
    require_csrf();
    try{
        if(($_POST['acknowledge']??'')!=='1')throw new RuntimeException('Vui lòng đọc và đánh dấu xác nhận thông tin nhập học.');
        $selectedContext=enrollment_context($pdo,(int)$candidate['id'],$periodId);
        if (!$selectedContext['result'] || (int)($_POST['school_id']??0)!==(int)$selectedContext['result']['school_id']) throw new RuntimeException('Vui lòng chọn đúng trường trúng tuyển để nhập học.');
        enrollment_confirm($pdo,(int)$candidate['id'],$periodId,(int)$u['id']);
        header('Location: confirm.php?period_id='.$periodId.'&saved=1',true,303);exit;
    }catch(Throwable $e){$error=$e->getMessage();}
}
$ctx=enrollment_context($pdo,(int)$candidate['id'],$periodId);$r=$ctx['result'];$receipt=$ctx['confirmation'];
require_once __DIR__.'/../includes/layout/workflow_layout.php';workflow_layout_start('Xác nhận nhập học','enrollment-confirm');
?>
<h1>Xác nhận nhập học</h1><form method="get" class="mb-4"><label for="period">Kỳ tuyển sinh</label><select id="period" name="period_id" class="form-select"><?php foreach($periods as $p):?><option value="<?=$p['id']?>" <?=$periodId===(int)$p['id']?'selected':''?>><?=e($p['name'].' — '.$p['academic_year'])?></option><?php endforeach;?></select><button class="btn btn-outline-primary mt-2">Xem</button></form>
<?php if($error):?><div class="alert alert-danger" role="alert"><?=e($error)?></div><?php endif;?>
<?php if($ctx['error']):?><div class="alert alert-info"><?=e($ctx['error'])?></div><?php endif;?>
<?php if($r):?><div class="card"><div class="card-body">
<h2 class="h5"><?=e($r['school_name'])?></h2><p><?=e($r['full_name'])?> · SBD <?=e($r['exam_number']??'Chưa cấp')?> · Nguyện vọng <?=e((string)$r['priority_order'])?></p>
<?php if($receipt && !$ctx['error']):?><div class="alert alert-success">Đã ghi nhận xác nhận nhập học lúc <?=e($receipt['confirmed_at'])?>.</div><p>Mã biên nhận: <strong class="text-break"><?=e($receipt['receipt_code']??'Bản ghi trước khi cấp mã biên nhận')?></strong></p><a class="btn btn-primary" href="receipt.php?period_id=<?=$periodId?>">Xem / in biên nhận</a>
<?php elseif(!$receipt):?>
<hr>
<h3 class="h5">Chọn trường nhập học</h3>
<form method="post" onsubmit="return confirm('Bạn xác nhận nhập học tại trường đã chọn?')">
    <?=csrf_field()?>
    <input type="hidden" name="period_id" value="<?=$periodId?>">
    <div class="mb-3">
        <label class="form-label" for="enrollment-school">Trường trúng tuyển <span class="text-danger">*</span></label>
        <select class="form-select" id="enrollment-school" name="school_id" aria-describedby="enrollment-school-help" required>
            <option value="">-- Chọn trường nhập học --</option>
            <option value="<?=(int)$r['school_id']?>" <?= (int)($_POST['school_id']??0)===(int)$r['school_id']?'selected':'' ?>><?=e($r['school_name'])?> — Nguyện vọng <?=e((string)$r['priority_order'])?></option>
        </select>
        <div class="form-text" id="enrollment-school-help">Bạn được xác nhận nhập học tại trường trúng tuyển theo kết quả đã công bố.</div>
    </div>
    <div class="form-check mb-3">
        <input class="form-check-input" id="ack" type="checkbox" name="acknowledge" value="1" <?=($_POST['acknowledge']??'')==='1'?'checked':''?> required>
        <label class="form-check-label" for="ack">Tôi đã kiểm tra thông tin và đồng ý nhập học tại trường đã chọn.</label>
    </div>
    <?php if(!$ctx['can_confirm']):?><p class="text-muted" id="enrollment-unavailable">Chưa thể gửi xác nhận: <?=e($ctx['error'])?></p><?php endif;?>
    <button type="submit" class="btn btn-primary" <?=$ctx['can_confirm']?'':'disabled aria-describedby="enrollment-unavailable"'?>>Xác nhận nhập học</button>
</form>
<?php endif;?></div></div><?php endif;?>
<?php workflow_layout_end(); ?>
