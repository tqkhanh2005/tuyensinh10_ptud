<?php
declare(strict_types=1);

/** Convert the aggregate query into a shared, ordered chart and table dataset. */
function statistics_chart_data(array $rows,string $type): array {
    $definitions=$type==='profile_status'
        ? ['1'=>['Đủ điều kiện dự thi','#15803d'],'0'=>['Chưa đủ điều kiện','#b45309']]
        : ['admitted'=>['Trúng tuyển','#15803d'],'not_admitted'=>['Không trúng tuyển','#2563eb'],'unprocessed'=>['Không đủ điều kiện xét','#b45309']];
    $key=$type==='profile_status'?'eligible':'result_status';
    $counts=array_fill_keys(array_keys($definitions),0);
    foreach($rows as $row){
        $status=(string)$row[$key];
        if(!array_key_exists($status,$counts))throw new UnexpectedValueException('Trạng thái thống kê không hợp lệ.');
        $counts[$status]+=max(0,(int)$row['total']);
    }
    $total=array_sum($counts);$items=[];
    foreach($definitions as $status=>[$label,$color]){
        $count=$counts[$status];
        $items[]=['label'=>$label,'color'=>$color,'count'=>$count,'percent'=>$total>0?$count*100.0/$total:0.0];
    }
    return ['total'=>$total,'items'=>$items,'maximum'=>max(1,...array_values($counts))];
}
