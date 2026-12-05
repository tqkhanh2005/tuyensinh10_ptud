<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli') exit(2);
ini_set('session.save_path',sys_get_temp_dir());
require_once __DIR__.'/../ky-thi/services/exam_directory_import.php';
require_once __DIR__.'/../hoi-dong/services/council_service.php';
require_once __DIR__.'/schema_fixture_helper.php';
$checks=0;
function verify(bool $condition, string $label): void {
    global $checks;
    if (!$condition) throw new RuntimeException($label);
    echo 'PASS ',++$checks,': ',$label,PHP_EOL;
}
function rejects(callable $fn, string $label): void {
    try { $fn(); } catch (InvalidArgumentException|RuntimeException $e) { verify(true,$label); return; }
    throw new RuntimeException($label);
}
set_error_handler(static function($severity,$message,$file,$line) {
    if (error_reporting() & $severity) throw new ErrorException($message,0,$severity,$file,$line);
});
$path=tempnam(sys_get_temp_dir(),'exam_import_');
try {
    $headers=exam_directory_headers('sites');
    $rows=[['001','Điểm thi kiểm thử TP.HCM','Địa chỉ kiểm thử TP.HCM','48']];
    file_put_contents($path,excel_xlsx_bytes($headers,$rows));
    verify(file_get_contents($path,false,null,0,2)==='PK','XLSX is a ZIP workbook, not renamed XLS');
    verify(excel_parse_upload($path,'sites.xlsx')===array_merge([$headers],$rows),'XLSX preserves Vietnamese and leading zeroes without ext-zip');
    foreach ([',',';',"\t"] as $delimiter) {
        $out=fopen($path,'wb');fwrite($out,"\xEF\xBB\xBF");
        foreach(array_merge([$headers],$rows) as $row) fputcsv($out,$row,$delimiter,'"','');
        fclose($out);
        verify(excel_parse_upload($path,'sites.csv')===array_merge([$headers],$rows),'CSV BOM and delimiter '.json_encode($delimiter));
    }
    file_put_contents($path,'not a workbook');
    rejects(fn()=>excel_parse_xlsx($path),'Reject malformed XLSX');

    $pdo=db();
    // These connection-local temporary tables shadow application views. No application rows are changed.
    foreach (['admission_periods','admission_period_configs','exam_sites','exam_rooms','exam_organization_states','exam_papers','candidates','aspirations','exam_allocations','room_assignments','exam_candidate_numbers','staff'] as $table) {
        $physical=database_physical_table($pdo,$table);
        $ddl=$pdo->query("SHOW CREATE TABLE `$physical`")->fetch(PDO::FETCH_NUM)[1];
        // InnoDB temporary tables cannot carry foreign keys. Keep native column and unique-index definitions.
        $ddl=preg_replace('/^\s*CONSTRAINT[^\r\n]+FOREIGN KEY[^\r\n]+\r?\n/m','',$ddl);
        $ddl=preg_replace('/,\r?\n\)/',"\n)",$ddl);
        if($physical!==$table){
            $names=array_flip(database_schema_map()[$table]['columns']);$names[$physical]=$table;
            $ddl=preg_replace_callback('/`([^`]+)`/',static fn($m)=>'`'.($names[$m[1]] ?? $m[1]).'`',$ddl);
        }
        $pdo->exec(preg_replace('/^CREATE TABLE/','CREATE TEMPORARY TABLE',$ddl));
    }
    $pdo->exec("INSERT INTO admission_periods(id,name,academic_year,status) VALUES(1,'Kỳ kiểm thử TP.HCM','2026-2027','draft')");
    verify(exam_directory_import($pdo,'sites',1,array_merge([$headers],$rows))===1,'Import valid site');
    $site=(int)$pdo->query('SELECT id FROM exam_sites')->fetchColumn();
    rejects(fn()=>exam_directory_import($pdo,'sites',1,[$headers,['002','Điểm mới','','48'],['001','Trùng mã','','24']]),'Duplicate existing code rejects whole batch');
    verify((int)$pdo->query('SELECT COUNT(*) FROM exam_sites')->fetchColumn()===1,'Earlier batch rows rolled back');
    rejects(fn()=>exam_directory_import($pdo,'sites',1,[$headers,['002','Điểm mới','','1.5']]),'Reject fractional capacity');
    rejects(fn()=>exam_directory_import($pdo,'sites',1,[$headers,['002','A','','1'],['002','B','','1']]),'Reject duplicate code in file');
    rejects(fn()=>exam_directory_import($pdo,'sites',1,[['Tên điểm thi'],['A']]),'Reject missing headers');
    $roomHeaders=exam_directory_headers('rooms');
    rejects(fn()=>exam_directory_import($pdo,'rooms',$site,[$roomHeaders,['P01','Phòng 1','24'],['P02','Phòng 2','25']]),'Reject total room capacity above site');
    verify((int)$pdo->query('SELECT COUNT(*) FROM exam_rooms')->fetchColumn()===0,'Capacity error rolls back all rooms');
    verify(exam_directory_import($pdo,'rooms',$site,[$roomHeaders,['P01','Phòng 1','24'],['P02','Phòng 2','24']])===2,'Import rooms at exact site capacity');
    $room=(int)$pdo->query('SELECT MIN(id) FROM exam_rooms')->fetchColumn();
    $pdo->exec("INSERT INTO candidates(id,candidate_code,national_id,full_name,date_of_birth,status,eligible) VALUES(1,'TEST1','TEST00000001','Học sinh kiểm thử A','2011-01-01','active',1),(2,'TEST2','TEST00000002','Học sinh kiểm thử B','2011-01-02','active',1)");
    $pdo->exec('INSERT INTO aspirations(candidate_id,admission_period_id,school_id,priority_order) VALUES(1,1,1,1),(2,1,1,1)');
    $pdo->exec("INSERT INTO exam_allocations(admission_period_id,candidate_id,exam_site_id) VALUES(1,1,$site),(1,2,$site)");
    save_room_assignments($pdo,1,$site,[1=>$room]);
    $number=$pdo->query('SELECT exam_number FROM exam_candidate_numbers WHERE candidate_id=1')->fetchColumn();
    verify(is_string($number) && $number!=='','Room assignment automatically issues SBD');
    save_room_assignments($pdo,1,$site,[1=>$room,2=>$room]);
    verify($pdo->query('SELECT exam_number FROM exam_candidate_numbers WHERE candidate_id=1')->fetchColumn()===$number,'Repeat assignment keeps existing SBD');
    verify((int)$pdo->query('SELECT COUNT(DISTINCT exam_number) FROM exam_candidate_numbers')->fetchColumn()===2,'Additional student receives unique SBD');
    verify(exam_number_generate($pdo,1)===0,'Supplementary generation is idempotent');
    $pdo->exec('DELETE FROM exam_candidate_numbers');
    $pdo->exec("UPDATE exam_organization_states SET number_prefix='OLD26' WHERE admission_period_id=1");
    exam_number_generate($pdo,1);
    verify(str_starts_with((string)$pdo->query('SELECT exam_number FROM exam_candidate_numbers LIMIT 1')->fetchColumn(),'OLD26'),'Automatic numbering preserves configured prefix');
    $pdo->exec('DELETE FROM exam_candidate_numbers');
    $pdo->exec('DELETE FROM room_assignments');
    exam_organization_allocate_all($pdo,1);
    verify((int)$pdo->query('SELECT COUNT(*) FROM exam_candidate_numbers')->fetchColumn()===2,'Bulk room allocation also generates SBD');
    $pdo->exec("INSERT INTO admission_period_configs(admission_period_id,settings,revision) VALUES(1,'{}',1)");
    $pdo->exec('UPDATE exam_organization_states SET released_at=NOW() WHERE admission_period_id=1');
    rejects(fn()=>exam_directory_import($pdo,'sites',1,[$headers,['003','Điểm mới','','1']]),'Released exam cards prevent directory changes');
    rejects(fn()=>save_room_assignments($pdo,1,$site,[1=>$room]),'Released exam cards prevent room assignment and numbering');
    $pdo->exec("UPDATE admission_periods SET status='closed' WHERE id=1");
    rejects(fn()=>exam_directory_import($pdo,'sites',1,[$headers,['003','Điểm mới','','1']]),'Closed period rejects import');
    rejects(fn()=>exam_number_generate($pdo,1),'Closed period rejects numbering');

    $pdo->exec("INSERT INTO staff(full_name,workplace,email,active) VALUES('Cán bộ kiểm thử','Đơn vị kiểm thử TP.HCM','test@example.com',1)");
    $members=[['Cán bộ kiểm thử','Đơn vị kiểm thử TP.HCM','test@example.com','invigilator','']];
    file_put_contents($path,excel_xlsx_bytes(council_import_headers(),$members));
    verify(count(council_import_table($pdo,excel_parse_upload($path,'members.xlsx'),'invigilation'))===1,'Council member XLSX round trip');
    $out=fopen($path,'wb');foreach(array_merge([council_import_headers()],$members) as $row)fputcsv($out,$row,';','"','');fclose($out);
    verify(count(council_import_table($pdo,excel_parse_upload($path,'members.csv'),'invigilation'))===1,'Council member CSV round trip');
} finally {
    if(is_file($path))unlink($path);
}
