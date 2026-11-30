<?php
/**
 * FR/UC: FR nền tảng dùng chung — Hỗ trợ cấu hình, quyền và dữ liệu.
 * Vai trò: Các trang gọi theo quyền riêng.
 * Mô tả: Cung cấp phần dùng chung cho hỗ trợ cấu hình, quyền và dữ liệu.
 * Luồng: Nhận yêu cầu từ trang -> xử lý hỗ trợ -> trả kết quả.
 * Dữ liệu: Tùy hàm gọi; không tự mở quyền truy cập.
 */
declare(strict_types=1);

function request_path_is_private(string $path): bool
{
    // Normalize encoded separators before matching so alternate URL spellings are blocked too.
    $path = str_replace('\\', '/', rawurldecode($path));
    if (str_contains($path, "\0") || preg_match('#(?:^|/)\.[^/]*(?:/|$)#', $path)) return true;
    if (preg_match('#(?:^|/)services(?:/|$)#i', $path)) return true;
    if (preg_match('#^/(?:database|tests|scratch|includes|data|docs|outputs|node_modules|vendor|_ai_source|archive)(?:/|$)#i', $path)) return true;
    return (bool)preg_match('#(?:\.(?:sql|bak|log|ini|toml|md|lock)|/(?:package(?:-lock)?|composer)\.json)$#i', $path);
}
