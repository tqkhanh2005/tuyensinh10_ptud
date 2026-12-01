<?php
declare(strict_types=1);
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
require_once __DIR__.'/../includes/core/db.php';
require_once __DIR__.'/../includes/core/database_schema.php';
$options = getopt('', ['apply']);
$report = database_compatibility_install(db(), array_key_exists('apply', $options));
echo json_encode($report, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES), PHP_EOL;
