<?php
declare(strict_types=1);

/** Stable subject codes shared across admission periods; never store a period's subject ID. */
function teaching_subjects(): array {
    return ['VAN'=>'Ngữ văn','TOAN'=>'Toán','NN'=>'Ngoại ngữ'];
}
function teaching_subject_label(?string $code): string {
    return teaching_subjects()[$code ?? ''] ?? 'Chưa cập nhật';
}
function teaching_subject_require($value): string {
    if(!is_string($value) || !isset(teaching_subjects()[trim($value)])) {
        throw new InvalidArgumentException('Vui lòng chọn đúng một môn giảng dạy: Ngữ văn, Toán hoặc Ngoại ngữ.');
    }
    return trim($value);
}
