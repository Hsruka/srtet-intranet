<?php
// stream.php - ส่งไฟล์วีดีโอ (Range request support)
// ดึง filename จาก DB แทน config.php VIDEOS เดิม

require_once __DIR__ . '/auth.php';
requireLogin();

require_once __DIR__ . '/db.php';

$lessonId = isset($_GET['lesson']) ? intval($_GET['lesson']) : 0;

// ดึงข้อมูล lesson จาก DB (แทน VIDEOS[$lessonId] เดิม)
// require_once __DIR__ . '/config.php'; // ไม่ใช้แล้ว
$lesson = DB::fetchOne(
    "SELECT filename FROM lessons WHERE id = ? AND is_active = 1 LIMIT 1",
    [$lessonId]
);

if (!$lesson) {
    http_response_code(404);
    exit('Video not found');
}

$filePath = __DIR__ . '/videos/' . $lesson['filename'];

if (!file_exists($filePath)) {
    http_response_code(404);
    exit('Video file not found: ' . $lesson['filename']);
}

$fileSize = filesize($filePath);
$mimeType = 'video/mp4';
$range    = $_SERVER['HTTP_RANGE'] ?? null;

if ($range) {
    if (!preg_match('/bytes=(\d+)-(\d*)/', $range, $matches)) {
        http_response_code(416);
        header("Content-Range: bytes */$fileSize");
        exit;
    }
    $start = intval($matches[1]);
    $end   = !empty($matches[2]) ? intval($matches[2]) : $fileSize - 1;

    if ($start > $end || $start >= $fileSize || $end >= $fileSize) {
        http_response_code(416);
        header("Content-Range: bytes */$fileSize");
        exit;
    }
    $length = $end - $start + 1;

    http_response_code(206);
    header("Content-Type: $mimeType");
    header("Content-Length: $length");
    header("Content-Range: bytes $start-$end/$fileSize");
    header("Accept-Ranges: bytes");
    header("Cache-Control: no-cache");

    $fp = fopen($filePath, 'rb');
    fseek($fp, $start);
    $remaining = $length;
    while ($remaining > 0 && !feof($fp)) {
        $chunk = min(8192, $remaining);
        echo fread($fp, $chunk);
        $remaining -= $chunk;
        flush();
    }
    fclose($fp);
} else {
    http_response_code(200);
    header("Content-Type: $mimeType");
    header("Content-Length: $fileSize");
    header("Accept-Ranges: bytes");
    header("Cache-Control: no-cache");
    readfile($filePath);
}
exit;
