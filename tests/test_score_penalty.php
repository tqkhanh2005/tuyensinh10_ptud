<?php
declare(strict_types=1);
require_once __DIR__ . '/../ky-thi/services/score_penalty.php';

$cases = [
    [10, 'present', null, 10.0],
    [10, 'present_penalty', 25, 7.5],
    [10, 'present_penalty', 50, 5.0],
    [10, 'present_penalty', 100, 0.0],
    [7.25, 'present_penalty', 25, 5.44],
    [8, 'present_penalty', 25, 6.0], // Updated/appeal raw mark; apply once.
    [0, 'present_penalty', 50, 0.0],
    [null, 'present_penalty', 25, null],
    [null, 'absent', null, null],
];
foreach ($cases as [$raw, $status, $penalty, $expected]) {
    if (exam_effective_score($raw, $status, $penalty) !== $expected) throw new RuntimeException('Incorrect effective score');
}
foreach ([['present_penalty', 0], ['present_penalty', 30], ['present', 25]] as [$status, $penalty]) {
    try {
        exam_effective_score(10, $status, $penalty);
    } catch (InvalidArgumentException $e) { continue; }
    throw new RuntimeException('Invalid penalty was accepted');
}
echo "PASS: 12 penalty, rounding, appeal, missing-score and invalid-status cases.\n";
