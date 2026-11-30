<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(2);
// Read-only HTTP checks. Session fixtures and server logs stay outside the project.
require_once __DIR__.'/../includes/core/db.php';
$pdo=db();$checks=0;$server=null;
$temp=sys_get_temp_dir().'/ts10_selection_routes_'.bin2hex(random_bytes(8));mkdir($temp,0700);
$assert=static function(bool $ok,string $label)use(&$checks):void{if(!$ok)throw new RuntimeException($label);++$checks;};
try{
    $sessions=[];
    foreach(['so_gdtd','candidate'] as $role){
        $q=$pdo->prepare('SELECT u.* FROM users u JOIN user_roles ur ON ur.user_id=u.id JOIN roles r ON r.id=ur.role_id WHERE r.code=? AND u.active=1 AND u.must_change_password=0 AND (SELECT COUNT(*) FROM user_roles x WHERE x.user_id=u.id)=1 LIMIT 1');
        $q->execute([$role]);$u=$q->fetch();if(!$u)throw new RuntimeException('Missing account fixture: '.$role);
        $sid=bin2hex(random_bytes(20));$auth=['user_id'=>(int)$u['id'],'id'=>(int)$u['id'],'username'=>$u['username'],'full_name'=>$u['full_name'],'role'=>$role,'roles'=>[$role]];
        file_put_contents($temp.'/sess_'.$sid,'auth|'.serialize($auth).'csrf_token|'.serialize(bin2hex(random_bytes(20))));$sessions[$role]=$sid;
    }
    $socket=stream_socket_server('tcp://127.0.0.1:0',$errno,$error);$address=stream_socket_get_name($socket,false);fclose($socket);
    $server=proc_open([PHP_BINARY,'-d','session.save_path='.$temp,'-S',$address,'router.php'],[0=>['pipe','r'],1=>['file',$temp.'/server.log','w'],2=>['redirect',1]],$pipes,dirname(__DIR__),getenv());
    if(!is_resource($server))throw new RuntimeException('Cannot start HTTP server');fclose($pipes[0]);
    for($i=0;$i<40;$i++){$ready=@fsockopen('127.0.0.1',(int)substr(strrchr($address,':'),1));if($ready){fclose($ready);break;}usleep(100000);}
    $period=(int)$pdo->query('SELECT MAX(admission_period_id) FROM admission_period_configs')->fetchColumn();
    $assert($period>0,'Configured period exists for the preview view');
    $http=static function(string $route,?string $sid=null,?array $post=null,int $period=0)use($address):array{
        $ch=curl_init('http://'.$address.'/'.$route.(str_contains($route,'?')?'&':'?').'period_id='.$period);
        curl_setopt_array($ch,[CURLOPT_RETURNTRANSFER=>true,CURLOPT_TIMEOUT=>15]);
        if($sid)curl_setopt($ch,CURLOPT_COOKIE,'PHPSESSID='.$sid);
        if($post!==null){curl_setopt($ch,CURLOPT_POST,true);curl_setopt($ch,CURLOPT_POSTFIELDS,http_build_query($post));}
        $body=curl_exec($ch);$status=(int)curl_getinfo($ch,CURLINFO_HTTP_CODE);curl_close($ch);return [$status,$body];
    };
    [$status,$body]=$http('index.php');
    $assert($status===200 && !preg_match('/Warning:|Fatal error|Failed opening/',(string)$body),'Homepage works after removing unused views and data');
    foreach(['profile_status','admission_result'] as $type){
        $reportPeriod=(int)$pdo->query($type==='profile_status'
            ? 'SELECT MAX(admission_period_id) FROM aspirations'
            : "SELECT MAX(admission_period_id) FROM publication_events WHERE publication_type='admission_results' AND status='published'")->fetchColumn();
        $route='statistics/index.php?type='.$type;
        [$status,$body]=$http($route,$sessions['so_gdtd'],null,$reportPeriod);
        $assert($status===200 && !preg_match('/Warning:|Fatal error|Undefined variable/',(string)$body),'Statistics route renders '.$type);
        if($reportPeriod>0)$assert(str_contains((string)$body,'statistics-donut') && str_contains((string)$body,'statistics-bar-track'),'Published data renders both charts '.$type);
        $assert($http($route,$sessions['candidate'],null,$reportPeriod)[0]===403,'Candidate denied global statistics');
        $assert($http($route)[0]===302,'Guest requires login');
    }
    [$status,$body]=$http('statistics/index.php?type=invalid',$sessions['so_gdtd'],null,$period);
    $assert($status===200 && !str_contains((string)$body,'statistics-donut'),'Invalid report type shows no chart');
    [$status,$body]=$http('statistics/index.php?type=profile_status',$sessions['so_gdtd'],null,2147483647);
    $assert($status===200 && !str_contains((string)$body,'statistics-donut'),'No records produce an empty state');
    [$status,$body]=$http('statistics/charts.css');
    $assert($status===200 && str_contains((string)$body,'.statistics-metrics'),'Chart stylesheet is served');
    $moves=json_decode((string)file_get_contents(__DIR__.'/../docs/SERVICE_FILE_MOVES.json'),true,512,JSON_THROW_ON_ERROR);
    foreach($moves as $service){
        $assert($http($service)[0]===404,'Service hidden from guests: '.$service);
        $assert($http($service,$sessions['so_gdtd'])[0]===404,'Service hidden from authenticated users: '.$service);
    }
    $assert($http('schools/%73ervices/school_admission_service.php')[0]===404,'Encoded service path remains private');
    echo "Passed $checks homepage, statistics and service privacy HTTP checks; no database writes.\n";
}finally{
    if(is_resource($server)){proc_terminate($server);proc_close($server);}
    foreach(glob($temp.'/*')?:[] as $file)if(is_file($file))unlink($file);
    rmdir($temp);
}
