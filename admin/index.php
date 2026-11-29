<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/core/auth.php';
require_route_role(__FILE__);
require_once __DIR__.'/../includes/layout/role_navigation.php';
role_dashboard();
