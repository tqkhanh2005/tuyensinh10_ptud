<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli' || !preg_match('/^ts10_workflow_[0-9]{14}_[a-f0-9]{8}$/',getenv('DB_NAME')?:'')) exit(2);
require_once __DIR__.'/../includes/core/db.php';
require_once __DIR__.'/../includes/maintenance/test_data_cleanup_service.php';
require_once __DIR__.'/../nhap-hoc/services/enrollment_schema_setup.php';
$pdo=db();$checks=0;
$assert=static function(bool $ok,string $message)use(&$checks):void {
    if(!$ok)throw new RuntimeException($message);
    ++$checks;
};
$before=cleanup_fingerprints(cleanup_snapshot($pdo));
foreach(database_schema_map() as $logical=>$mapping) {
    $physical=$mapping['table'];
    $columns=implode(',',array_map(static fn($c)=>"`$c`",array_values($mapping['columns'])));
    $native=$pdo->query("SELECT $columns FROM `$physical`")->fetchAll(PDO::FETCH_NUM);
    $aliased=$pdo->query("SELECT * FROM `$logical`")->fetchAll(PDO::FETCH_NUM);
    $assert($native===$aliased,'Every mapped row and column matches: '.$logical);
}
enrollment_schema_apply($pdo);
database_apply_legacy_migration($pdo,__DIR__.'/../database/015_admission_period_configuration.sql');
$assert($before===cleanup_fingerprints(cleanup_snapshot($pdo)),'Existing imported schema does not rerun legacy DDL or duplicate data');
$pdo->beginTransaction();
try {
    $code='SCHEMA_'.bin2hex(random_bytes(5));
    $q=$pdo->prepare('INSERT INTO schools(school_code,name,level,active) VALUES(?,?,?,1)');
    $q->execute([$code,'Trường mô phỏng TP.HCM','THPT']);
    $id=(int)$pdo->lastInsertId();
    $q=$pdo->prepare('SELECT maSoTruong FROM truong WHERE maTruong=?');$q->execute([$id]);
    $assert($id>0 && $q->fetchColumn()===$code,'Insert through view writes native table and returns native auto ID');
    $pdo->prepare('INSERT INTO schools(school_code,name,level) VALUES(?,?,?) ON DUPLICATE KEY UPDATE name=VALUES(name)')->execute([$code,'Trường mô phỏng TP.HCM cập nhật','THPT']);
    $q=$pdo->prepare('SELECT tenTruong FROM truong WHERE maTruong=?');$q->execute([$id]);
    $assert($q->fetchColumn()==='Trường mô phỏng TP.HCM cập nhật','Upsert through view uses native unique key');
    $pdo->prepare('DELETE FROM schools WHERE id=?')->execute([$id]);
    $q=$pdo->prepare('SELECT COUNT(*) FROM truong WHERE maTruong=?');$q->execute([$id]);
    $assert((int)$q->fetchColumn()===0,'Delete through view removes the native row');
    $score=$pdo->query('SELECT s.*,p.admission_period_id FROM scores s JOIN exam_papers p ON p.id=s.exam_paper_id LIMIT 1')->fetch();
    $assert((bool)$score,'Imported score available for trigger check');
    $actor=(int)$pdo->query('SELECT id FROM users WHERE active=1 LIMIT 1')->fetchColumn();
    $q=$pdo->prepare('SELECT COUNT(*) FROM publication_events WHERE admission_period_id=? AND publication_type="exam_results" AND status="published"');$q->execute([$score['admission_period_id']]);
    if(!$q->fetchColumn()) $pdo->prepare('INSERT INTO publication_events(admission_period_id,publication_type,status,published_by_user_id) VALUES(?,"exam_results","published",?)')->execute([$score['admission_period_id'],$actor]);
    foreach([
        ['UPDATE scores SET total_score=total_score WHERE id=?',[$score['id']]],
        ['DELETE FROM scores WHERE id=?',[$score['id']]],
        ['INSERT INTO scores(exam_paper_id,anonymous_code,total_score,entered_by) VALUES(?,?,?,?)',[$score['exam_paper_id'],$score['anonymous_code'],$score['total_score'],$actor]],
    ] as [$sql,$params]) {
        $locked=false;
        try{$pdo->prepare($sql)->execute($params);}catch(PDOException $e){$locked=$e->getCode()==='45000';}
        $assert($locked,'Native publication trigger protects writes through scores view');
    }
} finally {$pdo->rollBack();}
$assert($before===cleanup_fingerprints(cleanup_snapshot($pdo)),'All fixture writes roll back without changing existing records');
// A conflicting view must never be silently accepted or replaced by installation.
$pdo->exec('DROP VIEW schools');
$pdo->exec('CREATE SQL SECURITY INVOKER VIEW schools AS SELECT maTruong AS id FROM truong');
$rejected=false;
try{database_compatibility_install($pdo,true);}catch(RuntimeException $e){$rejected=true;}
$assert($rejected,'Installer rejects an incompatible pre-existing view');
$pdo->exec('DROP VIEW schools');database_compatibility_install($pdo,true);
echo "Passed $checks native schema, writable view, transaction and trigger checks.\n";
