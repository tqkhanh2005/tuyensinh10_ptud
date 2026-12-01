<?php
/**
 * FR/UC: FR cổng công khai — Thông tin tuyển sinh TP.HCM.
 * Vai trò: Khách và người dùng theo quyền.
 * Mô tả: Phục vụ thao tác thông tin tuyển sinh tp.hcm.
 * Luồng: Mở cổng -> chọn thông tin -> xem dữ liệu hoặc trạng thái trống.
 * Dữ liệu: Dữ liệu TP.HCM và bản ghi đã công bố; không tự tạo dữ liệu khi trống.
 */
/**
 * PHP Built-in Server Router
 * Usage: php -S localhost:4000 router.php
 */
$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
require_once __DIR__ . '/includes/core/request_path_policy.php';
if (!is_string($uri) || request_path_is_private($uri)) {
    http_response_code(404);
    exit('404 Not Found');
}
// Match Apache's internal rewrite: retain POST bodies and query parameters.
if (preg_match('#^/tuyen-sinh/selection_(?:preview|review|report|bonus)\.php$#', $uri)) {
    require __DIR__ . '/tuyen-sinh/calculate.php';
    return true;
}
$file = __DIR__ . $uri;

if ($uri === '/truong' || $uri === '/truong/') {
    require __DIR__ . '/truong/danh-sach.php';
    return true;
}

// Nếu là file tĩnh thực tế trong public/ hoặc root (như ảnh, css, js, font)
if ($uri !== '/' && file_exists($file) && !is_dir($file)) {
    return false;
}

// Kiểm tra thư mục public/
$publicFile = __DIR__ . '/public' . $uri;
if ($uri !== '/' && file_exists($publicFile) && !is_dir($publicFile)) {
    $ext = pathinfo($publicFile, PATHINFO_EXTENSION);
    $mimes = [
        'css' => 'text/css; charset=utf-8',
        'js' => 'application/javascript; charset=utf-8',
        'json' => 'application/json; charset=utf-8',
        'png' => 'image/png',
        'jpg' => 'image/jpeg',
        'jpeg' => 'image/jpeg',
        'gif' => 'image/gif',
        'svg' => 'image/svg+xml',
        'ico' => 'image/x-icon',
        'pdf' => 'application/pdf',
        'woff' => 'font/woff',
        'woff2' => 'font/woff2',
        'ttf' => 'font/ttf',
    ];
    $contentType = $mimes[$ext] ?? mime_content_type($publicFile);
    header("Content-Type: $contentType");
    readfile($publicFile);
    exit;
}

// Định tuyến các URL
if ($uri === '/' || $uri === '/index.php' || $uri === '/index.html') {
    require __DIR__ . '/index.php';
    exit;
}

if ($uri === '/ket-qua' || $uri === '/ket-qua/' || $uri === '/ket-qua.php') {
    require __DIR__ . '/ket-qua.php';
    exit;
}

if ($uri === '/tai-khoan/login' || $uri === '/tai-khoan/login.php' || $uri === '/login' || $uri === '/login.php') {
    require __DIR__ . '/tai-khoan/login.php';
    exit;
}

if ($uri === '/tai-khoan/change-password' || $uri === '/tai-khoan/change-password.php') {
    require __DIR__ . '/tai-khoan/change-password.php';
    exit;
}

if ($uri === '/captcha/image' || $uri === '/api/captcha.php') {
    require __DIR__ . '/api/captcha.php';
    exit;
}

if ($uri === '/hoi-dong' || $uri === '/hoi-dong/index') {
    require __DIR__ . '/hoi-dong/index.php';
    exit;
}

if ($uri === '/hoi-dong/create') {
    require __DIR__ . '/hoi-dong/create.php';
    exit;
}

// 404 Not Found
http_response_code(404);
echo "404 Not Found: " . htmlspecialchars($uri);
