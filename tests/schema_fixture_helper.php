<?php
declare(strict_types=1);
require_once __DIR__.'/../includes/core/database_schema.php';

/** Clone native column definitions into a connection-local logical table for existing unit fixtures. */
function schema_temporary_fixture(PDO $pdo, string $logical): void
{
    $map=database_schema_map();
    if (!isset($map[$logical])) throw new InvalidArgumentException('Unknown fixture table');
    $physical=database_physical_table($pdo,$logical);
    $ddl=$pdo->query("SHOW CREATE TABLE `$physical`")->fetch(PDO::FETCH_NUM)[1];
    if($physical!==$logical) {
        $names=array_flip($map[$logical]['columns']);$names[$physical]=$logical;
        $ddl=preg_replace_callback('/`([^`]+)`/',static fn($m)=>'`'.($names[$m[1]] ?? $m[1]).'`',$ddl);
    }
    $pdo->exec(preg_replace('/^CREATE TABLE/','CREATE TEMPORARY TABLE',$ddl));
}
