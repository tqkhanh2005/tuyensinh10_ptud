<?php
// Included after authorization by statistics/index.php.
$chart=statistics_chart_data($rows,$type);
$reportTitle=$type==='profile_status'?'Tình trạng hồ sơ thí sinh':'Kết quả xét tuyển';
$periodName='';foreach($periods as $period)if((int)$period['id']===$pid)$periodName=$period['name'];
$formatPercent=static fn(float $value):string=>number_format($value,1,',','.');
?>
<link rel="stylesheet" href="<?=e(url('/statistics/charts.css'))?>">
<section class="statistics-charts" aria-labelledby="statistics-title">
  <div class="mb-4"><h2 class="h4 fw-bold" id="statistics-title"><?=e($reportTitle)?></h2><p class="text-muted mb-0"><?=e($periodName)?> · Mỗi thí sinh được tính một lần.</p></div>
  <?php if($chart['total']===0):?>
    <div class="alert alert-info">Chưa có dữ liệu thống kê cho kỳ tuyển sinh này.</div>
  <?php else:?>
  <div class="statistics-metrics mb-4">
    <div class="statistics-metric statistics-metric-total"><span>Tổng thí sinh</span><strong><?=number_format($chart['total'],0,',','.')?></strong><small>Trong báo cáo đã chọn</small></div>
    <?php foreach($chart['items'] as $item):?>
    <div class="statistics-metric" style="--series:<?=$item['color']?>"><span><i aria-hidden="true"></i><?=e($item['label'])?></span><strong><?=number_format($item['count'],0,',','.')?></strong><small><?=$formatPercent($item['percent'])?>% tổng thí sinh</small></div>
    <?php endforeach;?>
  </div>
  <div class="row g-4 mb-4">
    <div class="col-lg-5"><figure class="statistics-panel h-100 mb-0">
      <figcaption class="h5 fw-bold">Tỷ lệ thí sinh</figcaption><p class="text-muted small">Phân bố theo từng nhóm trong kỳ tuyển sinh.</p>
      <div class="statistics-donut">
        <svg viewBox="0 0 240 240" role="img" aria-labelledby="donut-title donut-description">
          <title id="donut-title"><?=e($reportTitle)?></title>
          <desc id="donut-description"><?php foreach($chart['items'] as $item):?><?=e($item['label'])?>: <?=$item['count']?> thí sinh, <?=$formatPercent($item['percent'])?>%. <?php endforeach;?></desc>
          <circle cx="120" cy="120" r="90" fill="none" stroke="#e2e8f0" stroke-width="28"/>
          <?php $offset=0;foreach($chart['items'] as $item):if($item['count']>0):?>
          <circle cx="120" cy="120" r="90" fill="none" stroke="<?=$item['color']?>" stroke-width="28" pathLength="100" stroke-dasharray="<?=$item['percent']?> <?=100-$item['percent']?>" stroke-dashoffset="<?= -$offset ?>" transform="rotate(-90 120 120)"><title><?=e($item['label'])?>: <?=$item['count']?> (<?=$formatPercent($item['percent'])?>%)</title></circle>
          <?php endif;$offset+=$item['percent'];endforeach;?>
          <text x="120" y="118" text-anchor="middle" class="statistics-donut-total"><?=number_format($chart['total'],0,',','.')?></text>
          <text x="120" y="142" text-anchor="middle" class="statistics-donut-label">thí sinh</text>
        </svg>
      </div>
      <ul class="statistics-legend"><?php foreach($chart['items'] as $item):?><li><span><i style="background:<?=$item['color']?>" aria-hidden="true"></i><?=e($item['label'])?></span><strong><?=$formatPercent($item['percent'])?>%</strong></li><?php endforeach;?></ul>
    </figure></div>
    <div class="col-lg-7"><figure class="statistics-panel h-100 mb-0">
      <figcaption class="h5 fw-bold">So sánh số lượng</figcaption><p class="text-muted small">Đơn vị: thí sinh. Các thanh dùng chung thang đo từ 0 đến <?=number_format($chart['maximum'],0,',','.')?>.</p>
      <div class="statistics-bars">
        <?php foreach($chart['items'] as $item):?>
        <div class="statistics-bar-group"><div class="statistics-bar-label"><span><?=e($item['label'])?></span><strong><?=number_format($item['count'],0,',','.')?> <small>(<?=$formatPercent($item['percent'])?>%)</small></strong></div><div class="statistics-bar-track" aria-hidden="true"><div style="width:<?=$item['count']*100/$chart['maximum']?>%;background:<?=$item['color']?>"></div></div></div>
        <?php endforeach;?>
      </div>
      <p class="small text-muted mt-4 mb-0">Tỷ lệ được làm tròn đến một chữ số thập phân.</p>
    </figure></div>
  </div>
  <details class="statistics-panel"><summary class="fw-semibold">Xem số liệu chi tiết</summary><div class="table-responsive mt-3"><table class="table align-middle mb-0"><caption class="visually-hidden"><?=e($reportTitle)?></caption><thead><tr><th scope="col">Nhóm thí sinh</th><th scope="col" class="text-end">Số lượng</th><th scope="col" class="text-end">Tỷ lệ</th></tr></thead><tbody><?php foreach($chart['items'] as $item):?><tr><th scope="row"><?=e($item['label'])?></th><td class="text-end"><?=number_format($item['count'],0,',','.')?></td><td class="text-end"><?=$formatPercent($item['percent'])?>%</td></tr><?php endforeach;?></tbody><tfoot><tr><th scope="row">Tổng cộng</th><td class="text-end fw-bold"><?=number_format($chart['total'],0,',','.')?></td><td class="text-end">100%</td></tr></tfoot></table></div></details>
  <?php endif;?>
</section>
