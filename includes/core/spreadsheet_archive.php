<?php
declare(strict_types=1);

/** ZIP access without extracting uploaded archives; Phar supports XLSX on XAMPP without ext-zip. */
final class SpreadsheetArchive
{
    private ?ZipArchive $zip = null;
    private ?PharData $phar = null;
    private string $path;

    public function __construct(?string $source = null)
    {
        $tmp = tempnam(sys_get_temp_dir(), 'sheet_');
        if ($tmp === false) throw new RuntimeException('Không tạo được tệp tạm.');
        unlink($tmp);
        $this->path = $tmp . '.zip';
        try {
            if ($source !== null && !copy($source, $this->path)) throw new RuntimeException('Không đọc được tệp tải lên.');
            if (class_exists('ZipArchive')) {
                $zip = new ZipArchive();
                if ($zip->open($this->path, $source === null ? ZipArchive::CREATE : 0) !== true) throw new InvalidArgumentException('Tệp XLSX không hợp lệ.');
                $this->zip = $zip;
            } else {
                $this->phar = new PharData($this->path, 0, null, Phar::ZIP);
            }
        } catch (Throwable $e) {
            $this->cleanup();
            throw new InvalidArgumentException('Không đọc hoặc tạo được tệp XLSX.', 0, $e);
        }
    }

    public function addFromString(string $name, string $data): void
    {
        if ($this->zip) {
            if (!$this->zip->addFromString($name, $data)) throw new RuntimeException('Không ghi được XLSX.');
        } else {
            $this->phar[$name] = $data;
        }
    }

    public function getFromName(string $name): string|false
    {
        if ($this->zip) {
            $stat = $this->zip->statName($name);
            if ($stat === false) return false;
            if ($stat['size'] > 16 * 1024 * 1024) throw new InvalidArgumentException('Nội dung XLSX quá lớn.');
            return $this->zip->getFromName($name);
        }
        if (!isset($this->phar[$name])) return false;
        if ($this->phar[$name]->getSize() > 16 * 1024 * 1024) throw new InvalidArgumentException('Nội dung XLSX quá lớn.');
        return $this->phar[$name]->getContent();
    }

    public function bytes(): string
    {
        $this->close();
        $data = file_get_contents($this->path);
        if ($data === false) throw new RuntimeException('Không đọc được XLSX.');
        return $data;
    }

    public function close(): void
    {
        if ($this->zip) { $this->zip->close(); $this->zip = null; }
        $this->phar = null;
    }

    private function cleanup(): void
    {
        $this->close();
        if (is_file($this->path)) unlink($this->path);
    }

    public function __destruct() { $this->cleanup(); }
}
