<?php
declare(strict_types=1);

/** Apply the recorded penalty once to the raw mark (including a completed appeal). */
function exam_effective_score(?float $raw, ?string $attendance, ?int $penalty): ?float {
    if ($raw === null || $attendance === 'absent') return null;
    $percent = $penalty ?? 0;
    if ($attendance === 'present_penalty') {
        if (!in_array($percent, [25, 50, 100], true)) throw new InvalidArgumentException('Mức trừ điểm không hợp lệ.');
    } elseif ($attendance !== 'present' || $percent !== 0) {
        throw new InvalidArgumentException('Mức trừ điểm không khớp điểm danh.');
    }
    return round($raw * (100 - $percent) / 100, 2);
}
