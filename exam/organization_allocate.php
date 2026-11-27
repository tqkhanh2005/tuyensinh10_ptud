<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/auth.php';
require_permission('exam.allocate');
$organizationStep='allocate';
require __DIR__.'/organization.php';
