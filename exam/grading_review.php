<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_permission('publication.manage');
if($_SERVER['REQUEST_METHOD']==='POST'){
    http_response_code(410);
    exit('Đã bỏ bước rà soát riêng. Điểm được chốt khi công bố điểm thi.');
}
header('Location: '.url('/publication/exam.php?period_id='.(int)($_GET['period_id'] ?? 0)));
exit;
