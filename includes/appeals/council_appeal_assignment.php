<?php
declare(strict_types=1);

function appeal_assert_separate_staff(PDO $pdo,int $appealId,int $userId): void
{
    $q=$pdo->prepare('SELECT 1 FROM appeal_requests ar JOIN exam_paper_grader_assignments ga ON ga.exam_paper_id=ar.exam_paper_id JOIN council_members original ON original.id=ga.council_member_id JOIN council_members reviewer ON reviewer.staff_id=original.staff_id JOIN council_member_accounts ca ON ca.council_member_id=reviewer.id WHERE ar.id=? AND ca.user_id=?');
    $q->execute([$appealId,$userId]);
    if($q->fetchColumn())throw new RuntimeException('Người chấm bài ban đầu không được phúc khảo chính bài đó, kể cả dùng tài khoản hội đồng khác.');
}

/** Claim an unassigned request as part of its existing start-grading transaction. */
function council_appeal_claim(PDO $pdo,int $appealId,int $userId): void
{
    if(auth_actor()!=='appeal_officer')return;
    $scope=auth_council_scope();
    $q=$pdo->prepare('SELECT admission_period_id,exam_subject_id,status FROM appeal_requests WHERE id=? FOR UPDATE');$q->execute([$appealId]);$r=$q->fetch();
    if(!$r || $userId!==(int)auth_user()['user_id'] || (int)$r['admission_period_id']!==(int)$scope['admission_period_id'] || !in_array((int)$r['exam_subject_id'],$scope['subject_ids'],true))rbac_forbidden();
    if($r['status']!=='pending')throw new RuntimeException('Đơn không còn chờ xử lý.');
    appeal_assert_separate_staff($pdo,$appealId,$userId);
    $q=$pdo->prepare('SELECT council_member_id FROM appeal_grader_assignments WHERE appeal_request_id=?');$q->execute([$appealId]);$member=$q->fetchColumn();
    if($member && (int)$member!==(int)$scope['member_id'])throw new RuntimeException('Đơn đã do cán bộ khác phụ trách.');
    if(!$member)$pdo->prepare('INSERT INTO appeal_grader_assignments(appeal_request_id,council_member_id,assigned_by_user_id) VALUES(?,?,?)')->execute([$appealId,$scope['member_id'],$userId]);
}
