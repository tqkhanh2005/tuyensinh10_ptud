<?php
/**
 * FR/UC: UC08–11 — Thành lập hội đồng.
 * Vai trò: Người có quyền council.manage.
 * Mô tả: Cung cấp phần dùng chung cho thành lập hội đồng.
 * Luồng: Chọn kỳ và loại -> chọn thành viên -> kiểm tra và lưu.
 * Dữ liệu: councils, council_members, council_subjects.
 */
declare(strict_types=1);

require_once __DIR__ . '/../../includes/core/db.php';

const COUNCIL_TYPES = ['invigilation', 'grading', 'appeal', 'question'];

function council_member_roles(string $type): array
{
    return [
        'invigilation'=>['council_chair'=>'Chủ tịch Hội đồng coi thi','invigilator'=>'Cán bộ coi thi'],
        'grading'=>['paper_officer'=>'Cán bộ nhập phách','score_officer'=>'Cán bộ nhập điểm'],
        'appeal'=>['appeal_officer'=>'Hội đồng chấm thi phúc khảo'],
        'question'=>['ra đề'=>'Ra đề','phản biện'=>'Phản biện','thẩm định'=>'Thẩm định'],
    ][$type] ?? [];
}

function council_type_label(string $type): string
{
    return [
        'invigilation' => 'Hội đồng coi thi',
        'grading' => 'Hội đồng chấm thi',
        'appeal' => 'Hội đồng chấm thi phúc khảo',
        'question' => 'Hội đồng ra đề',
    ][$type] ?? $type;
}

function council_list(PDO $pdo, int $periodId, ?string $type = null): array
{
    $sql = 'SELECT c.*, es.name AS site_name, GROUP_CONCAT(DISTINCT s.name ORDER BY s.id SEPARATOR \' | \') AS subjects
            FROM councils c
            LEFT JOIN exam_sites es ON es.id=c.exam_site_id
            LEFT JOIN council_subjects cs ON cs.council_id=c.id
            LEFT JOIN exam_subjects s ON s.id=cs.exam_subject_id
            WHERE c.admission_period_id=:period';
    $params = ['period' => $periodId];
    if ($type !== null && in_array($type, COUNCIL_TYPES, true)) {
        $sql .= ' AND c.council_type=:type';
        $params['type'] = $type;
    }
    $sql .= ' GROUP BY c.id ORDER BY c.id DESC';
    $q = $pdo->prepare($sql);
    $q->execute($params);
    return $q->fetchAll();
}

function council_normalize_subject_text(string $text): string
{
    $text = mb_strtolower(trim($text), 'UTF-8');
    $text = council_ascii($text);
    return preg_replace('/[^a-z0-9]+/', ' ', strtolower($text)) ?? '';
}

/** Infer staff subject scope from the existing staff_role text until a dedicated subject column is available. */
function council_staff_subject_ids(PDO $pdo, int $periodId, int $staffId): array
{
    if ($periodId < 1 || $staffId < 1) return [];
    $q = $pdo->prepare('SELECT id,subject_code,name FROM exam_subjects WHERE admission_period_id=:period ORDER BY id');
    $q->execute(['period' => $periodId]);
    $subjects = $q->fetchAll();
    $staff = $pdo->prepare('SELECT staff_role FROM staff WHERE id=:id');
    $staff->execute(['id' => $staffId]);
    $role = council_normalize_subject_text((string)$staff->fetchColumn());
    if ($role === '') return [];

    $aliases = [
        'ngữ văn' => ['ngu van', 'van'],
        'toán' => ['toan'],
        'ngoại ngữ' => ['ngoai ngu', 'tieng anh', 'anh', 'english'],
    ];
    $ids = [];
    foreach ($subjects as $subject) {
        $normalizedName = council_normalize_subject_text((string)$subject['name']);
        $normalizedCode = council_normalize_subject_text((string)$subject['subject_code']);
        $terms = [$normalizedName, $normalizedCode];
        foreach ($aliases as $subjectName => $subjectAliases) {
            $normalizedAliasName = council_normalize_subject_text($subjectName);
            if (str_contains($normalizedName, $normalizedAliasName)) {
                $terms = array_merge($terms, $subjectAliases);
            }
        }
        foreach ($terms as $term) {
            $term = trim((string)$term);
            if ($term !== '' && preg_match('/(^| )'.preg_quote($term,'/').'($| )/', $role)) {
                $ids[] = (int)$subject['id'];
                break;
            }
        }
    }
    return array_values(array_unique($ids));
}

function council_staff(PDO $pdo, int $periodId = 0): array
{
    $staff = $pdo->query('SELECT id,full_name,workplace,staff_role,active FROM staff ORDER BY active DESC,full_name,id')->fetchAll();
    foreach ($staff as &$row) {
        $row['subject_ids'] = council_staff_subject_ids($pdo, $periodId, (int)$row['id']);
    }
    unset($row);
    return $staff;
}

function council_subjects(PDO $pdo, int $periodId): array
{
    $q = $pdo->prepare('SELECT id,subject_code,name,exam_date,start_time,end_time FROM exam_subjects WHERE admission_period_id=:p ORDER BY exam_date,start_time,id');
    $q->execute(['p'=>$periodId]);
    return $q->fetchAll();
}

function council_sites(PDO $pdo, int $periodId): array
{
    $q = $pdo->prepare('SELECT id,site_code,name FROM exam_sites WHERE admission_period_id=:p ORDER BY name,id');
    $q->execute(['p'=>$periodId]);
    return $q->fetchAll();
}

function council_validate_members(PDO $pdo, array $members, string $type, int $periodId = 0, array $subjectIds = []): array
{
    if (!$members) {
        if($type==='grading')throw new InvalidArgumentException('Hội đồng chấm thi phải có ít nhất một Cán bộ nhập phách và một Cán bộ nhập điểm.');
        throw new InvalidArgumentException('[MISSING SPECIFICATION] Số lượng tối thiểu thành viên hội đồng chưa được đặc tả.');
    }
    $ids=[]; $normalized=[];
    foreach ($members as $member) {
        $staffId=(int)($member['staff_id'] ?? 0);
        if ($staffId<1) throw new InvalidArgumentException('Cán bộ - giáo viên không hợp lệ.');
        if (isset($ids[$staffId])) throw new InvalidArgumentException('Không được trùng thành viên trong cùng hội đồng.');
        $ids[$staffId]=true;
        $role=trim((string)($member['role_name'] ?? ''));
        if(!array_key_exists($role,council_member_roles($type)))throw new InvalidArgumentException('Vai trò không thuộc loại hội đồng đã chọn.');
        $task=trim((string)($member['task_name'] ?? ''));
        if ($type==='question' && $role==='') {
            throw new InvalidArgumentException('Hội đồng ra đề phải phân công vai trò ra đề, phản biện hoặc thẩm định cho từng thành viên.');
        }
        if ($type==='question' && !in_array($role,['ra đề','phản biện','thẩm định'],true)) {
            throw new InvalidArgumentException('Vai trò Hội đồng ra đề không hợp lệ.');
        }
        $normalized[]=['staff_id'=>$staffId,'role_name'=>$role!==''?$role:null,'task_name'=>$task!==''?$task:null];
    }
    if($type==='invigilation'){
        $chairs=count(array_filter($normalized,static fn(array $m):bool=>$m['role_name']==='council_chair'));
        if($chairs!==1)throw new InvalidArgumentException('Hội đồng coi thi phải có đúng một Chủ tịch Hội đồng coi thi.');
    }
    if($type==='grading'){
        $roles=array_column($normalized,'role_name');
        if(!in_array('paper_officer',$roles,true) || !in_array('score_officer',$roles,true)){
            throw new InvalidArgumentException('Hội đồng chấm thi phải có ít nhất một Cán bộ nhập phách và một Cán bộ nhập điểm.');
        }
    }
    if ($type === 'question') {
        if (count($subjectIds) !== 1) {
            throw new InvalidArgumentException('Hội đồng ra đề phải gắn đúng một môn thi.');
        }
        $questionSubjectId = (int)$subjectIds[0];
        foreach ($normalized as $member) {
            $staffId = (int)$member['staff_id'];
            $matchedSubjectIds = council_staff_subject_ids($pdo, $periodId, $staffId);
            if (!in_array($questionSubjectId, $matchedSubjectIds, true)) {
                $q = $pdo->prepare('SELECT full_name,staff_role FROM staff WHERE id=?');
                $q->execute([$staffId]);
                $staff = $q->fetch();
                throw new InvalidArgumentException('Cán bộ '.$staff['full_name'].' không dạy môn thi đang chọn (vai trò hiện tại: '.$staff['staff_role'].').');
            }
        }
    }
    $placeholders=implode(',',array_fill(0,count($ids),'?'));
    if($type==='invigilation' && $periodId>0){
        // Mỗi cán bộ chỉ thuộc một hội đồng coi thi trong cùng kỳ tuyển sinh.
        $q=$pdo->prepare("SELECT st.full_name,c.name AS council_name FROM council_members cm JOIN councils c ON c.id=cm.council_id AND c.council_type='invigilation' AND c.admission_period_id=? JOIN staff st ON st.id=cm.staff_id WHERE cm.staff_id IN ($placeholders) LIMIT 1");
        $q->execute(array_merge([$periodId],array_keys($ids)));
        if($dup=$q->fetch())throw new InvalidArgumentException('Cán bộ '.$dup['full_name'].' đã thuộc hội đồng coi thi "'.$dup['council_name'].'" trong kỳ này. Mỗi cán bộ chỉ được thuộc một hội đồng coi thi.');
    }
    $q=$pdo->prepare("SELECT id,active FROM staff WHERE id IN ($placeholders)");
    $q->execute(array_keys($ids));
    $found=[];
    foreach($q as $row){
        $found[(int)$row['id']] = (int)$row['active'];
    }
    foreach(array_keys($ids) as $id){
        if(!array_key_exists($id,$found)) throw new InvalidArgumentException('Cán bộ - giáo viên không tồn tại.');
        if($found[$id]!==1) throw new InvalidArgumentException('Cán bộ - giáo viên không hoạt động, không thể tham gia hội đồng.');
    }
    return $normalized;
}

require_once __DIR__.'/../../ky-thi/services/exam_organization_service.php';

require_once __DIR__.'/../../includes/core/excel_service.php';

/** Các cột của file Excel nhập thành viên hội đồng. */
function council_import_headers(): array
{
    return ['Họ và tên','Đơn vị công tác','Email','Vai trò','Nhiệm vụ'];
}

function council_import_key(string $value): string
{
    return preg_replace('/\s+/u',' ',mb_strtolower(trim($value),'UTF-8')) ?? '';
}

/** Kiểm tra file tải lên rồi đọc thành danh sách thành viên (staff_id, role_name, task_name). */
function council_import_members(PDO $pdo, array $file, string $type): array
{
    if(($file['error'] ?? UPLOAD_ERR_NO_FILE)!==UPLOAD_ERR_OK || !is_uploaded_file((string)($file['tmp_name'] ?? '')))throw new InvalidArgumentException('Không thể tải file. Vui lòng chọn file Excel (.xlsx) hoặc CSV.');
    if(($file['size'] ?? 0)>2*1024*1024)throw new InvalidArgumentException('File không được vượt quá 2 MB.');
    $ext=strtolower(pathinfo((string)($file['name'] ?? ''),PATHINFO_EXTENSION));
    if(!in_array($ext,['xlsx','csv'],true))throw new InvalidArgumentException('Sai định dạng file. Chỉ chấp nhận file Excel .xlsx hoặc .csv.');
    return council_import_table($pdo,excel_parse_upload((string)$file['tmp_name'],(string)$file['name']),$type);
}

/**
 * Đối chiếu từng dòng với bảng staff: ưu tiên email, nếu không có thì họ tên + đơn vị.
 * Sai dòng nào báo rõ dòng đó và không nhập gì cả.
 */
function council_import_table(PDO $pdo, array $table, string $type): array
{
    if(!in_array($type,COUNCIL_TYPES,true))throw new InvalidArgumentException('Loại hội đồng không hợp lệ.');
    $headers=array_map(static fn($v)=>council_import_key((string)$v),array_shift($table) ?? []);
    $aliases=['name'=>['họ và tên','họ tên','tên cán bộ'],'workplace'=>['đơn vị công tác','đơn vị','nơi công tác'],'email'=>['email'],'role'=>['vai trò'],'task'=>['nhiệm vụ']];
    $map=[];
    foreach($aliases as $key=>$names){
        $found=array_keys(array_filter($headers,static fn($h)=>in_array($h,$names,true)));
        if(count($found)>1)throw new InvalidArgumentException('File có nhiều hơn một cột "'.$names[0].'".');
        if($found)$map[$key]=$found[0];
    }
    if(!isset($map['name']))throw new InvalidArgumentException('File phải có cột "Họ và tên". Hãy dùng file mẫu.');

    $byEmail=[];$byNameWork=[];$byName=[];
    foreach($pdo->query('SELECT id,full_name,workplace,email,active FROM staff')->fetchAll() as $s){
        $row=['id'=>(int)$s['id'],'active'=>(int)$s['active']];
        if(trim((string)$s['email'])!=='')$byEmail[council_import_key((string)$s['email'])][]=$row;
        $byNameWork[council_import_key((string)$s['full_name']).'|'.council_import_key((string)$s['workplace'])][]=$row;
        $byName[council_import_key((string)$s['full_name'])][]=$row;
    }
    $roleMap=[];
    foreach(council_member_roles($type) as $code=>$label){$roleMap[council_import_key($code)]=$code;$roleMap[council_import_key($label)]=$code;}

    $members=[];$errors=[];$seen=[];$line=1;
    foreach($table as $cells){
        $line++;
        if(!array_filter($cells,static fn($v)=>trim((string)$v)!==''))continue;
        if(count($members)>=300)throw new InvalidArgumentException('Mỗi lần chỉ nhập tối đa 300 thành viên.');
        $get=static fn(string $k):string=>isset($map[$k])?trim((string)($cells[$map[$k]] ?? '')):'';
        $name=$get('name');$workplace=$get('workplace');$email=$get('email');$roleText=$get('role');
        if($name===''){$errors[]='Dòng '.$line.': thiếu họ và tên.';continue;}
        if($email!==''){
            $matches=$byEmail[council_import_key($email)] ?? [];
            $where='email "'.$email.'"';
        }elseif($workplace!==''){
            $matches=$byNameWork[council_import_key($name).'|'.council_import_key($workplace)] ?? [];
            $where='"'.$name.'" tại "'.$workplace.'"';
        }else{
            $matches=$byName[council_import_key($name)] ?? [];
            $where='"'.$name.'"';
        }
        if(!$matches){$errors[]='Dòng '.$line.': không tìm thấy cán bộ '.$where.' trong danh sách cán bộ.';continue;}
        if(count($matches)>1){$errors[]='Dòng '.$line.': có nhiều cán bộ trùng '.$where.'. Hãy ghi thêm Email hoặc Đơn vị công tác.';continue;}
        if($matches[0]['active']!==1){$errors[]='Dòng '.$line.': cán bộ '.$where.' không còn hoạt động.';continue;}
        $staffId=$matches[0]['id'];
        if(isset($seen[$staffId])){$errors[]='Dòng '.$line.': cán bộ '.$where.' bị trùng với dòng '.$seen[$staffId].'.';continue;}
        if($roleText===''){
            if($type!=='invigilation'){$errors[]='Dòng '.$line.': thiếu vai trò.';continue;}
            $role='invigilator';
        }else{
            $role=$roleMap[council_import_key($roleText)] ?? null;
            if($role===null){$errors[]='Dòng '.$line.': vai trò "'.$roleText.'" không thuộc loại hội đồng này.';continue;}
        }
        $seen[$staffId]=$line;
        $members[]=['staff_id'=>$staffId,'role_name'=>$role,'task_name'=>$get('task')];
    }
    if($errors)throw new InvalidArgumentException(implode("\n",array_slice($errors,0,10)).(count($errors)>10?"\n... và ".(count($errors)-10).' lỗi khác.':''));
    if(!$members)throw new InvalidArgumentException('File không có dòng dữ liệu.');
    return $members;
}

/** Mật khẩu mặc định của tài khoản hội đồng (không bắt buộc đổi; cán bộ có thể tự đổi trong menu Tài khoản). */
const COUNCIL_DEFAULT_PASSWORD='1111';

/** Tiền tố tên tài khoản theo loại hội đồng: CT = chấm thi / coi thi, PK = phúc khảo. */
function council_username_prefix(string $type): string
{
    return ['invigilation'=>'CT','grading'=>'CHT','appeal'=>'PK'][$type] ?? 'HD';
}

/** Bỏ dấu tiếng Việt; không phụ thuộc extension intl. */
function council_ascii(string $text): string
{
    return strtr($text,['À'=>'A','Á'=>'A','Â'=>'A','Ã'=>'A','Ä'=>'A','Å'=>'A','Ç'=>'C','È'=>'E','É'=>'E','Ê'=>'E','Ë'=>'E','Ì'=>'I','Í'=>'I','Î'=>'I','Ï'=>'I','Ñ'=>'N','Ò'=>'O','Ó'=>'O','Ô'=>'O','Õ'=>'O','Ö'=>'O','Ù'=>'U','Ú'=>'U','Û'=>'U','Ü'=>'U','Ý'=>'Y','à'=>'a','á'=>'a','â'=>'a','ã'=>'a','ä'=>'a','å'=>'a','ç'=>'c','è'=>'e','é'=>'e','ê'=>'e','ë'=>'e','ì'=>'i','í'=>'i','î'=>'i','ï'=>'i','ñ'=>'n','ò'=>'o','ó'=>'o','ô'=>'o','õ'=>'o','ö'=>'o','ù'=>'u','ú'=>'u','û'=>'u','ü'=>'u','ý'=>'y','ÿ'=>'y','Ā'=>'A','ā'=>'a','Ă'=>'A','ă'=>'a','Ą'=>'A','ą'=>'a','Ć'=>'C','ć'=>'c','Ĉ'=>'C','ĉ'=>'c','Ċ'=>'C','ċ'=>'c','Č'=>'C','č'=>'c','Ď'=>'D','ď'=>'d','Đ'=>'D','đ'=>'d','Ē'=>'E','ē'=>'e','Ĕ'=>'E','ĕ'=>'e','Ė'=>'E','ė'=>'e','Ę'=>'E','ę'=>'e','Ě'=>'E','ě'=>'e','Ĝ'=>'G','ĝ'=>'g','Ğ'=>'G','ğ'=>'g','Ġ'=>'G','ġ'=>'g','Ģ'=>'G','ģ'=>'g','Ĥ'=>'H','ĥ'=>'h','Ĩ'=>'I','ĩ'=>'i','Ī'=>'I','ī'=>'i','Ĭ'=>'I','ĭ'=>'i','Į'=>'I','į'=>'i','İ'=>'I','Ĵ'=>'J','ĵ'=>'j','Ķ'=>'K','ķ'=>'k','Ĺ'=>'L','ĺ'=>'l','Ļ'=>'L','ļ'=>'l','Ľ'=>'L','ľ'=>'l','Ń'=>'N','ń'=>'n','Ņ'=>'N','ņ'=>'n','Ň'=>'N','ň'=>'n','Ō'=>'O','ō'=>'o','Ŏ'=>'O','ŏ'=>'o','Ő'=>'O','ő'=>'o','Ŕ'=>'R','ŕ'=>'r','Ŗ'=>'R','ŗ'=>'r','Ř'=>'R','ř'=>'r','Ś'=>'S','ś'=>'s','Ŝ'=>'S','ŝ'=>'s','Ş'=>'S','ş'=>'s','Š'=>'S','š'=>'s','Ţ'=>'T','ţ'=>'t','Ť'=>'T','ť'=>'t','Ũ'=>'U','ũ'=>'u','Ū'=>'U','ū'=>'u','Ŭ'=>'U','ŭ'=>'u','Ů'=>'U','ů'=>'u','Ű'=>'U','ű'=>'u','Ų'=>'U','ų'=>'u','Ŵ'=>'W','ŵ'=>'w','Ŷ'=>'Y','ŷ'=>'y','Ÿ'=>'Y','Ź'=>'Z','ź'=>'z','Ż'=>'Z','ż'=>'z','Ž'=>'Z','ž'=>'z','Ơ'=>'O','ơ'=>'o','Ư'=>'U','ư'=>'u','Ǎ'=>'A','ǎ'=>'a','Ǐ'=>'I','ǐ'=>'i','Ǒ'=>'O','ǒ'=>'o','Ǔ'=>'U','ǔ'=>'u','Ǖ'=>'U','ǖ'=>'u','Ǘ'=>'U','ǘ'=>'u','Ǚ'=>'U','ǚ'=>'u','Ǜ'=>'U','ǜ'=>'u','Ǟ'=>'A','ǟ'=>'a','Ǡ'=>'A','ǡ'=>'a','Ǧ'=>'G','ǧ'=>'g','Ǩ'=>'K','ǩ'=>'k','Ǫ'=>'O','ǫ'=>'o','Ǭ'=>'O','ǭ'=>'o','ǰ'=>'j','Ǵ'=>'G','ǵ'=>'g','Ǹ'=>'N','ǹ'=>'n','Ǻ'=>'A','ǻ'=>'a','Ȁ'=>'A','ȁ'=>'a','Ȃ'=>'A','ȃ'=>'a','Ȅ'=>'E','ȅ'=>'e','Ȇ'=>'E','ȇ'=>'e','Ȉ'=>'I','ȉ'=>'i','Ȋ'=>'I','ȋ'=>'i','Ȍ'=>'O','ȍ'=>'o','Ȏ'=>'O','ȏ'=>'o','Ȑ'=>'R','ȑ'=>'r','Ȓ'=>'R','ȓ'=>'r','Ȕ'=>'U','ȕ'=>'u','Ȗ'=>'U','ȗ'=>'u','Ș'=>'S','ș'=>'s','Ț'=>'T','ț'=>'t','Ȟ'=>'H','ȟ'=>'h','Ȧ'=>'A','ȧ'=>'a','Ȩ'=>'E','ȩ'=>'e','Ȫ'=>'O','ȫ'=>'o','Ȭ'=>'O','ȭ'=>'o','Ȯ'=>'O','ȯ'=>'o','Ȱ'=>'O','ȱ'=>'o','Ȳ'=>'Y','ȳ'=>'y','Ḁ'=>'A','ḁ'=>'a','Ḃ'=>'B','ḃ'=>'b','Ḅ'=>'B','ḅ'=>'b','Ḇ'=>'B','ḇ'=>'b','Ḉ'=>'C','ḉ'=>'c','Ḋ'=>'D','ḋ'=>'d','Ḍ'=>'D','ḍ'=>'d','Ḏ'=>'D','ḏ'=>'d','Ḑ'=>'D','ḑ'=>'d','Ḓ'=>'D','ḓ'=>'d','Ḕ'=>'E','ḕ'=>'e','Ḗ'=>'E','ḗ'=>'e','Ḙ'=>'E','ḙ'=>'e','Ḛ'=>'E','ḛ'=>'e','Ḝ'=>'E','ḝ'=>'e','Ḟ'=>'F','ḟ'=>'f','Ḡ'=>'G','ḡ'=>'g','Ḣ'=>'H','ḣ'=>'h','Ḥ'=>'H','ḥ'=>'h','Ḧ'=>'H','ḧ'=>'h','Ḩ'=>'H','ḩ'=>'h','Ḫ'=>'H','ḫ'=>'h','Ḭ'=>'I','ḭ'=>'i','Ḯ'=>'I','ḯ'=>'i','Ḱ'=>'K','ḱ'=>'k','Ḳ'=>'K','ḳ'=>'k','Ḵ'=>'K','ḵ'=>'k','Ḷ'=>'L','ḷ'=>'l','Ḹ'=>'L','ḹ'=>'l','Ḻ'=>'L','ḻ'=>'l','Ḽ'=>'L','ḽ'=>'l','Ḿ'=>'M','ḿ'=>'m','Ṁ'=>'M','ṁ'=>'m','Ṃ'=>'M','ṃ'=>'m','Ṅ'=>'N','ṅ'=>'n','Ṇ'=>'N','ṇ'=>'n','Ṉ'=>'N','ṉ'=>'n','Ṋ'=>'N','ṋ'=>'n','Ṍ'=>'O','ṍ'=>'o','Ṏ'=>'O','ṏ'=>'o','Ṑ'=>'O','ṑ'=>'o','Ṓ'=>'O','ṓ'=>'o','Ṕ'=>'P','ṕ'=>'p','Ṗ'=>'P','ṗ'=>'p','Ṙ'=>'R','ṙ'=>'r','Ṛ'=>'R','ṛ'=>'r','Ṝ'=>'R','ṝ'=>'r','Ṟ'=>'R','ṟ'=>'r','Ṡ'=>'S','ṡ'=>'s','Ṣ'=>'S','ṣ'=>'s','Ṥ'=>'S','ṥ'=>'s','Ṧ'=>'S','ṧ'=>'s','Ṩ'=>'S','ṩ'=>'s','Ṫ'=>'T','ṫ'=>'t','Ṭ'=>'T','ṭ'=>'t','Ṯ'=>'T','ṯ'=>'t','Ṱ'=>'T','ṱ'=>'t','Ṳ'=>'U','ṳ'=>'u','Ṵ'=>'U','ṵ'=>'u','Ṷ'=>'U','ṷ'=>'u','Ṹ'=>'U','ṹ'=>'u','Ṻ'=>'U','ṻ'=>'u','Ṽ'=>'V','ṽ'=>'v','Ṿ'=>'V','ṿ'=>'v','Ẁ'=>'W','ẁ'=>'w','Ẃ'=>'W','ẃ'=>'w','Ẅ'=>'W','ẅ'=>'w','Ẇ'=>'W','ẇ'=>'w','Ẉ'=>'W','ẉ'=>'w','Ẋ'=>'X','ẋ'=>'x','Ẍ'=>'X','ẍ'=>'x','Ẏ'=>'Y','ẏ'=>'y','Ẑ'=>'Z','ẑ'=>'z','Ẓ'=>'Z','ẓ'=>'z','Ẕ'=>'Z','ẕ'=>'z','ẖ'=>'h','ẗ'=>'t','ẘ'=>'w','ẙ'=>'y','Ạ'=>'A','ạ'=>'a','Ả'=>'A','ả'=>'a','Ấ'=>'A','ấ'=>'a','Ầ'=>'A','ầ'=>'a','Ẩ'=>'A','ẩ'=>'a','Ẫ'=>'A','ẫ'=>'a','Ậ'=>'A','ậ'=>'a','Ắ'=>'A','ắ'=>'a','Ằ'=>'A','ằ'=>'a','Ẳ'=>'A','ẳ'=>'a','Ẵ'=>'A','ẵ'=>'a','Ặ'=>'A','ặ'=>'a','Ẹ'=>'E','ẹ'=>'e','Ẻ'=>'E','ẻ'=>'e','Ẽ'=>'E','ẽ'=>'e','Ế'=>'E','ế'=>'e','Ề'=>'E','ề'=>'e','Ể'=>'E','ể'=>'e','Ễ'=>'E','ễ'=>'e','Ệ'=>'E','ệ'=>'e','Ỉ'=>'I','ỉ'=>'i','Ị'=>'I','ị'=>'i','Ọ'=>'O','ọ'=>'o','Ỏ'=>'O','ỏ'=>'o','Ố'=>'O','ố'=>'o','Ồ'=>'O','ồ'=>'o','Ổ'=>'O','ổ'=>'o','Ỗ'=>'O','ỗ'=>'o','Ộ'=>'O','ộ'=>'o','Ớ'=>'O','ớ'=>'o','Ờ'=>'O','ờ'=>'o','Ở'=>'O','ở'=>'o','Ỡ'=>'O','ỡ'=>'o','Ợ'=>'O','ợ'=>'o','Ụ'=>'U','ụ'=>'u','Ủ'=>'U','ủ'=>'u','Ứ'=>'U','ứ'=>'u','Ừ'=>'U','ừ'=>'u','Ử'=>'U','ử'=>'u','Ữ'=>'U','ữ'=>'u','Ự'=>'U','ự'=>'u','Ỳ'=>'Y','ỳ'=>'y','Ỵ'=>'Y','ỵ'=>'y','Ỷ'=>'Y','ỷ'=>'y','Ỹ'=>'Y','ỹ'=>'y']);
}

/** Ví dụ: "Bùi Quang Huy" -> "BuiQuangHuy". */
function council_name_slug(string $fullName): string
{
    $parts=preg_split('/[^A-Za-z0-9]+/',council_ascii($fullName),-1,PREG_SPLIT_NO_EMPTY) ?: [];
    return implode('',array_map(static fn(string $w):string=>ucfirst(strtolower($w)),$parts));
}

/** Tên tài khoản cố định theo loại hội đồng và họ tên, không thêm số. */
function council_username(string $type,string $fullName): string
{
    $base=council_username_prefix($type).'_'.(council_name_slug($fullName) ?: 'CanBo');
    return substr($base,0,90);
}

/** Called inside council_create's transaction. Reuse only this staff member's closed-period account. */
function council_issue_account(PDO $pdo,string $type,string $fullName,int $staffId,string $role): array
{
    if(!$pdo->inTransaction())throw new LogicException('Cấp tài khoản hội đồng phải nằm trong giao dịch.');
    $username=council_username($type,$fullName);
    $q=$pdo->prepare('SELECT id FROM roles WHERE code=? AND active=1');$q->execute([$role]);$roleId=$q->fetchColumn();
    if(!$roleId)throw new RuntimeException('Chưa cài đặt vai trò hội đồng.');
    $q=$pdo->prepare('SELECT id,active FROM users WHERE username=? FOR UPDATE');$q->execute([$username]);$existing=$q->fetch();
    $password=COUNCIL_DEFAULT_PASSWORD;
    if($existing){
        $q=$pdo->prepare('SELECT cm.staff_id,p.status FROM council_member_accounts ca JOIN council_members cm ON cm.id=ca.council_member_id JOIN councils c ON c.id=cm.council_id JOIN admission_periods p ON p.id=c.admission_period_id WHERE ca.user_id=? FOR UPDATE');
        $q->execute([(int)$existing['id']]);$links=$q->fetchAll();
        if(!$links || array_filter($links,static fn(array $link):bool=>(int)$link['staff_id']!==$staffId || $link['status']!=='closed')){
            throw new InvalidArgumentException('Tên tài khoản '.$username.' đã được sử dụng bởi cán bộ khác hoặc hội đồng có kỳ chưa đóng. Hệ thống không tự thêm số vào tên tài khoản.');
        }
        $userId=(int)$existing['id'];
        // Move the login to the new council; closed councils must not provide its current scope.
        $pdo->prepare('DELETE FROM council_member_accounts WHERE user_id=?')->execute([$userId]);
        $pdo->prepare('DELETE FROM user_roles WHERE user_id=?')->execute([$userId]);
        $pdo->prepare('UPDATE users SET password_hash=?,full_name=?,role=?,active=1,must_change_password=0,last_login_at=NULL WHERE id=?')->execute([password_hash($password,PASSWORD_DEFAULT),$fullName,$role,$userId]);
    }else{
        $pdo->prepare('INSERT INTO users(username,password_hash,full_name,role,active,must_change_password) VALUES(?,?,?,?,1,0)')->execute([$username,password_hash($password,PASSWORD_DEFAULT),$fullName,$role]);
        $userId=(int)$pdo->lastInsertId();
    }
    $pdo->prepare('INSERT INTO user_roles(user_id,role_id) VALUES(?,?)')->execute([$userId,$roleId]);
    return ['id'=>$userId,'username'=>$username,'password'=>$password];
}

function council_create(PDO $pdo, array $data): int
{
    $periodId=(int)($data['admission_period_id']??0);
    $type=trim((string)($data['council_type']??''));
    $name=trim((string)($data['name']??''));
    $siteId=(int)($data['exam_site_id']??0);
    $subjectIds=array_values(array_unique(array_map('intval',(array)($data['exam_subject_ids']??[]))));
    $members=council_validate_members($pdo,(array)($data['members']??[]),$type,$periodId,$subjectIds);
    if($periodId<1 || !in_array($type,COUNCIL_TYPES,true) || $name==='') throw new InvalidArgumentException('Thông tin hội đồng không hợp lệ.');
    if(!empty($data['start_at']) && !empty($data['end_at']) && strtotime((string)$data['end_at']) < strtotime((string)$data['start_at'])) throw new InvalidArgumentException('Thời gian kết thúc không được trước thời gian bắt đầu.');

    $pdo->beginTransaction();
    try{
        if($type==='invigilation')exam_organization_editable($pdo,$periodId);
        $p=$pdo->prepare('SELECT status FROM admission_periods WHERE id=:p FOR UPDATE');$p->execute(['p'=>$periodId]);
        $periodStatus=$p->fetchColumn();
        if($periodStatus===false) throw new InvalidArgumentException('Kỳ tuyển sinh không tồn tại.');
        if($periodStatus==='closed') throw new InvalidArgumentException('Kỳ tuyển sinh đã đóng; không thể thành lập hội đồng.');
        if($type==='invigilation'){
            if($siteId<1) throw new InvalidArgumentException('Hội đồng coi thi phải gắn với điểm thi.');
            $s=$pdo->prepare('SELECT id FROM exam_sites WHERE id=:s AND admission_period_id=:p FOR UPDATE');$s->execute(['s'=>$siteId,'p'=>$periodId]);
            if(!$s->fetchColumn()) throw new InvalidArgumentException('Điểm thi không thuộc kỳ tuyển sinh hiện tại.');
            if($subjectIds) throw new InvalidArgumentException('Hội đồng coi thi không được gắn môn thi theo đặc tả hiện tại.');
        } else {
            if(!$subjectIds) throw new InvalidArgumentException('Hội đồng phải được gắn với môn thi phụ trách.');
            if($type==='question' && count($subjectIds)!==1) throw new InvalidArgumentException('Hội đồng này phải gắn với đúng một môn thi phụ trách theo đặc tả.');
            if($siteId>0) throw new InvalidArgumentException('Chỉ hội đồng coi thi được gắn điểm thi.');
            $placeholders=implode(',',array_fill(0,count($subjectIds),'?'));
            $s=$pdo->prepare("SELECT id FROM exam_subjects WHERE admission_period_id=? AND id IN ($placeholders) FOR UPDATE");
            $s->execute(array_merge([$periodId],$subjectIds));
            $valid=array_map('intval',$s->fetchAll(PDO::FETCH_COLUMN));
            sort($valid); $expected=$subjectIds; sort($expected);
            if($valid!==$expected) throw new InvalidArgumentException('Có môn thi không thuộc kỳ tuyển sinh hiện tại.');
        }
        $start=trim((string)($data['start_at']??'')); $end=trim((string)($data['end_at']??''));
        $start=$start!==''?str_replace('T',' ',$start):null; $end=$end!==''?str_replace('T',' ',$end):null;
        $q=$pdo->prepare('INSERT INTO councils(admission_period_id,council_type,name,exam_site_id,start_at,end_at,location,status) VALUES(:p,:t,:n,:site,:start,:end,:location,"established")');
        $q->execute(['p'=>$periodId,'t'=>$type,'n'=>$name,'site'=>$siteId>0?$siteId:null,'start'=>$start,'end'=>$end,'location'=>trim((string)($data['location']??''))?:null]);
        $councilId=(int)$pdo->lastInsertId();
        if($subjectIds){
            $ins=$pdo->prepare('INSERT INTO council_subjects(council_id,exam_subject_id) VALUES(:c,:s)');
            foreach($subjectIds as $sid)$ins->execute(['c'=>$councilId,'s'=>$sid]);
        }
        $ins=$pdo->prepare('INSERT INTO council_members(council_id,staff_id,role_name,task_name) VALUES(:c,:s,:r,:task)');
        $credentials=[];
        foreach($members as $m){
            // Lock the staff row and recheck activity inside the account transaction.
            $q=$pdo->prepare('SELECT full_name FROM staff WHERE id=? AND active=1 FOR UPDATE');$q->execute([$m['staff_id']]);$fullName=$q->fetchColumn();
            if($fullName===false)throw new RuntimeException('Cán bộ không còn hoạt động.');
            $ins->execute(['c'=>$councilId,'s'=>$m['staff_id'],'r'=>$m['role_name'],'task'=>$m['task_name']]);
            $memberId=(int)$pdo->lastInsertId();
            // Hội đồng ra đề và Cán bộ coi thi chỉ là thành viên, không có tài khoản đăng nhập riêng.
            if($type==='question' || $m['role_name']==='invigilator')continue;
            $account=council_issue_account($pdo,$type,(string)$fullName,(int)$m['staff_id'],$m['role_name']);
            $userId=$account['id'];$username=$account['username'];$password=$account['password'];
            $pdo->prepare('INSERT INTO council_member_accounts(council_member_id,user_id,role_code) VALUES(?,?,?)')->execute([$memberId,$userId,$m['role_name']]);
            $credentials[]=['name'=>$fullName,'username'=>$username,'password'=>$password,'role'=>council_member_roles($type)[$m['role_name']]];
        }
        $pdo->commit();
        // One-time delivery in the authenticated creation response; never persisted or logged.
        $GLOBALS['council_created_credentials']=$credentials;
        return $councilId;
    }catch(Throwable $e){if($pdo->inTransaction())$pdo->rollBack();throw $e;}
}

function council_find(PDO $pdo,int $id):?array
{
    $q=$pdo->prepare('SELECT * FROM councils WHERE id=:id LIMIT 1');$q->execute(['id'=>$id]);$c=$q->fetch(); if(!$c)return null;
    $q=$pdo->prepare('SELECT cm.*,s.full_name,s.workplace,s.staff_role FROM council_members cm JOIN staff s ON s.id=cm.staff_id WHERE cm.council_id=:c ORDER BY cm.id');$q->execute(['c'=>$id]);$c['members']=$q->fetchAll();
    $q=$pdo->prepare('SELECT exam_subject_id FROM council_subjects WHERE council_id=:c ORDER BY exam_subject_id');$q->execute(['c'=>$id]);$c['subject_ids']=array_map('intval',$q->fetchAll(PDO::FETCH_COLUMN));
    return $c;
}

/**
 * Xóa hội đồng tạo sai: xóa thành viên, môn phụ trách và tài khoản đăng nhập do hội đồng tạo ra.
 * Nếu hội đồng đã phát sinh dữ liệu (phân công coi thi/chấm thi/phúc khảo, nhập điểm...) thì cơ sở dữ liệu
 * từ chối xóa và toàn bộ thao tác được hoàn tác, không mất dữ liệu nào.
 */
function council_delete(PDO $pdo,int $id): void
{
    if(!council_find($pdo,$id))throw new InvalidArgumentException('Hội đồng không tồn tại hoặc đã được xóa.');
    try{
        $pdo->beginTransaction();
        $q=$pdo->prepare('SELECT ca.user_id FROM council_member_accounts ca JOIN council_members cm ON cm.id=ca.council_member_id WHERE cm.council_id=?');
        $q->execute([$id]);
        $userIds=array_map('intval',$q->fetchAll(PDO::FETCH_COLUMN));
        $pdo->prepare('DELETE ca FROM council_member_accounts ca JOIN council_members cm ON cm.id=ca.council_member_id WHERE cm.council_id=?')->execute([$id]);
        $del=$pdo->prepare('DELETE FROM users WHERE id=? AND id NOT IN (SELECT user_id FROM council_member_accounts)');
        foreach($userIds as $uid)$del->execute([$uid]);
        $pdo->prepare('DELETE FROM councils WHERE id=?')->execute([$id]);
        $pdo->commit();
    }catch(PDOException $e){
        if($pdo->inTransaction())$pdo->rollBack();
        if($e->getCode()==='23000')throw new InvalidArgumentException('Hội đồng đã phát sinh dữ liệu (phân công coi thi, chấm thi, phúc khảo hoặc nhập điểm) nên không thể xóa.');
        throw $e;
    }catch(Throwable $e){if($pdo->inTransaction())$pdo->rollBack();throw $e;}
}

function invigilator_context(PDO $pdo,int $roomId,int $subjectId):array
{
    $q=$pdo->prepare('SELECT r.id AS room_id,r.exam_site_id,s.admission_period_id,es.id AS subject_id,es.exam_date,es.start_time,es.end_time FROM exam_rooms r JOIN exam_sites s ON s.id=r.exam_site_id JOIN exam_subjects es ON es.admission_period_id=s.admission_period_id WHERE r.id=:r AND es.id=:subject FOR UPDATE');
    $q->execute(['r'=>$roomId,'subject'=>$subjectId]);$row=$q->fetch();
    if(!$row)throw new InvalidArgumentException('Phòng thi và môn thi không thuộc cùng kỳ tuyển sinh.');
    return $row;
}
