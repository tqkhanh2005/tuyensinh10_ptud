<?php
declare(strict_types=1);
require_once __DIR__ . '/../../includes/core/auth.php';

/** Record the responsible officer inside the score transaction, never reassign an existing paper. */
function council_score_assignment(PDO $pdo,int $paperId,int $userId): void
{
    if(auth_actor()!=='score_officer')return;
    $scope=auth_council_scope();
    if($userId!==(int)auth_user()['user_id'])rbac_forbidden();
    $q=$pdo->prepare('SELECT admission_period_id,exam_subject_id FROM exam_papers WHERE id=? FOR UPDATE');$q->execute([$paperId]);$paper=$q->fetch();
    if(!$paper || (int)$paper['admission_period_id']!==(int)$scope['admission_period_id'] || !in_array((int)$paper['exam_subject_id'],$scope['subject_ids'],true))rbac_forbidden();
    $q=$pdo->prepare('SELECT council_member_id FROM exam_paper_grader_assignments WHERE exam_paper_id=?');$q->execute([$paperId]);$member=$q->fetchColumn();
    if($member && (int)$member!==(int)$scope['member_id'])throw new RuntimeException('Bài thi đã được cán bộ khác phụ trách.');
    if(!$member)$pdo->prepare('INSERT INTO exam_paper_grader_assignments(exam_paper_id,council_member_id,assigned_by_user_id) VALUES(?,?,?)')->execute([$paperId,$scope['member_id'],$userId]);
}
