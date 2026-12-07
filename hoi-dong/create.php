<?php
/**
 * FR/UC: UC08–11 — Thành lập hội đồng.
 * Vai trò: Người có quyền council.manage.
 * Mô tả: Phục vụ thao tác thành lập hội đồng.
 * Luồng: Chọn kỳ và loại -> chọn thành viên -> kiểm tra và lưu.
 * Dữ liệu: councils, council_members, council_subjects.
 */
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);

require_once __DIR__ . '/../includes/core/config.php';
require_once __DIR__ . '/../includes/core/auth.php';
require_once __DIR__ . '/services/council_service.php';
require_permission('council.manage');
$pdo=db();$periodId=(int)($_POST['admission_period_id']??$_GET['period_id']??$pdo->query('SELECT MAX(id) FROM admission_periods')->fetchColumn());
$councilType=$councilType ?? null;
$councilLabels=['question'=>'Hội đồng ra đề','invigilation'=>'Hội đồng coi thi','grading'=>'Hội đồng chấm thi','appeal'=>'Hội đồng phúc khảo'];
$createdCredentials=null;$error='';$notice='';$data=['council_type'=>'invigilation','name'=>'','exam_site_id'=>'','exam_subject_ids'=>[],'start_at'=>'','end_at'=>'','location'=>'','members'=>[]];
if($councilType!==null)$data['council_type']=$councilType;
$periods=$pdo->query('SELECT id,name FROM admission_periods ORDER BY id DESC')->fetchAll();
if(isset($_GET['template'])){
 $tplType=in_array($_GET['type']??'',COUNCIL_TYPES,true)?(string)$_GET['type']:'invigilation';
 $tplRoles=array_values(council_member_roles($tplType));
 $templateRows=[
  ['Nguyễn Văn A','Trường THCS Nguyễn Du','',$tplRoles[0] ?? '',''],
  ['Trần Thị B','Trường THCS Lê Quý Đôn','b@example.com',$tplRoles[1] ?? ($tplRoles[0] ?? ''),'Coi thi'],
 ];
 if (($_GET['format'] ?? '') === 'csv') excel_csv_download('mau_thanh_vien_hoi_dong.csv',council_import_headers(),$templateRows);
 excel_xlsx_download('mau_thanh_vien_hoi_dong.xlsx',council_import_headers(),$templateRows);
}
$staff=council_staff($pdo,$periodId);$sites=council_sites($pdo,$periodId);$subjects=council_subjects($pdo,$periodId);
if($_SERVER['REQUEST_METHOD']==='POST'){
 require_csrf();
 $data=['council_type'=>(string)($_POST['council_type']??''),'name'=>trim((string)($_POST['name']??'')),'exam_site_id'=>(string)($_POST['exam_site_id']??''),'exam_subject_ids'=>array_values(array_filter(array_map('intval',(array)($_POST['exam_subject_ids']??[])))),'start_at'=>(string)($_POST['start_at']??''),'end_at'=>(string)($_POST['end_at']??''),'location'=>trim((string)($_POST['location']??'')),'members'=>[]];
 $staffIds=(array)($_POST['staff_id']??[]);$roles=(array)($_POST['role_name']??[]);$tasks=(array)($_POST['task_name']??[]);
 foreach($staffIds as $i=>$sid)$data['members'][]=['staff_id'=>(int)$sid,'role_name'=>trim((string)($roles[$i]??'')),'task_name'=>trim((string)($tasks[$i]??''))];
 try{
     if($councilType!==null && $data['council_type']!==$councilType)throw new InvalidArgumentException('Loại hội đồng không khớp chức năng đang mở.');
     if(($_POST['action'] ?? 'create')==='import_members'){
         // Nhập nhanh từ Excel: chỉ điền vào danh sách thành viên để rà soát, chưa tạo hội đồng.
         $imported=council_import_members($pdo,$_FILES['members_excel'] ?? [],$data['council_type']);
         $current=array_values(array_filter($data['members'],static fn(array $m):bool=>$m['staff_id']>0));
         $seenStaff=array_column($current,'staff_id');
         foreach($imported as $m)if(!in_array($m['staff_id'],$seenStaff,true)){$current[]=$m;$seenStaff[]=$m['staff_id'];}
         $data['members']=$current;
         $notice='Đã nhập '.count($imported).' thành viên từ file. Vui lòng rà soát danh sách rồi bấm Xác nhận thành lập.';
     }else{
         council_create($pdo,array_merge($data,['admission_period_id'=>$periodId]));
         $createdCredentials=$GLOBALS['council_created_credentials'] ?? [];
         $data['members']=[];
     }
 }catch(InvalidArgumentException $e){
     $error=$e->getMessage();
 }catch(Throwable $e){
     error_log('Council create error: ' . $e->getMessage());
     $error='Không thể thành lập hội đồng thi. Vui lòng kiểm tra lại thông tin hoặc thử lại sau.';
 }
}
require_once __DIR__ . '/../includes/layout/admin_layout.php';

$pageTitle = 'Thành lập hội đồng';
$activePage = 'councils';

$councilTitle=$councilType!==null?'Thành lập '.$councilLabels[$councilType]:'Thành lập hội đồng';
admin_layout_start($councilTitle, 'councils', ['Hội đồng thi' => url('/hoi-dong/index.php?period_id='.$periodId), $councilTitle => '']);
?>
<div class="row justify-content-center"><div class="col-xxl-10"><div class="bg-white rounded-4 shadow-sm p-4 p-md-5">
<h1 class="h3 fw-bold mb-1"><?=e($councilTitle)?></h1><p class="text-muted">Chọn cán bộ, môn thi và phạm vi phụ trách của hội đồng.</p>
<?php if($error):?><div class="alert alert-danger"><?=nl2br(e($error))?></div><?php endif;?>
<?php if($notice!==''):?><div class="alert alert-info"><?=e($notice)?></div><?php endif;?>
<?php if($createdCredentials!==null):?><div class="alert alert-success">Đã thành lập hội đồng. Giao tài khoản dưới đây trực tiếp cho cán bộ; mật khẩu tạm chỉ hiển thị trong lần tạo này.</div>
<?php if($createdCredentials):?><table class="table"><thead><tr><th>Cán bộ</th><th>Vai trò</th><th>Tài khoản</th><th>Mật khẩu tạm</th></tr></thead><tbody><?php foreach($createdCredentials as $account):?><tr><td><?=e($account['name'])?></td><td><?=e($account['role'])?></td><td><?=e($account['username'])?></td><td><code><?=e($account['password'])?></code></td></tr><?php endforeach;?></tbody></table><?php endif;?>
<?php endif;?>
<form method="get" class="mb-3"><label class="form-label">Kỳ tuyển sinh<select class="form-select" name="period_id"><?php foreach($periods as $p):?><option value="<?=(int)$p['id']?>" <?=(int)$p['id']===$periodId?'selected':''?>><?=e($p['name'])?></option><?php endforeach;?></select></label> </form>
<form method="post" enctype="multipart/form-data"><?=csrf_field()?><button type="submit" name="action" value="create" class="d-none" tabindex="-1" aria-hidden="true"></button><input type="hidden" name="admission_period_id" value="<?=e((string)$periodId)?>">
<div class="row g-3"><div class="col-md-4"><label class="form-label">Loại hội đồng *</label><select class="form-select" name="council_type" id="council_type" required><?php foreach($councilLabels as $typeCode=>$typeLabel):if($councilType!==null && $councilType!==$typeCode)continue;?><option value="<?=e($typeCode)?>" <?=$data['council_type']===$typeCode?'selected':''?>><?=e($typeLabel)?></option><?php endforeach;?></select></div>
<div class="col-md-8"><label class="form-label">Tên hội đồng *</label><input class="form-control" name="name" value="<?=e($data['name'])?>" required></div>
<div class="col-md-6" id="site_wrap"><label class="form-label">Điểm thi phụ trách</label><select class="form-select" name="exam_site_id"><option value="">-- Chọn điểm thi --</option><?php foreach($sites as $s):?><option value="<?=$s['id']?>" <?=$data['exam_site_id']==$s['id']?'selected':''?>><?=e($s['site_code'].' - '.$s['name'])?></option><?php endforeach;?></select></div>
<fieldset class="col-md-6" id="subject_wrap"><legend class="form-label fs-6">Môn thi phụ trách</legend>
<?php if(!$subjects):?><div class="alert alert-warning">Kỳ đang chọn chưa có môn thi. Chọn kỳ tuyển sinh đã có môn thi trước khi tạo hội đồng.</div><?php else:?>
<label for="single_subject" class="visually-hidden">Môn thi phụ trách</label>
<select class="form-select" id="single_subject" name="exam_subject_ids[]" <?=($data['council_type']==='question')?'required':'disabled hidden'?>>
<option value="">-- Chọn môn thi --</option><?php foreach($subjects as $s):?><option value="<?=(int)$s['id']?>" <?=((int)($data['exam_subject_ids'][0] ?? 0)===(int)$s['id'])?'selected':''?>><?=e($s['subject_code'].' — '.$s['name'])?></option><?php endforeach;?></select>
<div id="multiple_subjects" <?=($data['council_type']==='question')?'hidden':''?>><?php foreach($subjects as $s):?><label class="form-check"><input class="form-check-input council-subject" type="checkbox" name="exam_subject_ids[]" value="<?=(int)$s['id']?>" <?=in_array((int)$s['id'],$data['exam_subject_ids'],true)?'checked':''?> <?= !in_array($data['council_type'],['grading','appeal'],true)?'disabled':'' ?>><span class="form-check-label"><?=e($s['subject_code'].' — '.$s['name'])?></span></label><?php endforeach;?></div>
<div class="form-text" id="subject_hint">Hội đồng chấm thi và phúc khảo chọn một hoặc nhiều môn. Hội đồng ra đề chọn đúng một môn.</div>
<?php endif;?></fieldset>
<hr class="my-4"><h2 class="h5 fw-bold">Thành viên</h2><p class="text-muted small">Chỉ cán bộ đang hoạt động mới được chọn. Hội đồng chấm thi phải có ít nhất một Cán bộ nhập phách và một Cán bộ nhập điểm, do hai cán bộ khác nhau đảm nhiệm. Với hội đồng ra đề, hãy nhập môn giảng dạy trong trường “Vai trò nghiệp vụ” của cán bộ, ví dụ: Giáo viên môn Toán, Giáo viên môn Ngữ văn.</p>
<div class="border rounded-3 p-3 mb-3 bg-light">
<div class="fw-semibold mb-1">Nhập nhanh thành viên từ Excel (.xlsx) hoặc CSV (.csv)</div>
<div class="small text-muted mb-2">File gồm các cột: Họ và tên, Đơn vị công tác, Email (không bắt buộc), Vai trò, Nhiệm vụ. Thay các dòng minh họa bằng cán bộ đang có trong hệ thống. Cán bộ được nhận diện theo Email, hoặc theo Họ tên + Đơn vị công tác. Hội đồng coi thi: để trống Vai trò thì tính là Cán bộ coi thi. Tối đa 2 MB.
<a class="council-template" data-format="xlsx" href="?template=1&amp;format=xlsx&amp;type=<?=e($data['council_type'])?>">Tải mẫu .xlsx</a> · <a class="council-template" data-format="csv" href="?template=1&amp;format=csv&amp;type=<?=e($data['council_type'])?>">Tải mẫu .csv</a></div>
<div class="d-flex flex-wrap gap-2"><input class="form-control w-auto flex-grow-1" type="file" name="members_excel" accept=".xlsx,.csv"><button class="btn btn-outline-primary" type="submit" name="action" value="import_members" formnovalidate>Nhập từ file</button></div>
</div>
<div id="members"></div><button type="button" class="btn btn-outline-primary mt-2" id="add_member">+ Thêm thành viên</button>
<div class="mt-4 d-flex gap-2"><button class="btn btn-primary" id="create_council" type="submit" name="action" value="create">Xác nhận thành lập</button><a class="btn btn-outline-secondary" href="<?=e(url('/hoi-dong/index.php?period_id='.$periodId))?>">Hủy</a></div>
</form></div></div></div>
<script>
const initialMembers=<?=json_encode($data['members'],JSON_UNESCAPED_UNICODE|JSON_HEX_TAG|JSON_HEX_AMP|JSON_HEX_APOS|JSON_HEX_QUOT)?>;
const staff=<?=json_encode(array_map(fn($s)=>['id'=>(int)$s['id'],'name'=>$s['full_name'].' - '.$s['workplace'],'active'=>(int)$s['active'],'subject_ids'=>array_map('intval',$s['subject_ids'] ?? [])],$staff),JSON_UNESCAPED_UNICODE|JSON_HEX_TAG|JSON_HEX_AMP|JSON_HEX_APOS|JSON_HEX_QUOT)?>;
const box=document.getElementById('members');const type=document.getElementById('council_type');
function html(value){return String(value ?? '').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));}
const councilRoles=<?=json_encode(array_combine(COUNCIL_TYPES,array_map('council_member_roles',COUNCIL_TYPES)),JSON_UNESCAPED_UNICODE|JSON_HEX_TAG|JSON_HEX_AMP|JSON_HEX_APOS|JSON_HEX_QUOT)?>;
function roleOptions(value=''){
 return '<option value="">-- Chọn vai trò --</option>'+Object.entries(councilRoles[type.value]||{}).map(([code,label])=>`<option value="${html(code)}" ${code===value?'selected':''}>${html(label)}</option>`).join('');
}function memberOptions(selectedId='',subjectId=0){
 let opts='<option value="">-- Chọn cán bộ --</option>';
 staff.filter(s=>{
   if(s.active!==1)return false;
   if(type.value==='question'){
     if(!subjectId)return false;
     return s.subject_ids.includes(Number(subjectId));
   }
   return true;
 }).forEach(s=>opts+=`<option value="${s.id}" ${String(selectedId||'')===String(s.id)?'selected':''}>${html(s.name)}</option>`);
 return opts;
}
function addMember(row={}){
 const d=document.createElement('div');d.className='row g-2 align-items-end mb-2 member-row';
 const subjectId=type.value==='question'?parseInt(document.getElementById('single_subject')?.value||'0',10):0;
 d.innerHTML=`<div class="col-md-4"><label class="form-label">Cán bộ</label><select class="form-select" name="staff_id[]" required>${memberOptions(row.staff_id||'',subjectId)}</select></div><div class="col-md-3 role"><label class="form-label">Vai trò</label><select class="form-select" name="role_name[]" required>${roleOptions(row.role_name||'')}</select></div><div class="col-md-4"><label class="form-label">Nhiệm vụ</label><input class="form-control" name="task_name[]" value="${html(row.task_name||'')}"></div><div class="col-md-1"><button type="button" class="btn btn-outline-danger remove">Xóa</button></div>`;
 d.querySelector('.remove').onclick=()=>d.remove();box.appendChild(d);
}
function sync(){
const single=type.value==='question';
const select=document.getElementById('single_subject');
const subjectId=single?parseInt(select?.value||'0',10):0;
document.querySelectorAll('.member-row').forEach(row=>{
 const memberSelect=row.querySelector('[name="staff_id[]"]');
 if(memberSelect){
   const selected=memberSelect.value;
   memberSelect.innerHTML=memberOptions(selected,subjectId);
 }
});
const multiple=document.getElementById('multiple_subjects');
if(select){
 if(single && select.disabled){const checked=document.querySelector('.council-subject:checked');if(checked)select.value=checked.value;}
 select.disabled=!single;select.required=single;select.hidden=!single;
 select.onchange=sync;
}
if(type.value==='question'){
 document.getElementById('create_council').disabled=!select || !select.value;
}else if(type.value==='grading'||type.value==='appeal'){
 document.getElementById('create_council').disabled=!document.querySelector('.council-subject:checked');
}else{
 document.getElementById('create_council').disabled=false;
}
if(multiple)multiple.hidden=single;
document.querySelectorAll('.council-subject').forEach(input=>{
 input.disabled=!['grading','appeal'].includes(type.value);
});
document.querySelectorAll('.council-template').forEach(link=>{link.href='?template=1&format='+link.dataset.format+'&type='+encodeURIComponent(type.value);});
document.getElementById('site_wrap').style.display=type.value==='invigilation'?'block':'none';document.getElementById('subject_wrap').style.display=type.value==='invigilation'?'none':'block';document.querySelectorAll('[name="role_name[]"]').forEach(select=>{const value=select.value;select.innerHTML=roleOptions(value);});}
document.getElementById('add_member').onclick=()=>addMember();if(initialMembers.length)initialMembers.forEach(addMember);else addMember();type.onchange=sync;sync();
</script>
<?php
admin_layout_end();
