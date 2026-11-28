<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_permission('admission.manage');
if($_SERVER['REQUEST_METHOD']!=='GET'){http_response_code(405);header('Allow: GET');exit('Chức năng đối chiếu điểm cộng đã được bỏ.');}
$periodId=(int)($_GET['period_id'] ?? 0);
header('Location: '.url('/admission/calculate.php'.($periodId?'?period_id='.$periodId:'')));
exit;
