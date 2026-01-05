<?php
$root = __DIR__ . DIRECTORY_SEPARATOR . '..' . DIRECTORY_SEPARATOR . 'resources' . DIRECTORY_SEPARATOR . 'views';
$it = new RecursiveIteratorIterator(new RecursiveDirectoryIterator($root));
$replacements = [
    "asset('public/" => "asset('",
    "asset(\"public/" => "asset(\"",
    "asset('public\\/" => "asset('",
    "asset(\"public\\/" => "asset(\"",
];
$filesChanged = 0;
foreach ($it as $file) {
    if ($file->isFile() && preg_match('/\.blade\.php$/', $file->getFilename())) {
        $path = $file->getPathname();
        $content = file_get_contents($path);
        $new = str_replace(array_keys($replacements), array_values($replacements), $content);
        if ($new !== $content) {
            file_put_contents($path, $new);
            $filesChanged++;
            echo "Patched: $path\n";
        }
    }
}
if ($filesChanged === 0) {
    echo "No files changed.\n";
} else {
    echo "Total files changed: $filesChanged\n";
}
