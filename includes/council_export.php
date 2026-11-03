<?php
declare(strict_types=1);
require_once __DIR__.'/teaching_subjects.php';

/** Write a UTF-8 roster to an already-open stream, escaping spreadsheet formulas. */
function council_write_csv($out,array $c,array $period,array $subjects,bool $simulation): void {
    $states=['draft'=>'Bản nháp','established'=>'Đã thành lập','cancelled'=>'Đã hủy'];
    $write=static function(array $row)use($out):void{
        $safe=array_map(static function($v){$v=(string)$v;return preg_match('/^[\s]*[=+@-]/u',$v)?"'".$v:$v;},$row);
        fputcsv($out,$safe);
    };
    $write(['Hội đồng',$c['name']]);$write(['Kỳ tuyển sinh',$period['name']??'']);$write(['Năm học',$period['academic_year']??'']);
    $write(['Phạm vi',$simulation?'MÔ PHỎNG — không phải quyết định chính thức':'Dữ liệu quản lý trong ứng dụng']);
    $write(['Môn phụ trách',implode(', ',$subjects)]);$write(['Trạng thái',$states[$c['status']]??$c['status']]);
    $write(['STT','Họ tên','Đơn vị công tác','Môn đang giảng dạy','Vai trò','Nhiệm vụ']);
    foreach($c['members'] as $i=>$m)$write([$i+1,$m['full_name'],$m['workplace'],teaching_subject_label($m['teaching_subject_code']??null),$m['role_name']??'',$m['task_name']??'']);
}
