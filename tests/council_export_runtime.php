<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/council_export.php';
$stream=fopen('php://temp','w+');
$c=['name'=>'Hội đồng mô phỏng TP.HCM','status'=>'cancelled','members'=>[['full_name'=>'=HYPERLINK("bad")','workplace'=>'TP.HCM','teaching_subject_code'=>'VAN','role_name'=>'ra đề','task_name'=>'+SUM(1,2)']]];
// The exporter owns all roster rows; the HTTP controller writes the BOM and headers.
council_write_csv($stream,$c,['name'=>'Kỳ mô phỏng','academic_year'=>'2026-2027'],['Ngữ văn'],true);rewind($stream);$csv=stream_get_contents($stream);rewind($stream);$rows=[];while(($row=fgetcsv($stream))!==false)$rows[]=$row;
$checks=[str_contains($csv,'MÔ PHỎNG'),str_contains($csv,'Ngữ văn'),$rows[6]===['STT','Họ tên','Đơn vị công tác','Môn đang giảng dạy','Vai trò','Nhiệm vụ'],str_starts_with($rows[7][1],"'="),str_starts_with($rows[7][5],"'+"),$rows[5][1]==='Đã hủy'];
foreach($checks as $i=>$ok){if(!$ok)throw new RuntimeException('Export check '.($i+1).' failed');}
fclose($stream);echo 'Passed '.count($checks).' CSV export checks. No database writes.'.PHP_EOL;
