<?php
$f = __DIR__ . '/../resources/views/frontEnd/layouts/master.blade.php';
if (!file_exists($f)) {
    echo "file not found: $f\n";
    exit(1);
}
$s = file_get_contents($f);
$tags = ['div','header','nav','ul','li','a','section','footer','span','p','header','form','button','img'];
foreach ($tags as $t) {
    preg_match_all('/<' . preg_quote($t, '/') . '(\s|>)/i', $s, $o);
    preg_match_all('/<\/' . preg_quote($t, '/') . '>/i', $s, $c);
    $open = count($o[0]);
    $close = count($c[0]);
    echo sprintf("%s: open=%d close=%d\n", $t, $open, $close);
}
// Quick check for common broken patterns
$patterns = ['</a></a>','<a><a','<p><a','</p></a>','<a href="" > <a href=""'];
foreach ($patterns as $p) {
    $count = substr_count($s, $p);
    if ($count) echo "pattern '$p' found: $count\n";
}

echo "Done\n";
