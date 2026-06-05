<?php
// config.php - ข้อมูลวีดีโอเดิม (commented out: ใช้ DB แทนแล้ว)
// ดูตาราง `courses` และ `lessons` ในฐานข้อมูลแทน

/*
define('VIDEOS', [
    1 => [
        'id' => 1,
        'title' => 'บทที่ 1: รู้จักกับระบบรถไฟฟ้า',
        'filename' => 'lesson_1.mp4',
        'duration' => 300,
    ],
    2 => [
        'id' => 2,
        'title' => 'บทที่ 2: ระบบความปลอดภัย',
        'filename' => 'lesson_2.mp4',
        'duration' => 600,
    ],
    3 => [
        'id' => 3,
        'title' => 'บทที่ 3: การบำรุงรักษา',
        'filename' => 'lesson_3.mp4',
        'duration' => 600,
    ],
    4 => [
        'id' => 4,
        'title' => 'บทที่ 4: มาตรฐานการให้บริการ',
        'filename' => 'lesson_4.mp4',
        'duration' => 600,
    ],
    5 => [
        'id' => 5,
        'title' => 'บทที่ 5: การจัดการเหตุฉุกเฉิน',
        'filename' => 'lesson_5.mp4',
        'duration' => 600,
    ],
]);

define('VIDEO_PATH', __DIR__ . '/videos/');
*/

// ยังคงกำหนด VIDEO_PATH สำหรับ stream.php
define('VIDEO_PATH', __DIR__ . '/videos/');
