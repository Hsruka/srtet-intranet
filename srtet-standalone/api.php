<?php
// api.php - API Endpoints สำหรับ Progress Tracking
// ดึงข้อมูล lesson จาก DB แทน config.php VIDEOS เดิม

header('Content-Type: application/json; charset=utf-8');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') exit(0);

require_once __DIR__ . '/auth.php';
requireLogin(); // บังคับ login
$currentUser = currentUser();

require_once __DIR__ . '/db.php';
require_once __DIR__ . '/session.php';
// require_once __DIR__ . '/config.php'; // ไม่ใช้แล้ว ดึงจาก DB แทน

function jsonResponse($data, $code = 200) {
    http_response_code($code);
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

function getJsonInput() {
    return json_decode(file_get_contents('php://input'), true) ?? [];
}

// Helper: ตรวจสอบ lesson มีอยู่จริงใน DB (แทน isset(VIDEOS[$id]) เดิม)
function lessonExists(int $id): bool {
    return DB::fetchOne("SELECT id FROM lessons WHERE id = ? AND is_active = 1 LIMIT 1", [$id]) !== null;
}

$method = $_SERVER['REQUEST_METHOD'];
$action = $_GET['action'] ?? '';

// GET progress?lesson={id}
if ($method === 'GET' && $action === 'progress') {
    $lessonId = intval($_GET['lesson'] ?? 0);
    if ($lessonId < 1 || !lessonExists($lessonId)) {
        jsonResponse(['success' => false, 'error' => 'Invalid lesson ID'], 400);
    }
    $progress = DB::fetchOne(
        "SELECT * FROM lesson_progress WHERE staff_id = ? AND lesson_id = ? LIMIT 1",
        [$currentUser['staff_id'], $lessonId]
    );
    if (!$progress) {
        jsonResponse(['success' => true, 'progress' => [
            'lessonId' => $lessonId, 'lastPosition' => 0,
            'maxWatched' => 0, 'isCompleted' => false, 'completedAt' => null
        ]]);
    }
    jsonResponse(['success' => true, 'progress' => [
        'lessonId'     => (int)$progress['lesson_id'],
        'lastPosition' => (int)$progress['last_position_seconds'],
        'maxWatched'   => (int)$progress['max_watched_seconds'],
        'isCompleted'  => (bool)$progress['is_completed'],
        'completedAt'  => $progress['completed_at']
    ]]);
}

// POST progress - บันทึก progress
elseif ($method === 'POST' && $action === 'progress') {
    $input        = getJsonInput();
    $lessonId     = intval($input['lessonId'] ?? 0);
    $lastPosition = intval($input['lastPosition'] ?? 0);
    $maxWatched   = intval($input['maxWatched'] ?? 0);
    $isCompleted  = (bool)($input['isCompleted'] ?? false);

    if ($lessonId < 1 || !lessonExists($lessonId)) {
        jsonResponse(['success' => false, 'error' => 'Invalid lesson ID'], 400);
    }
    if ($lastPosition < 0 || $maxWatched < 0) {
        jsonResponse(['success' => false, 'error' => 'Invalid progress values'], 400);
    }

    $sessionId = AnonymousSession::getSessionId(); // ยังเก็บ session_id ไว้ใน record
    $staffId   = $currentUser['staff_id'];
    $now       = date('Y-m-d H:i:s');

    // ค้นหา record จาก staff_id (ไม่ใช่ session_id เพื่อรองรับหลาย session)
    $existing = DB::fetchOne(
        "SELECT id, max_watched_seconds, is_completed FROM lesson_progress
         WHERE staff_id = ? AND lesson_id = ? LIMIT 1",
        [$staffId, $lessonId]
    );

    if ($existing) {
        $newMax  = max((int)$existing['max_watched_seconds'], $maxWatched);
        $newDone = $existing['is_completed'] || $isCompleted;
        DB::execute(
            "UPDATE lesson_progress
             SET session_id = ?, last_position_seconds = ?, max_watched_seconds = ?,
                 is_completed = ?, completed_at = COALESCE(completed_at, ?), updated_at = ?
             WHERE id = ?",
            [$sessionId, $lastPosition, $newMax, $newDone,
             ($newDone && !$existing['is_completed'] ? $now : null), $now, $existing['id']]
        );
        jsonResponse(['success' => true, 'message' => 'Progress updated',
            'progress' => ['lessonId' => $lessonId, 'lastPosition' => $lastPosition, 'maxWatched' => $newMax, 'isCompleted' => $newDone]
        ]);
    } else {
        DB::insert(
            "INSERT INTO lesson_progress
             (session_id, staff_id, lesson_id, last_position_seconds, max_watched_seconds, is_completed, completed_at, updated_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
            [$sessionId, $staffId, $lessonId, $lastPosition, $maxWatched, $isCompleted, ($isCompleted ? $now : null), $now]
        );
        jsonResponse(['success' => true, 'message' => 'Progress created',
            'progress' => ['lessonId' => $lessonId, 'lastPosition' => $lastPosition, 'maxWatched' => $maxWatched, 'isCompleted' => $isCompleted]
        ], 201);
    }
}

// GET all_progress
elseif ($method === 'GET' && $action === 'all_progress') {
    $allProgress = DB::fetchAll(
        "SELECT lesson_id, last_position_seconds, max_watched_seconds, is_completed, completed_at, updated_at
         FROM lesson_progress WHERE staff_id = ? ORDER BY lesson_id ASC",
        [$currentUser['staff_id']]
    );
    $formatted = [];
    foreach ($allProgress as $p) {
        $formatted[$p['lesson_id']] = [
            'lessonId'     => (int)$p['lesson_id'],
            'lastPosition' => (int)$p['last_position_seconds'],
            'maxWatched'   => (int)$p['max_watched_seconds'],
            'isCompleted'  => (bool)$p['is_completed'],
            'completedAt'  => $p['completed_at'],
            'updatedAt'    => $p['updated_at']
        ];
    }
    jsonResponse(['success' => true, 'staffId' => $currentUser['staff_id'], 'progress' => $formatted]);
}

// GET session_info
elseif ($method === 'GET' && $action === 'session_info') {
    $stats = DB::fetchOne(
        "SELECT * FROM v_session_progress WHERE staff_id = ? LIMIT 1",
        [$currentUser['staff_id']]
    );
    jsonResponse(['success' => true,
        'user'  => ['staffId' => $currentUser['staff_id'], 'staffName' => $currentUser['staff_name'], 'idSec' => $currentUser['id_sec']],
        'stats' => $stats ?: ['total_lessons_started' => 0, 'completed_lessons' => 0, 'overall_progress_percent' => 0, 'total_watch_time_seconds' => 0]
    ]);
}

// POST clear_progress — ล้าง progress เฉพาะของ user ที่ login อยู่
elseif ($method === 'POST' && $action === 'clear_progress') {
    DB::execute(
        "DELETE FROM lesson_progress WHERE staff_id = ?",
        [$currentUser['staff_id']]
    );
    jsonResponse(['success' => true, 'message' => 'Progress cleared for staff_id ' . $currentUser['staff_id']]);
}

// GET get_note?lesson={id} — ดึง note ของ user + lesson
elseif ($method === 'GET' && $action === 'get_note') {
    $lessonId = intval($_GET['lesson'] ?? 0);
    if ($lessonId < 1 || !lessonExists($lessonId)) {
        jsonResponse(['success' => false, 'error' => 'Invalid lesson ID'], 400);
    }
    $note = DB::fetchOne(
        "SELECT content FROM lesson_notes WHERE staff_id = ? AND lesson_id = ? LIMIT 1",
        [$currentUser['staff_id'], $lessonId]
    );
    jsonResponse(['success' => true, 'content' => $note['content'] ?? '']);
}

// POST save_note — บันทึก/อัปเดต note
elseif ($method === 'POST' && $action === 'save_note') {
    $input    = getJsonInput();
    $lessonId = intval($input['lessonId'] ?? 0);
    $content  = trim($input['content'] ?? '');

    if ($lessonId < 1 || !lessonExists($lessonId)) {
        jsonResponse(['success' => false, 'error' => 'Invalid lesson ID'], 400);
    }

    $now      = date('Y-m-d H:i:s');
    $existing = DB::fetchOne(
        "SELECT id FROM lesson_notes WHERE staff_id = ? AND lesson_id = ? LIMIT 1",
        [$currentUser['staff_id'], $lessonId]
    );

    if ($existing) {
        DB::execute(
            "UPDATE lesson_notes SET content = ?, updated_at = ? WHERE id = ?",
            [$content, $now, $existing['id']]
        );
    } else {
        DB::insert(
            "INSERT INTO lesson_notes (staff_id, lesson_id, content, created_at, updated_at)
             VALUES (?, ?, ?, ?, ?)",
            [$currentUser['staff_id'], $lessonId, $content, $now, $now]
        );
    }
    jsonResponse(['success' => true, 'message' => 'Note saved']);
}

else {
    jsonResponse(['success' => false, 'error' => 'Endpoint not found'], 404);
}