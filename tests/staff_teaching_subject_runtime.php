<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(2);
ini_set('session.save_path',sys_get_temp_dir());
require_once __DIR__.'/../includes/staff_service.php';
require_once __DIR__.'/../includes/staff_import_service.php';
$p=db();$checks=0;
function subject_check(bool $ok,string $label):void{global $checks;if(!$ok)throw new RuntimeException($label);echo 'PASS ',++$checks,': ',$label,PHP_EOL;}
function subject_reject(callable $op,string $label):void{try{$op();}catch(InvalidArgumentException $e){subject_check(true,$label);return;}throw new RuntimeException('Expected rejection: '.$label);}
foreach(['councils'=>'id INT PRIMARY KEY,name VARCHAR(200),council_type VARCHAR(30),status VARCHAR(20)',
'council_members'=>'council_id INT,staff_id INT',
'council_subjects'=>'council_id INT,exam_subject_id INT',
'exam_subjects'=>'id INT PRIMARY KEY,subject_code VARCHAR(10)',
'schools'=>'id INT PRIMARY KEY,name VARCHAR(150),active INT,school_code VARCHAR(30),level VARCHAR(10)',
'staff'=>'id BIGINT AUTO_INCREMENT PRIMARY KEY,user_id BIGINT NULL,school_id INT NULL,full_name VARCHAR(150),workplace VARCHAR(255),phone VARCHAR(30),email VARCHAR(150),staff_role VARCHAR(100),teaching_subject_code VARCHAR(10) NULL,active INT,created_at DATETIME DEFAULT CURRENT_TIMESTAMP,updated_at DATETIME DEFAULT CURRENT_TIMESTAMP',
'users'=>'id BIGINT AUTO_INCREMENT PRIMARY KEY,username VARCHAR(50),password_hash VARCHAR(255),full_name VARCHAR(150),role VARCHAR(30),email VARCHAR(150),phone VARCHAR(30),active INT,created_at DATETIME,updated_at DATETIME',
'roles'=>'id INT PRIMARY KEY,code VARCHAR(30),active INT','user_roles'=>'user_id BIGINT,role_id INT'
] as $table=>$ddl)$p->exec("CREATE TEMPORARY TABLE `$table` ($ddl) ENGINE=InnoDB");
foreach(['VAN','TOAN','NN'] as $code)subject_check(teaching_subject_require($code)===$code,'Accept one subject '.$code);
foreach([null,'',[],['VAN','TOAN'],'VAN,TOAN','HISTORY'] as $invalid)subject_reject(fn()=>teaching_subject_require($invalid),'Reject missing, multiple or unknown subject');
$data=['full_name'=>'Giáo viên mô phỏng TP.HCM','workplace'=>'Đơn vị mô phỏng TP.HCM','school_id'=>null,'phone'=>'','email'=>'','staff_role'=>'Giáo viên','teaching_subject_code'=>'VAN'];
[$normalized,$errors]=staff_validate($data);subject_check(!$errors && $normalized['teaching_subject_code']==='VAN','Form validates selected subject');
$invalid=$data;unset($invalid['teaching_subject_code']);[, $errors]=staff_validate($invalid);subject_check(isset($errors['teaching_subject_code']),'Form reports missing subject');
$id=staff_create($data);subject_check(staff_find($id)['teaching_subject_code']==='VAN','Create persists teaching subject');
$data['teaching_subject_code']='TOAN';staff_update($id,$data);subject_check(staff_find($id)['teaching_subject_code']==='TOAN','Edit changes one subject');
subject_reject(fn()=>staff_create($invalid),'Service cannot bypass subject validation');
$p->exec('INSERT INTO schools VALUES(1,"Trường mô phỏng TP.HCM",1,"MP","THCS")');$p->exec('INSERT INTO roles VALUES(1,"teacher",1)');
$account=$data;$account['full_name']='Giáo viên tài khoản mô phỏng';$account['school_id']=1;$account['teaching_subject_code']='NN';
$accountId=staff_create_with_account($account,['username'=>'subject_test_teacher','password'=>'OnlyFixture123!']);
subject_check(staff_find($accountId)['teaching_subject_code']==='NN','Account creation persists subject with staff');
subject_check((int)$p->query('SELECT COUNT(*) FROM user_roles')->fetchColumn()===1,'Teacher account role remains linked');
$row=['_line_number'=>2,'full_name'=>'Giáo viên nhập mô phỏng','workplace'=>'TP.HCM','phone'=>'','email'=>'','staff_role'=>'Giáo viên','teaching_subject_code'=>'VAN','active'=>'1'];
$batch=staff_import_validate_batch($p,[$row]);subject_check($batch['can_import'],'Import accepts valid subject');
subject_check(staff_import_execute($p,$batch['normalized_rows'])===1,'Import saves row');
subject_check($p->query('SELECT teaching_subject_code FROM staff ORDER BY id DESC LIMIT 1')->fetchColumn()==='VAN','Import persists subject');
foreach(['','VAN,TOAN','OTHER'] as $code){$bad=$row;$bad['teaching_subject_code']=$code;$result=staff_import_validate_batch($p,[$bad]);subject_check(!$result['can_import'] && in_array('teaching_subject_code',array_column($result['errors'],'column'),true),'Import flags invalid subject');}
$before=(int)$p->query('SELECT COUNT(*) FROM staff')->fetchColumn();$bad=$row;$bad['teaching_subject_code']='OTHER';
subject_reject(fn()=>staff_import_execute($p,[$row,$bad]),'Invalid subject during confirmation rolls back whole batch');
subject_check((int)$p->query('SELECT COUNT(*) FROM staff')->fetchColumn()===$before && !$p->inTransaction(),'No partial import');
$file=tempnam(sys_get_temp_dir(),'staff_subject_');
try{$h=fopen($file,'w');fputcsv($h,STAFF_IMPORT_HEADERS);fputcsv($h,['Giáo viên CSV','TP.HCM','','','Giáo viên','NN','1']);fclose($h);$parsed=staff_import_parse_csv($file);subject_check($parsed[0]['teaching_subject_code']==='NN','CSV seven-column format roundtrip');}finally{unlink($file);}
$p->exec('INSERT INTO councils VALUES(1,"Hội đồng Toán mô phỏng","question","established")');
$p->exec('INSERT INTO council_members VALUES(1,'.(int)$id.')');$p->exec('INSERT INTO council_subjects VALUES(1,1)');$p->exec('INSERT INTO exam_subjects VALUES(1,"TOAN")');
$changed=$data;$changed['teaching_subject_code']='VAN';$blocked=false;
try{staff_update($id,$changed);}catch(RuntimeException $e){$blocked=str_contains($e->getMessage(),'đang thuộc hội đồng');}
subject_check($blocked && staff_find($id)['teaching_subject_code']==='TOAN','Subject change blocked while assigned to active question council');
staff_update($id,$data);subject_check(staff_find($id)['teaching_subject_code']==='TOAN','Other edits remain allowed');
subject_check(count(staff_list('Giáo viên','TOAN'))===1,'Combined name and subject filter');
subject_check(count(staff_list('not-found','TOAN'))===0,'Search empty result');
$p->exec('INSERT INTO staff(full_name,workplace,active) VALUES("Giáo viên cũ","TP.HCM",1)');
subject_check(count(staff_list('','unclassified'))===1,'Filter unclassified staff');
$p->exec('UPDATE councils SET status="cancelled" WHERE id=1');staff_update($id,$changed);
subject_check(staff_find($id)['teaching_subject_code']==='VAN','Subject can change after council cancellation');
subject_check(teaching_subject_label(null)==='Chưa cập nhật','Legacy staff remain unclassified');
echo "Passed $checks checks with temporary tables only.\n";
