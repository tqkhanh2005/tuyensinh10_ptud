<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(2);
// This boundary must work without a database or an authenticated session.
$moves=json_decode((string)file_get_contents(__DIR__.'/../docs/SERVICE_FILE_MOVES.json'),true,512,JSON_THROW_ON_ERROR);
$temp=sys_get_temp_dir().'/ts10_private_services_'.bin2hex(random_bytes(8));mkdir($temp,0700);
$server=null;$checks=0;
try{
    $socket=stream_socket_server('tcp://127.0.0.1:0',$errno,$error);$address=stream_socket_get_name($socket,false);fclose($socket);
    $server=proc_open([PHP_BINARY,'-d','session.save_path='.$temp,'-S',$address,'router.php'],[0=>['pipe','r'],1=>['file',$temp.'/server.log','w'],2=>['redirect',1]],$pipes,dirname(__DIR__),getenv());
    if(!is_resource($server))throw new RuntimeException('Cannot start HTTP server');fclose($pipes[0]);
    for($i=0;$i<40;$i++){$ready=@fsockopen('127.0.0.1',(int)substr(strrchr($address,':'),1));if($ready){fclose($ready);break;}usleep(100000);}
    $paths=array_merge(array_keys($moves),array_values($moves),['schools/%73ervices/school_admission_service.php','exam/SERVICES/exam_service.php','schools/services/']);
    foreach($paths as $path)foreach(['GET','POST'] as $method){
        $ch=curl_init('http://'.$address.'/'.$path);curl_setopt_array($ch,[CURLOPT_RETURNTRANSFER=>true,CURLOPT_TIMEOUT=>10]);
        if($method==='POST'){curl_setopt($ch,CURLOPT_POST,true);curl_setopt($ch,CURLOPT_POSTFIELDS,'action=save');}
        $body=curl_exec($ch);$status=(int)curl_getinfo($ch,CURLINFO_HTTP_CODE);curl_close($ch);
        if($status!==404 || $body!=='404 Not Found')throw new RuntimeException('Private service boundary failed: '.$method.' '.$path);
        ++$checks;
    }
    echo "Passed $checks HTTP private service checks; database not required.\n";
}finally{
    if(is_resource($server)){proc_terminate($server);proc_close($server);}
    foreach(glob($temp.'/*')?:[] as $file)if(is_file($file))unlink($file);
    rmdir($temp);
}
