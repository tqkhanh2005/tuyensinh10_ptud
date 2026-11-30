<?php
declare(strict_types=1);

/** Resolve CLI tools from an explicit directory, the running XAMPP, or PATH. */
function mysql_tool(string $name): string {
    if (!in_array($name, ['mysql', 'mysqldump'], true)) {
        throw new InvalidArgumentException('Unsupported database tool.');
    }
    $binary = $name . (PHP_OS_FAMILY === 'Windows' ? '.exe' : '');
    $configured = getenv('MYSQL_BIN_DIR');
    if ($configured !== false && $configured !== '') {
        $path = rtrim($configured, '/\\') . '/' . $binary;
        if (!is_file($path)) throw new RuntimeException('Database tool missing: ' . $path);
        return $path;
    }
    $xampp = dirname(PHP_BINARY, 2) . '/mysql/bin/' . $binary;
    return is_file($xampp) ? $xampp : $binary;
}
