<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(2);
require_once __DIR__.'/../includes/publication/statistics_chart.php';
$checks=0;
$assert=static function(bool $ok,string $label)use(&$checks):void{if(!$ok)throw new RuntimeException($label);++$checks;};
$profile=statistics_chart_data([['eligible'=>1,'total'=>75],['eligible'=>0,'total'=>25]],'profile_status');
$assert($profile['total']===100,'Profiles counted once');
$assert($profile['items'][0]['percent']===75.0 && $profile['items'][1]['percent']===25.0,'Profile percentages agree with totals');
$result=statistics_chart_data([['result_status'=>'admitted','total'=>8],['result_status'=>'not_admitted','total'=>2]],'admission_result');
$assert($result['total']===10 && $result['maximum']===8,'Results use correct total and common bar scale');
$assert($result['items'][2]['count']===0 && $result['items'][2]['percent']==0,'Missing group displays zero');
$empty=statistics_chart_data([],'profile_status');
$assert($empty['total']===0 && $empty['maximum']===1 && $empty['items'][0]['percent']==0,'Empty data does not divide by zero');
$one=statistics_chart_data([['result_status'=>'admitted','total'=>4]],'admission_result');
$assert($one['items'][0]['percent']===100.0,'Single populated group fills the circle');
function e(mixed $value):string{return htmlspecialchars((string)$value,ENT_QUOTES,'UTF-8');}
function url(string $path):string{return $path;}
$pid=12;$periods=[['id'=>12,'name'=>'Kỳ <script>alert(1)</script>']];
foreach(['profile_status','admission_result'] as $type){
    $rows=$type==='profile_status'?[['eligible'=>1,'total'=>75],['eligible'=>0,'total'=>25]]:[['result_status'=>'admitted','total'=>8],['result_status'=>'not_admitted','total'=>2]];
    ob_start();require __DIR__.'/../views/statistics_charts.php';$html=ob_get_clean();
    $assert(str_contains($html,'<svg') && str_contains($html,'statistics-bar-track'),'Both charts render for '.$type);
    $assert(str_contains($html,'<details') && str_contains($html,'<table'),'Detailed values remain available');
    $assert(!str_contains($html,'<script>alert') && str_contains($html,'&lt;script&gt;'),'Period name is escaped');
}
$rows=[];ob_start();require __DIR__.'/../views/statistics_charts.php';$html=ob_get_clean();
$assert(!str_contains($html,'<svg') && str_contains($html,'Chưa có dữ liệu'),'Empty report shows no fabricated chart');
echo "Passed $checks statistics data and rendering checks.\n";
