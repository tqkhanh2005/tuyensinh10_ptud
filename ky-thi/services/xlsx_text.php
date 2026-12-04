<?php
/**
 * FR/UC: UC01 Quản lý phách, UC02 Nhập điểm — tiện ích xuất Excel dạng văn bản.
 * Mô tả: Mọi ô ghi dạng chuỗi (inlineStr) để không mất số 0 đầu của số phách (vd 077804),
 *        không phụ thuộc extension zip của PHP (XAMPP mặc định chưa bật ZipArchive).
 */
declare(strict_types=1);

if (!function_exists('xlsx_text_download')) {
/**
 * Xuất .xlsx với MỌI ô là chuỗi văn bản (inlineStr) để Excel không bỏ số 0 đầu của số phách (vd 077804).
 * Không phụ thuộc extension zip của PHP.
 */
function xlsx_text_download(string $filename, array $headers, array $rows): void
{
    $col = static function (int $i): string { $s = ''; for ($i++; $i > 0; $i = intdiv($i - 1, 26)) $s = chr(65 + ($i - 1) % 26) . $s; return $s; };
    $cell = static function (int $c, int $r, string $v) use ($col): string {
        return '<c r="' . $col($c) . $r . '" t="inlineStr"><is><t xml:space="preserve">' . htmlspecialchars($v, ENT_XML1 | ENT_QUOTES, 'UTF-8') . '</t></is></c>';
    };
    $xml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><cols><col min="1" max="' . max(1, count($headers)) . '" width="20" customWidth="1"/></cols><sheetData>';
    $all = array_merge([$headers], $rows);
    foreach ($all as $ri => $row) {
        $xml .= '<row r="' . ($ri + 1) . '">';
        foreach (array_values($row) as $ci => $v) $xml .= $cell($ci, $ri + 1, (string)($v ?? ''));
        $xml .= '</row>';
    }
    $xml .= '</sheetData></worksheet>';
    $files = [
        '[Content_Types].xml' => '<?xml version="1.0" encoding="UTF-8"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/><Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/></Types>',
        '_rels/.rels' => '<?xml version="1.0" encoding="UTF-8"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/></Relationships>',
        'xl/workbook.xml' => '<?xml version="1.0" encoding="UTF-8"?><workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets><sheet name="Danh sách phách" sheetId="1" r:id="rId1"/></sheets></workbook>',
        'xl/_rels/workbook.xml.rels' => '<?xml version="1.0" encoding="UTF-8"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/></Relationships>',
        'xl/worksheets/sheet1.xml' => $xml,
    ];
    // Tự đóng gói file .zip (không nén) bằng PHP thuần, không cần extension ZipArchive
    $local = ''; $central = ''; $count = 0;
    foreach ($files as $name => $data) {
        $crc = crc32($data); $size = strlen($data); $off = strlen($local);
        $local .= pack('VvvvvvVVVvv', 0x04034b50, 20, 0x0800, 0, 0, 0x21, $crc, $size, $size, strlen($name), 0) . $name . $data;
        $central .= pack('VvvvvvvVVVvvvvvVV', 0x02014b50, 20, 20, 0x0800, 0, 0, 0x21, $crc, $size, $size, strlen($name), 0, 0, 0, 0, 0, $off) . $name;
        $count++;
    }
    $zip = $local . $central . pack('VvvvvVVv', 0x06054b50, 0, 0, $count, $count, strlen($central), strlen($local), 0);
    while (ob_get_level() > 0) ob_end_clean();
    header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    header('Content-Disposition: attachment; filename="' . $filename . '"');
    header('Content-Length: ' . strlen($zip));
    echo $zip;
    exit;
}
}
