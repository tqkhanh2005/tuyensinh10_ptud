<?php
declare(strict_types=1);
if(PHP_SAPI!=='cli')exit(2);
require_once __DIR__.'/../includes/core/request_path_policy.php';
$root=dirname(__DIR__);$moves=json_decode((string)file_get_contents($root.'/docs/SERVICE_FILE_MOVES.json'),true,512,JSON_THROW_ON_ERROR);$checks=0;
$assert=static function(bool $ok,string $label)use(&$checks):void{if(!$ok)throw new RuntimeException($label);++$checks;};
foreach($moves as $old=>$new){
    $assert(is_file($root.'/'.$new) && !file_exists($root.'/'.$old),'Service moved: '.$new);
    $assert(request_path_is_private('/'.$new),'Private service: '.$new);
    $assert(request_path_is_private('/'.str_replace('/services/','/%73ervices/',$new)),'Encoded service path blocked');
    $assert(request_path_is_private('/'.str_replace('/services/','/SERVICES/',$new)),'Case variant blocked');
    $assert(request_path_is_private(str_replace('/','\\','/'.$new)),'Backslash variant blocked');
}
foreach(['truong/them-truong.php','tuyen-sinh/calculate.php','ky-thi/scores.php','thong-ke/index.php'] as $route)$assert(!request_path_is_private('/'.$route),'Public controller still routable');
$iterator=new RecursiveIteratorIterator(new RecursiveDirectoryIterator($root,FilesystemIterator::SKIP_DOTS));
foreach($iterator as $file){
    $relative=str_replace('\\','/',substr($file->getPathname(),strlen($root)+1));
    if(preg_match('#^(?:\.git|\.source|node_modules|vendor|\.codex|\.agents)/#',$relative) || $file->getExtension()!=='php')continue;
    $source=(string)file_get_contents($file->getPathname());
    foreach($moves as $old=>$new)$assert(!str_contains($source,$old),'No old literal service path in '.$relative);
    // Verify local literal __DIR__ dependencies; skip interpolated and dynamic expressions.
    preg_match_all('/(?:require|include)(?:_once)?\s*(?:\(\s*)?__DIR__\s*\.\s*([\'"])([^\'"\r\n]+)\1\s*[;)]/',$source,$matches,PREG_SET_ORDER);
    foreach($matches as $match){
        if(str_contains($match[2],'$'))continue;
        $assert(is_file(dirname($file->getPathname()).$match[2]),'Existing include in '.$relative.': '.$match[2]);
    }
}
echo "Passed $checks service structure and private-path checks.\n";
