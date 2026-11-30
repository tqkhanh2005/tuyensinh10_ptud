<?php
declare(strict_types=1);
ini_set('session.save_path',sys_get_temp_dir());
require_once __DIR__.'/../appeals/services/appeal_service.php';
require_once __DIR__.'/../publication/services/publication_service.php';

// No database connection or writes: verify the publication boundary before any score read.
final class GuardStatement extends PDOStatement {
    public function __construct(private mixed $value,private Closure $onExecute) {}
    public function execute(?array $params=null): bool {($this->onExecute)($params);return true;}
    public function fetchColumn(int $column=0): mixed {return $this->value;}
    public function fetchAll(int $mode=PDO::FETCH_DEFAULT,mixed ...$args): array {return $this->value;}
}
final class GuardDatabase extends PDO {
    public array $queries=[];
    public array $parameters=[];
    public function __construct(private bool $published) {}
    public function prepare(string $query,array $options=[]): PDOStatement|false {
        $this->queries[]=$query;
        $value=str_contains($query,'publication_events')?$this->published:[['id'=>12,'subject_code'=>'TOAN','total_score'=>'8.25','appeal_id'=>null]];
        return new GuardStatement($value,function($params){$this->parameters[]=$params;});
    }
}
$checks=0;
function guard_check(bool $ok,string $label): void {global $checks;if(!$ok)throw new RuntimeException($label);$checks++;}
foreach([
    'eligible subjects'=>static fn($db)=>appeal_eligible_subjects($db,7,42),
    'registration window'=>static fn($db)=>appeal_window_open($db,42),
    'submit appeal'=>static fn($db)=>create_appeal($db,7,42,12,'Xin kiểm tra lại bài thi'),
    'view scores'=>static fn($db)=>public_exam_results($db,42,7)
] as $label=>$operation){
    $db=new GuardDatabase(false);$blocked=false;
    try{$operation($db);}catch(RuntimeException $e){$blocked=str_contains($e->getMessage(),'chưa được công bố');}
    guard_check($blocked,'Unpublished '.$label.' must be blocked');
    guard_check(count($db->queries)===1,'Unpublished '.$label.' must not read any scores or create requests');
}
$db=new GuardDatabase(true);$rows=appeal_eligible_subjects($db,7,42);
guard_check(count($rows)===1 && $rows[0]['total_score']==='8.25','Published subjects are available');
guard_check($db->parameters[0]===[42] && $db->parameters[1]===['period'=>42,'candidate'=>7],'Both reads use the selected period and authenticated candidate');
echo "Passed $checks publication/appeal boundary checks; no database writes.\n";
