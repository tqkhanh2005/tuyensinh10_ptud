<?php
require_once __DIR__.'/../includes/core/config.php';
require_once __DIR__.'/../includes/core/auth.php';
auth_logout();
header('Location: '.url('/auth/login'));
exit;
