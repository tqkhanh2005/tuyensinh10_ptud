<?php
declare(strict_types=1);
ini_set('session.save_path',sys_get_temp_dir());
require_once __DIR__.'/../tuyen-sinh/services/admission_selection_service.php';
$checks=0;
function check(bool $ok,string $message): void {global $checks;if(!$ok)throw new RuntimeException($message);$checks++;}
$input=['policy'=>['priority_groups'=>['none'=>0,'priority'=>1.5],'encouragement_awards'=>['none'=>0],'bonus_cap'=>3.5],'subjects'=>[['id'=>1,'name'=>'Ngữ văn'],['id'=>2,'name'=>'Toán'],['id'=>3,'name'=>'Ngoại ngữ']],'bonus_reviews'=>[],'quotas'=>[],'candidates'=>[],'papers'=>[],'aspirations'=>[]];
foreach([1,2,3] as $id)$input['quotas'][]=['school_id'=>$id,'quota'=>1,'status'=>'set','active'=>1,'level'=>'THPT','name'=>'Trường mô phỏng '.$id];
foreach([1=>7.5,2=>8,3=>6] as $id=>$mark){
    $input['candidates'][]=['id'=>$id,'full_name'=>'Thí sinh '.$id,'exam_number'=>'S'.$id,'status'=>'active','eligible'=>1,'user_active'=>1,'legacy_bonus'=>0];
    foreach([1,2,3] as $subject)$input['papers'][]=['candidate_id'=>$id,'exam_subject_id'=>$subject,'attendance_status'=>'present','penalty_percent'=>0,'paper_status'=>'matched','appeal_status'=>null,'original_score'=>$mark];
    foreach([1,2,3] as $nv)$input['aspirations'][]=['id'=>$id*10+$nv,'candidate_id'=>$id,'school_id'=>$nv,'priority_order'=>$nv];
}
$input['bonus_reviews'][]=['candidate_id'=>1,'priority_group'=>'priority','award_group'=>'none','evidence'=>'Minh chứng mô phỏng'];
$plan=selection_plan($input);
check(!$plan['errors'] && !$plan['tie'],'Valid plan');
check($plan['assigned'][2]===21 && $plan['assigned'][1]===12,'Equal admission scores prefer original subject total');
check($plan['assigned'][3]===33,'Unassigned candidate advances to NV3');
check($plan['used']===[1=>1,2=>1,3=>1],'Shared quotas respected');
$stored=$input;$stored['bonus_reviews']=[];$stored['candidates'][0]['legacy_bonus']=1.5;$p=selection_plan($stored);
check($p['candidates'][1]['eligible_selection'] && $p['candidates'][1]['priority_points']===1.5,'Stored priority points do not require a separate reconciliation step');
foreach([-1,4,'invalid'] as $value){$stored['candidates'][0]['legacy_bonus']=$value;$p=selection_plan($stored);check(!$p['candidates'][1]['eligible_selection'],'Invalid stored priority points still exclude only the affected candidate');}
$missing=$input;$missing['papers'][0]['original_score']=null;$p=selection_plan($missing);
check(!$p['errors'] && !$p['candidates'][1]['eligible_selection'] && !isset($p['assigned'][1]),'Missing score excludes only affected candidate');
check(isset($p['assigned'][2],$p['assigned'][3]),'Other candidates still receive places when a score is missing');
foreach(['missing_school','inactive_school','missing_quota','duplicate_wish','invalid_order','missing_wish','pending_appeal','missing_paper','invalid_score','missing_number'] as $case){
    $bad=$input;
    if($case==='missing_school')$bad['aspirations'][0]['school_id']=999;
    if($case==='inactive_school' || $case==='missing_quota'){
        $bad['quotas'][]=['school_id'=>4,'quota'=>1,'status'=>$case==='missing_quota'?'draft':'set','active'=>$case==='inactive_school'?0:1,'level'=>'THPT','name'=>'Trường mô phỏng 4'];
        $bad['aspirations'][0]['school_id']=4;
    }
    if($case==='duplicate_wish')$bad['aspirations'][0]['school_id']=2;
    if($case==='invalid_order')$bad['aspirations'][0]['priority_order']=4;
    if($case==='missing_wish')array_shift($bad['aspirations']);
    if($case==='pending_appeal')$bad['papers'][0]['appeal_status']='pending';
    if($case==='missing_paper')array_shift($bad['papers']);
    if($case==='invalid_score')$bad['papers'][0]['original_score']=11;
    if($case==='missing_number')$bad['candidates'][0]['exam_number']=null;
    $p=selection_plan($bad);
    check(!$p['errors'] && !$p['tie'] && !$p['candidates'][1]['eligible_selection'] && !isset($p['assigned'][1]),$case.' excludes only affected candidate');
    check((bool)$p['candidates'][1]['reasons'] && isset($p['assigned'][2],$p['assigned'][3]) && array_sum($p['used'])===2,$case.' preserves reasons and places for valid candidates');
}
$bad=$input;foreach($bad['papers'] as &$paper)$paper['original_score']=null;unset($paper);$p=selection_plan($bad);
check(!$p['errors'] && !$p['assigned'] && array_sum($p['used'])===0,'All invalid candidates yield an empty selection');
$bad=$input;array_pop($bad['subjects']);check((bool)selection_plan($bad)['errors'],'Invalid period-wide subject configuration still blocks selection');
$tie=$input;$tie['bonus_reviews']=[];foreach($tie['papers'] as &$paper)if($paper['candidate_id']===1)$paper['original_score']=8;unset($paper);$p=selection_plan($tie);
check($p['tie']!==null,'Equal raw scores at boundary block confirmation');
$appeal=$input;$appeal['papers'][0]['appeal_status']='completed';$appeal['papers'][0]['appeal_score']=9;$p=selection_plan($appeal);
check($p['candidates'][1]['score_total']===24.0,'Completed appeal replaces original score');
$absent=$input;$absent['papers'][0]['attendance_status']='absent';$p=selection_plan($absent);check(!$p['candidates'][1]['eligible_selection'],'Absence excluded');
$zero=$input;$zero['papers'][0]['original_score']=0;$p=selection_plan($zero);check(!$p['candidates'][1]['eligible_selection'],'Zero mark excluded');
$rounds=$input;$rounds['quotas'][1]['quota']=2;$rounds['aspirations'][6]['school_id']=2;$rounds['aspirations'][7]['school_id']=1;$p=selection_plan($rounds);
check($p['assigned'][3]===31 && $p['assigned'][1]===12,'Later rounds use remaining quota without earlier-round score floor');
check($p['cutoffs'][2]['minimum']===18.0,'School cutoff is minimum admitted score even below capacity');
echo "Passed $checks selection checks (no database writes).\n";
