<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(2);
ini_set('session.save_path',sys_get_temp_dir());
require_once __DIR__.'/../hoi-dong/services/council_service.php';

// SQLite exercises account writes/rollback without touching the application database.
// FOR UPDATE locks are MySQL-specific and require separate MySQL integration coverage.
final class CouncilUsernameFixture extends PDO {
    public function prepare(string $query,array $options=[]): PDOStatement|false {
        return parent::prepare(str_replace(' FOR UPDATE','',$query),$options);
    }
}
$pdo=new CouncilUsernameFixture('sqlite::memory:',null,null,[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]);
$pdo->exec('CREATE TABLE users(id INTEGER PRIMARY KEY AUTOINCREMENT,username TEXT UNIQUE COLLATE NOCASE,password_hash TEXT,full_name TEXT,role TEXT,active INTEGER,must_change_password INTEGER,last_login_at TEXT);
CREATE TABLE roles(id INTEGER PRIMARY KEY,code TEXT,active INTEGER);
CREATE TABLE user_roles(user_id INTEGER,role_id INTEGER,UNIQUE(user_id,role_id));
CREATE TABLE admission_periods(id INTEGER PRIMARY KEY,status TEXT);
CREATE TABLE councils(id INTEGER PRIMARY KEY,admission_period_id INTEGER);
CREATE TABLE council_members(id INTEGER PRIMARY KEY,council_id INTEGER,staff_id INTEGER);
CREATE TABLE council_member_accounts(council_member_id INTEGER,user_id INTEGER UNIQUE,role_code TEXT);
INSERT INTO roles VALUES(1,"paper_officer",1),(2,"score_officer",1);
INSERT INTO admission_periods VALUES(1,"published"),(2,"published");
INSERT INTO councils VALUES(1,1),(2,2);
INSERT INTO council_members VALUES(1,1,10),(2,2,10);');
$checks=0;
$assert=static function(bool $ok,string $label)use(&$checks):void{if(!$ok)throw new RuntimeException($label);echo 'PASS ',++$checks,': ',$label,PHP_EOL;};
$reject=static function(callable $fn,string $label)use($pdo,$assert):void{
    $pdo->beginTransaction();try{$fn();}catch(InvalidArgumentException $e){$pdo->rollBack();$assert(true,$label);return;}
    $pdo->rollBack();throw new RuntimeException($label);
};
$assert(council_username('grading','Nguyễn Văn An')==='CHT_NguyenVanAn','Canonical username has no numeric suffix');
$assert(council_username('appeal','Bùi Quang Huy')==='PK_BuiQuangHuy','Vietnamese name and council prefix preserved');
$pdo->beginTransaction();
$a=council_issue_account($pdo,'grading','Nguyễn Văn An',10,'paper_officer');
$pdo->prepare('INSERT INTO council_member_accounts VALUES(1,?,"paper_officer")')->execute([$a['id']]);$pdo->commit();
$assert($a['username']==='CHT_NguyenVanAn','First account uses canonical name');
$reject(fn()=>council_issue_account($pdo,'grading','Nguyễn Văn An',10,'score_officer'),'Open-period collision is rejected instead of appending a number');
$assert((int)$pdo->query('SELECT COUNT(*) FROM users')->fetchColumn()===1,'Collision does not create another account');
$pdo->exec('UPDATE admission_periods SET status="closed" WHERE id=1; UPDATE users SET active=0;');
$reject(fn()=>council_issue_account($pdo,'grading','Nguyễn Văn An',20,'score_officer'),'Different staff with identical name cannot take over closed account');
$pdo->beginTransaction();$reused=council_issue_account($pdo,'grading','Nguyễn Văn An',10,'score_officer');
$pdo->prepare('INSERT INTO council_member_accounts VALUES(2,?,"score_officer")')->execute([$reused['id']]);$pdo->rollBack();
$assert((int)$pdo->query('SELECT active FROM users')->fetchColumn()===0 && (int)$pdo->query('SELECT council_member_id FROM council_member_accounts')->fetchColumn()===1,'Later council failure rolls back reactivation and old binding removal');
$pdo->beginTransaction();$reused=council_issue_account($pdo,'grading','Nguyễn Văn An',10,'score_officer');
$pdo->prepare('INSERT INTO council_member_accounts VALUES(2,?,"score_officer")')->execute([$reused['id']]);$pdo->commit();
$assert($reused['id']===$a['id'] && $reused['username']===$a['username'],'Same staff reuses closed-period account without suffix');
$assert((int)$pdo->query('SELECT council_member_id FROM council_member_accounts')->fetchColumn()===2,'Only new council provides account scope');
$assert((int)$pdo->query('SELECT COUNT(*) FROM user_roles')->fetchColumn()===1 && (int)$pdo->query('SELECT role_id FROM user_roles')->fetchColumn()===2,'Role replaced rather than accumulating permissions');
$user=$pdo->query('SELECT * FROM users')->fetch();
$assert((int)$user['active']===1 && password_verify(COUNCIL_DEFAULT_PASSWORD,$user['password_hash']),'Reused account enabled with current issued password');
$pdo->exec('INSERT INTO users(username,active) VALUES("PK_BuiQuangHuy",0)');
$reject(fn()=>council_issue_account($pdo,'appeal','Bùi Quang Huy',10,'score_officer'),'Unrelated account without council ownership is not reused');
