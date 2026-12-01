<?php
declare(strict_types=1);

/** Logical names are the application's SQL/array contract; physical names belong to the supplied database. */
function database_schema_map(): array
{
    static $map;
    return $map ??= require __DIR__.'/database_schema_map.php';
}

function database_uses_vietnamese_schema(PDO $pdo): bool
{
    $q = $pdo->query("SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='taikhoan' AND TABLE_TYPE='BASE TABLE'");
    return (bool)$q->fetchColumn();
}

function database_physical_table(PDO $pdo, string $logical): string
{
    return database_uses_vietnamese_schema($pdo) ? (database_schema_map()[$logical]['table'] ?? $logical) : $logical;
}

/** Preflight every mapping before any DDL; never replace a table or an unrelated view. */
function database_compatibility_install(PDO $pdo, bool $apply = false): array
{
    if ($pdo->inTransaction()) throw new RuntimeException('Không cài view trong giao dịch đang mở.');
    if (!database_uses_vietnamese_schema($pdo)) throw new RuntimeException('Không tìm thấy database tiếng Việt (bảng taikhoan).');
    $schema = (string)$pdo->query('SELECT DATABASE()')->fetchColumn();
    $objects = $pdo->query('SELECT TABLE_NAME,TABLE_TYPE FROM information_schema.TABLES WHERE TABLE_SCHEMA=DATABASE()')->fetchAll(PDO::FETCH_KEY_PAIR);
    $columns = [];
    foreach ($pdo->query('SELECT TABLE_NAME,COLUMN_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() ORDER BY TABLE_NAME,ORDINAL_POSITION') as $row) {
        $columns[$row['TABLE_NAME']][] = $row['COLUMN_NAME'];
    }
    $pending = [];
    foreach (database_schema_map() as $logical => $mapping) {
        $physical = $mapping['table'];
        if (($objects[$physical] ?? '') !== 'BASE TABLE') throw new RuntimeException('Thiếu bảng: '.$physical);
        foreach ($mapping['columns'] as $column) {
            if (!in_array($column, $columns[$physical] ?? [], true)) throw new RuntimeException('Thiếu cột: '.$physical.'.'.$column);
        }
        $select = [];
        foreach ($mapping['columns'] as $alias => $column) $select[] = "`$column` AS `$alias`";
        $sql = 'SELECT '.implode(', ', $select)." FROM `$physical`";
        if (isset($objects[$logical])) {
            if ($objects[$logical] !== 'VIEW') throw new RuntimeException('Tên ánh xạ đã là bảng dữ liệu; không ghi đè: '.$logical);
            $q = $pdo->prepare('SELECT VIEW_DEFINITION,IS_UPDATABLE,SECURITY_TYPE FROM information_schema.VIEWS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=?');
            $q->execute([$logical]);
            $view = $q->fetch(PDO::FETCH_ASSOC);
            $definition = str_replace('`', '', (string)($view['VIEW_DEFINITION'] ?? ''));
            $definition = str_replace([$schema.'.'.$physical.'.', $schema.'.'], ['', ''], $definition);
            $normalize = static fn(string $s): string => strtolower((string)preg_replace('/\s+/', '', str_replace('`', '', $s)));
            if (!$view || $view['IS_UPDATABLE'] !== 'YES' || $view['SECURITY_TYPE'] !== 'INVOKER' || $normalize($definition) !== $normalize($sql)) {
                throw new RuntimeException('View có sẵn không khớp ánh xạ; cần kiểm tra: '.$logical);
            }
        } else {
            $pending[$logical] = "CREATE ALGORITHM=MERGE SQL SECURITY INVOKER VIEW `$logical` AS $sql";
        }
    }
    if ($apply) {
        $created = [];
        try {
            foreach ($pending as $logical => $sql) { $pdo->exec($sql); $created[] = $logical; }
        } catch (Throwable $e) {
            // Only remove views created by this invocation; existing schema/data are untouched.
            foreach (array_reverse($created) as $logical) $pdo->exec("DROP VIEW `$logical`");
            throw $e;
        }
    }
    return ['database'=>$schema, 'mapped_tables'=>count(database_schema_map()), 'pending_views'=>array_keys($pending), 'applied'=>$apply];
}

/** The imported schema already contains these features; old English DDL must not run on views. */
function database_apply_legacy_migration(PDO $pdo, string $file): void
{
    if (database_uses_vietnamese_schema($pdo)) {
        $report = database_compatibility_install($pdo);
        if ($report['pending_views']) throw new RuntimeException('Chạy database/configure_vietnamese_schema.php --apply trước.');
        return;
    }
    $pdo->exec((string)file_get_contents($file));
}
