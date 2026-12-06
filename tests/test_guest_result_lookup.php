<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/core/db.php';

$base = getenv('TEST_BASE_URL') ?: 'http://localhost/tuyensinh10_ptud';
$http = curl_init();
curl_setopt_array($http, [CURLOPT_RETURNTRANSFER=>true, CURLOPT_COOKIEFILE=>'', CURLOPT_FOLLOWLOCATION=>false, CURLOPT_TIMEOUT=>15]);
function guest_request(string $path, ?array $post=null): array {
    global $http, $base;
    curl_setopt($http, CURLOPT_URL, $base.$path);
    curl_setopt($http, CURLOPT_POST, $post !== null);
    if ($post !== null) curl_setopt($http, CURLOPT_POSTFIELDS, http_build_query($post));
    $html = curl_exec($http);
    if ($html === false) throw new RuntimeException(curl_error($http));
    return [(int)curl_getinfo($http, CURLINFO_HTTP_CODE), $html];
}
function guest_check(bool $condition, string $message): void {
    if (!$condition) throw new RuntimeException($message);
    echo "PASS: $message\n";
}
[$status,$html] = guest_request('/ket-qua.php');
guest_check($status===200, 'Guest can open lookup without login');
preg_match('/name="csrf_token" value="([^"]+)"/', $html, $csrf);
guest_check(!empty($csrf[1]) && str_contains($html, 'name="period_id"'), 'Valid CSRF field and period selector rendered');
$pdo = db();
$fixture = $pdo->query('SELECT n.exam_number,n.admission_period_id,c.full_name,c.national_id FROM exam_candidate_numbers n JOIN candidates c ON c.id=n.candidate_id JOIN exam_papers ep ON ep.candidate_id=c.id AND ep.admission_period_id=n.admission_period_id JOIN scores sc ON sc.exam_paper_id=ep.id WHERE EXISTS (SELECT 1 FROM publication_events pe WHERE pe.admission_period_id=n.admission_period_id AND pe.publication_type="exam_results" AND pe.status="published") ORDER BY n.admission_period_id DESC LIMIT 1')->fetch();
if (!$fixture) throw new RuntimeException('Need a published score fixture');
foreach (array_filter([$fixture['exam_number'], $fixture['national_id']]) as $identifier) {
    [, $json] = guest_request('/api/captcha.php');
    $captcha = json_decode($json,true,512,JSON_THROW_ON_ERROR);
    preg_match_all('/<text\b[^>]*>([^<]+)<\/text>/', $captcha['image'], $letters);
    $post = ['csrf_token'=>$csrf[1], 'period_id'=>$fixture['admission_period_id'], 'cccd'=>$identifier, 'captchaToken'=>$captcha['token'], 'captchaText'=>implode('', $letters[1])];
    [$status,$html] = guest_request('/ket-qua.php',$post);
    guest_check($status===200 && str_contains($html, htmlspecialchars($fixture['full_name'], ENT_QUOTES, 'UTF-8')), 'Guest lookup finds published candidate');
    guest_check(!str_contains($html, '/phuc-khao/register.php') && !str_contains($html, '/nhap-hoc/confirm.php'), 'Guest result contains no appeal or enrollment action');
    if ($fixture['national_id']) guest_check(!str_contains($html, '>'.htmlspecialchars($fixture['national_id'],ENT_QUOTES,'UTF-8').'<'), 'Result does not display national ID');
    [, $html] = guest_request('/ket-qua.php',$post);
    guest_check(!str_contains($html, htmlspecialchars($fixture['full_name'],ENT_QUOTES,'UTF-8')), 'Reusing CAPTCHA cannot retrieve results');
}
[, $json] = guest_request('/api/captcha.php');
$captcha = json_decode($json,true,512,JSON_THROW_ON_ERROR);
preg_match_all('/<text\b[^>]*>([^<]+)<\/text>/', $captcha['image'], $letters);
[, $html] = guest_request('/ket-qua.php', ['csrf_token'=>$csrf[1], 'period_id'=>0, 'cccd'=>$fixture['exam_number'], 'captchaToken'=>$captcha['token'], 'captchaText'=>implode('', $letters[1])]);
guest_check(!str_contains($html, htmlspecialchars($fixture['full_name'],ENT_QUOTES,'UTF-8')), 'Period outside published list cannot retrieve results');
foreach (['/phuc-khao/register.php','/nhap-hoc/confirm.php'] as $path) {
    [$status] = guest_request($path);
    guest_check(in_array($status,[302,303,403],true), 'Protected candidate action rejects guest');
}
curl_close($http);
