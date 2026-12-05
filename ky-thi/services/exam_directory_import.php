<?php
declare(strict_types=1);
require_once __DIR__.'/exam_service.php';

function exam_directory_headers(string $kind): array
{
    if ($kind === 'sites') return ['Mã điểm thi', 'Tên điểm thi', 'Địa chỉ', 'Sức chứa'];
    if ($kind === 'rooms') return ['Mã phòng', 'Tên phòng', 'Sức chứa'];
    throw new InvalidArgumentException('Loại danh sách không hợp lệ.');
}

function exam_directory_template(string $kind, string $format): void
{
    $headers = exam_directory_headers($kind);
    $name = $kind === 'sites' ? 'mau_diem_thi' : 'mau_phong_thi';
    // Empty templates: no invented addresses or published admissions records.
    if ($format === 'csv') excel_csv_download($name.'.csv', $headers, []);
    if ($format === 'xlsx') excel_xlsx_download($name.'.xlsx', $headers, []);
    throw new InvalidArgumentException('Chỉ hỗ trợ mẫu .xlsx hoặc .csv.');
}

function exam_directory_upload(PDO $pdo, string $kind, int $contextId, array $file): int
{
    if (($file['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_OK || !is_uploaded_file((string)($file['tmp_name'] ?? ''))) {
        throw new InvalidArgumentException('Vui lòng chọn tệp .xlsx hoặc .csv hợp lệ.');
    }
    if (($file['size'] ?? 0) > 2 * 1024 * 1024) throw new InvalidArgumentException('Tệp không được vượt quá 2 MB.');
    if (!in_array(strtolower(pathinfo((string)$file['name'], PATHINFO_EXTENSION)), ['xlsx','csv'], true)) {
        throw new InvalidArgumentException('Chỉ nhận tệp Excel .xlsx hoặc .csv.');
    }
    return exam_directory_import($pdo, $kind, $contextId, excel_parse_upload($file['tmp_name'], $file['name']));
}

/** All rows are inserted in one transaction; any invalid row leaves the directory unchanged. */
function exam_directory_import(PDO $pdo, string $kind, int $contextId, array $table): int
{
    $normalize = static fn($v): string => mb_strtolower(trim(str_replace("\xEF\xBB\xBF", '', (string)$v)), 'UTF-8');
    $headers = array_map($normalize, array_shift($table) ?? []);
    $indexes = [];
    foreach (exam_directory_headers($kind) as $label) {
        $matches = array_keys($headers, $normalize($label), true);
        if (count($matches) !== 1) throw new InvalidArgumentException('Cần đúng một cột "'.$label.'". Vui lòng dùng tệp mẫu.');
        $indexes[] = $matches[0];
    }
    $records = []; $seen = [];
    foreach ($table as $offset => $row) {
        if (!array_filter($row, static fn($v): bool => trim((string)$v) !== '')) continue;
        $line = $offset + 2;
        $values = array_map(static fn($i): string => trim((string)($row[$i] ?? '')), $indexes);
        $code = $values[0]; $name = $values[1]; $capacity = end($values);
        if ($code === '' || $name === '') throw new InvalidArgumentException("Dòng $line: thiếu mã hoặc tên.");
        $nameLimit = $kind === 'sites' ? 150 : 100;
        if (mb_strlen($code) > 30 || mb_strlen($name) > $nameLimit || ($kind === 'sites' && mb_strlen($values[2]) > 255)) throw new InvalidArgumentException("Dòng $line: mã tối đa 30 ký tự; tên tối đa $nameLimit ký tự; địa chỉ tối đa 255 ký tự.");
        if (!ctype_digit($capacity) || (float)$capacity < 1 || (float)$capacity > 2147483647) throw new InvalidArgumentException("Dòng $line: sức chứa phải là số nguyên dương.");
        $key = $normalize($code);
        if (isset($seen[$key])) throw new InvalidArgumentException("Dòng $line: mã trùng dòng ".$seen[$key].'.');
        $seen[$key] = $line;
        $data = ['name'=>$name, 'capacity'=>(int)$capacity];
        if ($kind === 'sites') $data += ['period_id'=>$contextId, 'site_code'=>$code, 'address'=>$values[2]];
        else $data += ['site_id'=>$contextId, 'room_code'=>$code];
        $records[] = ['line'=>$line, 'data'=>$data];
        if (count($records) > 1000) throw new InvalidArgumentException('Mỗi lần nhập tối đa 1000 dòng.');
    }
    if (!$records) throw new InvalidArgumentException('Tệp chưa có dữ liệu.');
    $pdo->beginTransaction();
    try {
        foreach ($records as $record) {
            try {
                if ($kind === 'sites') create_exam_site($pdo, $record['data']);
                else create_exam_room($pdo, $record['data']);
            } catch (Throwable $e) {
                $message = $e instanceof PDOException ? 'Mã đã tồn tại hoặc dữ liệu không hợp lệ.' : $e->getMessage();
                throw new InvalidArgumentException('Dòng '.$record['line'].': '.$message, 0, $e);
            }
        }
        $pdo->commit();
        return count($records);
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }
}
