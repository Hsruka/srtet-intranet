<?php
// player.php — HTML/CSS redesigned, PHP + JS logic unchanged

require_once __DIR__ . '/auth.php';
requireLogin();
$currentUser = currentUser();

require_once __DIR__ . '/db.php';
require_once __DIR__ . '/session.php';

$lessonId = isset($_GET['lesson']) ? intval($_GET['lesson']) : 0;

$lesson = DB::fetchOne(
    "SELECT l.*, c.title AS course_title 
     FROM lessons l
     LEFT JOIN courses c ON c.id = l.course_id
     WHERE l.id = ? AND l.is_active = 1 LIMIT 1",
    [$lessonId]
);
if (!$lesson) { header('Location: index.php'); exit; }

$prevLesson = DB::fetchOne(
    "SELECT id FROM lessons 
     WHERE course_id = ? AND is_active = 1 AND (sort_order < ? OR (sort_order = ? AND id < ?))
     ORDER BY sort_order DESC, id DESC LIMIT 1",
    [$lesson['course_id'], $lesson['sort_order'], $lesson['sort_order'], $lesson['id']]
);
$nextLesson = DB::fetchOne(
    "SELECT id FROM lessons 
     WHERE course_id = ? AND is_active = 1 AND (sort_order > ? OR (sort_order = ? AND id > ?))
     ORDER BY sort_order ASC, id ASC LIMIT 1",
    [$lesson['course_id'], $lesson['sort_order'], $lesson['sort_order'], $lesson['id']]
);

$staffId   = $currentUser['staff_id']; // ใช้ staff_id สำหรับ progress
$sessionId = AnonymousSession::getSessionId(); // ยังคงสร้าง session สำหรับ api.php

// ดึง progress จาก staff_id เป็นหลัก
$progress  = DB::fetchOne(
    "SELECT * FROM lesson_progress WHERE staff_id = ? AND lesson_id = ? LIMIT 1",
    [$staffId, $lessonId]
);
$initialMaxWatched   = $progress ? (int)$progress['max_watched_seconds'] : 0;
$initialLastPosition = $progress ? (int)$progress['last_position_seconds'] : 0;
$initialIsCompleted  = $progress ? (bool)$progress['is_completed'] : false;

// ── Sidebar: ดึงบทเรียนทั้งหมดในคอร์ส (UI only) ──────
$sidebarLessons = DB::fetchAll(
    "SELECT id, title, duration FROM lessons
     WHERE course_id = ? AND is_active = 1 ORDER BY sort_order ASC, id ASC",
    [$lesson['course_id']]
);
$sidebarProg = [];
if ($sidebarLessons) {
    $ids = array_column($sidebarLessons, 'id');
    $ph  = implode(',', array_fill(0, count($ids), '?'));
    foreach (DB::fetchAll(
        "SELECT lesson_id, max_watched_seconds, is_completed
         FROM lesson_progress WHERE staff_id = ? AND lesson_id IN ($ph)",
        array_merge([$staffId], $ids)
    ) as $r) $sidebarProg[$r['lesson_id']] = $r;
}
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($lesson['title']) ?> — SRTET Learning</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
    /* ══════════════════════════════════════════════
       PLAYER PAGE — full-viewport layout
       ══════════════════════════════════════════════ */
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    body.pl-body {
        background: #0f172a;
        color: #e2e8f0;
        font-family: 'Segoe UI', Tahoma, sans-serif;
        height: 100vh;
        overflow: hidden;
        display: flex;
        flex-direction: column;
    }

    /* ── Top bar ─────────────────────────────────── */
    .pl-topbar {
        height: 52px;
        background: #1e293b;
        border-bottom: 1px solid #334155;
        display: flex;
        align-items: center;
        padding: 0 16px;
        gap: 12px;
        flex-shrink: 0;
        z-index: 20;
    }
    .pl-back {
        display: flex; align-items: center; gap: 6px;
        color: #cbd5e1; text-decoration: none;
        font-size: .88rem; font-weight: 500;
        padding: 6px 12px; border-radius: 6px;
        transition: background .15s, color .15s;
        white-space: nowrap;
    }
    .pl-back:hover { background: rgba(255,255,255,.1); color: #fff; }
    .pl-back svg { flex-shrink: 0; }

    .pl-topbar-title {
        flex: 1;
        font-size: .9rem; font-weight: 600; color: #f1f5f9;
        text-align: center;
        overflow: hidden; white-space: nowrap; text-overflow: ellipsis;
    }
    .pl-close {
        width: 36px; height: 36px; border-radius: 6px;
        display: flex; align-items: center; justify-content: center;
        color: #94a3b8; text-decoration: none; font-size: 1.1rem;
        transition: background .15s, color .15s;
    }
    .pl-close:hover { background: rgba(255,255,255,.1); color: #fff; }

    /* ── Body layout ─────────────────────────────── */
    .pl-layout {
        flex: 1;
        display: flex;
        overflow: hidden;
        min-height: 0;
    }

    /* ── Video area ──────────────────────────────── */
    .pl-main {
        flex: 1;
        display: flex;
        flex-direction: column;
        overflow: hidden;
        min-width: 0;
        background: #000;
    }
    .pl-video-wrap {
        flex: 1;
        position: relative;
        background: #000;
        display: flex;
        align-items: center;
        justify-content: center;
        overflow: hidden;
        min-height: 0;
    }
    #videoPlayer {
        width: 100%;
        height: 100%;
        max-height: 100%;
        object-fit: contain;
        display: block;
    }

    /* Seek warning — unchanged behaviour */
    .seek-warning {
        position: absolute; top: 50%; left: 50%;
        transform: translate(-50%, -50%);
        background: rgba(220,38,38,.95);
        color: #fff;
        padding: 14px 32px;
        border-radius: 10px;
        font-size: 1rem; font-weight: 700;
        box-shadow: 0 8px 32px rgba(0,0,0,.6);
        opacity: 0; pointer-events: none;
        transition: opacity .25s;
        z-index: 50; white-space: nowrap;
    }
    .seek-warning.show { opacity: 1; }

    /* ── Bottom info + nav ───────────────────────── */
    .pl-bottom {
        flex-shrink: 0;
        background: #1e293b;
        border-top: 1px solid #334155;
    }
    .pl-info-row {
        display: flex; align-items: center; gap: 8px;
        padding: 8px 16px;
        border-bottom: 1px solid #334155;
        flex-wrap: wrap;
    }
    .pl-chip {
        display: flex; align-items: center; gap: 5px;
        background: #0f172a;
        padding: 4px 12px; border-radius: 20px;
        font-size: .78rem;
    }
    .pl-chip-lbl { color: #64748b; }
    .pl-chip-val { color: #e2e8f0; font-weight: 600; }
    #statusText  { font-weight: 700; }
    .pl-prog-badge {
        margin-left: auto;
        background: rgba(16,185,129,.15);
        border: 1px solid rgba(16,185,129,.3);
        color: #34d399;
        padding: 3px 14px; border-radius: 20px;
        font-size: .8rem; font-weight: 700;
    }

    /* Prev/Next nav */
    .pl-nav-row { display: flex; }
    .pl-nav-btn {
        flex: 1; padding: 11px 20px;
        text-align: center; text-decoration: none;
        font-size: .88rem; font-weight: 600;
        transition: background .15s, color .15s;
        display: block; cursor: pointer;
    }
    .pl-nav-prev { color: #94a3b8; border-right: 1px solid #334155; }
    .pl-nav-prev:hover { background: #334155; color: #f1f5f9; }
    .pl-nav-next { color: #a78bfa; }
    .pl-nav-next:hover { background: #334155; color: #c4b5fd; }
    .pl-nav-dis  { color: #475569; border-right: 1px solid #334155; cursor: not-allowed; }

    /* ── Sidebar ─────────────────────────────────── */
    .pl-sidebar {
        width: 340px;
        flex-shrink: 0;
        background: #fff;
        display: flex;
        flex-direction: column;
        border-left: 1px solid #e2e8f0;
        overflow: hidden;
    }

    /* Tab row */
    .pl-tabs {
        display: flex;
        border-bottom: 2px solid #f1f5f9;
        flex-shrink: 0;
        background: #fff;
    }
    .pl-tab {
        flex: 1; border: none; background: transparent;
        padding: 14px 0; cursor: pointer;
        display: flex; align-items: center; justify-content: center;
        color: #94a3b8;
        border-bottom: 2px solid transparent;
        margin-bottom: -2px;
        transition: color .15s;
        gap: 5px; font-size: .8rem; font-weight: 600;
    }
    .pl-tab.active { color: #16a34a; border-bottom-color: #16a34a; }
    .pl-tab:hover:not(.active) { color: #475569; }

    /* Course title banner */
    .pl-sidebar-title {
        background: #15803d;
        color: #fff;
        padding: 12px 16px;
        font-size: .9rem; font-weight: 700;
        line-height: 1.45;
        flex-shrink: 0;
    }

    /* Lesson list */
    .pl-lesson-list {
        flex: 1;
        overflow-y: auto;
        overscroll-behavior: contain;
    }
    .pl-lesson-list::-webkit-scrollbar { width: 4px; }
    .pl-lesson-list::-webkit-scrollbar-track { background: #f8fafc; }
    .pl-lesson-list::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 4px; }

    .pl-li {
        display: flex; align-items: flex-start; gap: 10px;
        padding: 11px 14px;
        text-decoration: none; color: #1e293b;
        border-bottom: 1px solid #f1f5f9;
        transition: background .12s;
        position: relative;
    }
    .pl-li:hover { background: #f8fafc; }
    .pl-li.current {
        background: #f0fdf4;
        border-left: 3px solid #16a34a;
        padding-left: 11px;
    }

    /* Status circle */
    .pl-li-icon { flex-shrink: 0; margin-top: 1px; }

    /* Lesson text */
    .pl-li-body { flex: 1; min-width: 0; }
    .pl-li-title {
        font-size: .88rem; font-weight: 500; color: #1e293b;
        line-height: 1.4;
    }
    .pl-li.current .pl-li-title { color: #15803d; font-weight: 700; }
    .pl-li-dur {
        display: flex; align-items: center; gap: 4px;
        font-size: .75rem; color: #94a3b8; margin-top: 4px;
    }

    /* ── Responsive ──────────────────────────────── */
    @media (max-width: 900px) {
        .pl-sidebar { width: 280px; }
    }
    @media (max-width: 680px) {
        .pl-layout  { flex-direction: column; }
        .pl-main    { min-height: 0; flex: 0 0 52vw; }
        .pl-sidebar { width: 100%; flex: 1; border-left: none; border-top: 1px solid #e2e8f0; }
        .pl-topbar-title { display: none; }
    }

    /* ── Tab panels ──────────────────────────────── */
    .pl-tab-panel { display: flex; flex-direction: column; flex: 1; overflow: hidden; }
    #tab-lessons  { overflow: hidden; }
    #tab-note     { overflow: hidden; }
    .pl-tab-panel .pl-lesson-list { flex: 1; }

    /* ── Note panel ──────────────────────────────── */
    .pl-note-wrap {
        display: flex; flex-direction: column; height: 100%;
        padding: 12px;
    }
    .pl-note-header {
        display: flex; justify-content: space-between; align-items: center;
        font-size: .78rem; font-weight: 600; color: #334155;
        margin-bottom: 8px;
    }
    .pl-note-saved { font-size: .72rem; color: #10b981; }
    .pl-note-textarea {
        flex: 1; width: 100%; resize: none;
        border: 1.5px solid #e2e8f0; border-radius: 8px;
        padding: 10px 12px; font-size: .85rem; color: #1e293b;
        font-family: 'Segoe UI', sans-serif; line-height: 1.6;
        outline: none; transition: border-color .2s;
        min-height: 200px;
    }
    .pl-note-textarea:focus { border-color: #7c3aed; }
    .pl-note-actions {
        display: flex; justify-content: space-between; align-items: center;
        margin-top: 8px;
    }
    .pl-note-hint { font-size: .72rem; color: #94a3b8; }
    .pl-note-btn {
        background: linear-gradient(135deg, #7c3aed, #a855f7);
        color: #fff; border: none; padding: 7px 16px;
        border-radius: 7px; font-size: .82rem; font-weight: 700;
        cursor: pointer; transition: opacity .15s;
    }
    .pl-note-btn:hover { opacity: .85; }
    </style>
</head>
<body class="pl-body">

<!-- ── Top bar ──────────────────────────────────────── -->
<header class="pl-topbar">
    <a href="index.php" class="pl-back">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="15 18 9 12 15 6"/></svg>
        กลับหน้าหลัก
    </a>
    <span class="pl-topbar-title"><?= htmlspecialchars($lesson['title']) ?></span>
    <!-- User dropdown in player -->
    <div class="hdr-dropdown-wrap" style="position:relative;">
        <button class="hdr-user-btn" id="userMenuBtn" style="background:rgba(255,255,255,.1);border:none;color:#cbd5e1;cursor:pointer;display:flex;align-items:center;gap:6px;padding:6px 12px;border-radius:7px;">
            <span style="background:linear-gradient(135deg,#7c3aed,#a855f7);border-radius:50%;width:26px;height:26px;display:flex;align-items:center;justify-content:center;font-size:.8rem;font-weight:800;color:#fff;flex-shrink:0;"><?= mb_substr($currentUser['staff_name'], 0, 1) ?></span>
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"/></svg>
        </button>
        <div class="hdr-dropdown" id="userMenu" style="right:0;left:auto;min-width:200px;">
            <div class="hdr-dd-info">
                <div class="hdr-dd-name"><?= htmlspecialchars($currentUser['staff_name']) ?></div>
                <div class="hdr-dd-role"><?= htmlspecialchars($currentUser['id_sec']) ?></div>
            </div>
            <div class="hdr-dd-divider"></div>
            <a href="index.php" class="hdr-dd-item"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/></svg>หน้าหลัก</a>
            <a href="my_progress.php" class="hdr-dd-item"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>สถิติการเรียน</a>
            <?php if (isCEO()): ?>
            <div class="hdr-dd-divider"></div>
            <a href="admin.php" class="hdr-dd-item"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"/></svg>จัดการคอร์ส</a>
            <a href="dashboard.php" class="hdr-dd-item"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/></svg>Dashboard</a>
            <?php endif; ?>
            <div class="hdr-dd-divider"></div>
            <a href="logout.php" class="hdr-dd-item hdr-dd-logout"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/></svg>ออกจากระบบ</a>
        </div>
    </div>
</header>

<!-- ── Main layout ──────────────────────────────────── -->
<div class="pl-layout">

    <!-- Video + info ──────────────────────────────── -->
    <div class="pl-main">
        <div class="pl-video-wrap">
            <video id="videoPlayer" controls controlsList="nodownload">
                <source src="stream.php?lesson=<?= $lessonId ?>" type="video/mp4">
                เบราว์เซอร์ของคุณไม่รองรับการเล่นวิดีโอ
            </video>
            <div id="seekWarning" class="seek-warning">
                ⚠️ คุณยังดูไม่ถึงตรงนี้ กรุณาดูตามลำดับ
            </div>
        </div>

        <div class="pl-bottom">
            <!-- Info chips -->
            <div class="pl-info-row">
                <div class="pl-chip">
                    <span class="pl-chip-lbl">ตำแหน่ง</span>
                    <span class="pl-chip-val" id="currentTime">00:00</span>
                </div>
                <div class="pl-chip">
                    <span class="pl-chip-lbl">สูงสุด</span>
                    <span class="pl-chip-val" id="maxWatchedTime">00:00</span>
                </div>
                <div class="pl-chip">
                    <span class="pl-chip-lbl">สถานะ</span>
                    <span class="pl-chip-val" id="statusText">กำลังโหลด...</span>
                </div>
                <div class="pl-prog-badge">
                    <span id="progressText">ความคืบหน้า: 0%</span>
                </div>
            </div>
            <!-- Prev / Next -->
            <div class="pl-nav-row">
                <?php if ($prevLesson): ?>
                    <a href="player.php?lesson=<?= $prevLesson['id'] ?>" class="pl-nav-btn pl-nav-prev">← บทก่อนหน้า</a>
                <?php else: ?>
                    <span class="pl-nav-btn pl-nav-dis">← บทก่อนหน้า</span>
                <?php endif; ?>
                <?php if ($nextLesson): ?>
                    <a href="player.php?lesson=<?= $nextLesson['id'] ?>" class="pl-nav-btn pl-nav-next">บทถัดไป →</a>
                <?php else: ?>
                    <span class="pl-nav-btn pl-nav-dis">บทถัดไป →</span>
                <?php endif; ?>
            </div>
        </div>
    </div>

    <!-- Sidebar ────────────────────────────────────── -->
    <aside class="pl-sidebar">
        <!-- Tabs -->
        <div class="pl-tabs">
            <button class="pl-tab active" data-tab="lessons">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="3" rx="1"/><rect x="3" y="10.5" width="18" height="3" rx="1"/><rect x="3" y="17" width="18" height="3" rx="1"/></svg>
                บทเรียน
            </button>
            <button class="pl-tab" data-tab="note">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/></svg>
                Note
            </button>
        </div>

        <!-- Course title -->
        <div class="pl-sidebar-title">
            <?= htmlspecialchars($lesson['course_title'] ?? 'รายการบทเรียน') ?>
        </div>

        <!-- Tab: บทเรียน -->
        <div class="pl-tab-panel" id="tab-lessons">
            <div class="pl-lesson-list">
                <?php foreach ($sidebarLessons as $idx => $sl):
                    $sp          = $sidebarProg[$sl['id']] ?? null;
                    $spDone      = $sp && $sp['is_completed'];
                    $spProgress  = $sp && !$sp['is_completed'] && (int)$sp['max_watched_seconds'] > 0;
                    $isCurrent   = ($sl['id'] == $lessonId);
                ?>
                <a href="player.php?lesson=<?= $sl['id'] ?>" class="pl-li <?= $isCurrent ? 'current' : '' ?>">
                    <div class="pl-li-icon">
                        <?php if ($spDone): ?>
                            <svg width="22" height="22" viewBox="0 0 22 22"><circle cx="11" cy="11" r="10" fill="#15803d"/><polyline points="6 11 10 15 16 8" stroke="#fff" stroke-width="2" fill="none" stroke-linecap="round" stroke-linejoin="round"/></svg>
                        <?php elseif ($spProgress): ?>
                            <svg width="22" height="22" viewBox="0 0 22 22"><circle cx="11" cy="11" r="10" fill="#dcfce7"/><path d="M11,1 A10,10 0 0,0 11,21 L11,11 Z" fill="#15803d"/><circle cx="11" cy="11" r="10" fill="none" stroke="#15803d" stroke-width="1.5"/></svg>
                        <?php else: ?>
                            <svg width="22" height="22" viewBox="0 0 22 22"><circle cx="11" cy="11" r="10" fill="none" stroke="#d1d5db" stroke-width="1.5"/></svg>
                        <?php endif; ?>
                    </div>
                    <div class="pl-li-body">
                        <div class="pl-li-title"><?= ($idx + 1) . '. ' . htmlspecialchars($sl['title']) ?></div>
                        <div class="pl-li-dur">
                            <svg width="11" height="11" viewBox="0 0 24 24" fill="currentColor"><polygon points="5 3 19 12 5 21 5 3"/></svg>
                            <?= gmdate($sl['duration'] >= 3600 ? 'H:i:s' : 'i:s', $sl['duration']) ?>
                        </div>
                    </div>
                </a>
                <?php endforeach; ?>
            </div>
        </div>

        <!-- Tab: Note -->
        <div class="pl-tab-panel" id="tab-note" style="display:none;flex:1;display:none;flex-direction:column;">
            <div class="pl-note-wrap">
                <div class="pl-note-header">
                    <span>📝 บันทึกส่วนตัว — <?= htmlspecialchars(mb_substr($lesson['title'], 0, 30)) ?></span>
                    <span class="pl-note-saved" id="noteSaved"></span>
                </div>
                <textarea id="noteContent" class="pl-note-textarea"
                    placeholder="พิมพ์บันทึกของคุณที่นี่..."></textarea>
                <div class="pl-note-actions">
                    <span class="pl-note-hint">บันทึกอัตโนมัติทุก 3 วินาที</span>
                    <button id="noteSaveBtn" class="pl-note-btn">💾 บันทึก</button>
                </div>
            </div>
        </div>

    </aside>

</div><!-- .pl-layout -->

<script>
    // ══════════════════════════════════════════════
    //  JS LOGIC — UNCHANGED
    // ══════════════════════════════════════════════
    const LESSON_ID  = <?= $lessonId ?>;
    const DURATION   = <?= (int)$lesson['duration'] ?>;
    const SAVE_INTERVAL = 3000;

    let video = document.getElementById('videoPlayer');
    let maxWatchedSeconds  = <?= $initialMaxWatched ?>;
    let lastPositionSeconds = <?= $initialLastPosition ?>;
    let isCompleted = <?= $initialIsCompleted ? 'true' : 'false' ?>;
    let saveTimer   = null;
    let lastSavedPosition = 0;
    let isSaving  = false;
    let isSeeking = false;

    async function saveProgress() {
        if (isSaving) return;
        const currentPos = Math.floor(video.currentTime);
        if (Math.abs(currentPos - lastSavedPosition) < 1) return;
        isSaving = true;
        try {
            const res = await fetch('api.php?action=progress', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    lessonId: LESSON_ID,
                    lastPosition: currentPos,
                    maxWatched: maxWatchedSeconds,
                    isCompleted: isCompleted
                })
            });
            const result = await res.json();
            if (result.success) lastSavedPosition = currentPos;
        } catch (e) {
            console.error('Error saving progress:', e);
        } finally {
            isSaving = false;
        }
    }

    function updateUI() {
        const pct = DURATION > 0 ? Math.round((maxWatchedSeconds / DURATION) * 100) : 0;
        document.getElementById('progressText').textContent = `ความคืบหน้า: ${pct}%`;
        document.getElementById('maxWatchedTime').textContent = formatTime(maxWatchedSeconds);
        if (isCompleted) {
            document.getElementById('statusText').textContent = '✓ ดูครบแล้ว - ปลดล็อกทั้งหมด';
            document.getElementById('statusText').style.color = '#10b981';
        } else {
            document.getElementById('statusText').textContent = maxWatchedSeconds > 0
                ? `🔒 สามารถดูได้ถึง ${formatTime(maxWatchedSeconds)}`
                : '🔒 ยังไม่สามารถข้ามได้ - ต้องดูตามลำดับ';
            document.getElementById('statusText').style.color = '#f59e0b';
        }
    }

    function showSeekWarning() {
        const w = document.getElementById('seekWarning');
        w.classList.add('show');
        setTimeout(() => w.classList.remove('show'), 3000);
    }

    function formatTime(s) {
        const m = Math.floor(s / 60);
        return `${String(m).padStart(2,'0')}:${String(Math.floor(s % 60)).padStart(2,'0')}`;
    }

    video.addEventListener('loadedmetadata', function() {
        updateUI();
        document.getElementById('statusText').textContent = 'พร้อมเล่น';
        if (lastPositionSeconds > 0 && lastPositionSeconds < DURATION - 5) {
            isSeeking = true;
            video.currentTime = lastPositionSeconds;
            setTimeout(() => { isSeeking = false; }, 100);
        }
    });

    video.addEventListener('play', function() {
        const currentPos = Math.floor(video.currentTime);
        if (!isCompleted && currentPos > maxWatchedSeconds) {
            isSeeking = true;
            video.pause();
            video.currentTime = maxWatchedSeconds;
            setTimeout(() => {
                isSeeking = false;
                video.play();
                showSeekWarning();
            }, 100);
        }
    });

    video.addEventListener('timeupdate', function() {
        const currentTime = Math.floor(video.currentTime);
        document.getElementById('currentTime').textContent = formatTime(currentTime);
        if (!isCompleted && !isSeeking && currentTime > maxWatchedSeconds + 1) {
            isSeeking = true;
            video.currentTime = maxWatchedSeconds;
            video.pause();
            setTimeout(() => { isSeeking = false; showSeekWarning(); }, 100);
            return;
        }
        if (currentTime > maxWatchedSeconds && currentTime <= maxWatchedSeconds + 2) {
            maxWatchedSeconds = currentTime;
            updateUI();
        }
        if (!isCompleted && currentTime >= DURATION - 2) {
            isCompleted = true;
            maxWatchedSeconds = DURATION;
            updateUI();
            saveProgress();
        }
        lastPositionSeconds = currentTime;
        if (saveTimer) clearTimeout(saveTimer);
        saveTimer = setTimeout(saveProgress, SAVE_INTERVAL);
    });

    video.addEventListener('seeking', function() {
        if (isSeeking) return;
        const seekTo = Math.floor(video.currentTime);
        if (isCompleted) return;
        if (seekTo > maxWatchedSeconds) {
            isSeeking = true;
            video.currentTime = maxWatchedSeconds;
            setTimeout(() => { isSeeking = false; }, 100);
            showSeekWarning();
        }
    });

    video.addEventListener('seeked', function() {
        if (isSeeking) return;
        const currentPos = Math.floor(video.currentTime);
        if (!isCompleted && currentPos > maxWatchedSeconds) {
            isSeeking = true;
            video.currentTime = maxWatchedSeconds;
            setTimeout(() => { isSeeking = false; }, 100);
            showSeekWarning();
        }
    });

    video.addEventListener('pause', saveProgress);

    window.addEventListener('beforeunload', function() {
        navigator.sendBeacon('api.php?action=progress', JSON.stringify({
            lessonId: LESSON_ID,
            lastPosition: Math.floor(video.currentTime),
            maxWatched: maxWatchedSeconds,
            isCompleted: isCompleted
        }));
    });

    setInterval(() => {
        if (!video.paused && !isSaving) saveProgress();
    }, 10000);

    // ── Tab switching ────────────────────────────────
    document.querySelectorAll('.pl-tab').forEach(tab => {
        tab.addEventListener('click', () => {
            document.querySelectorAll('.pl-tab').forEach(t => t.classList.remove('active'));
            document.querySelectorAll('.pl-tab-panel').forEach(p => p.style.display = 'none');
            tab.classList.add('active');
            const panelId = 'tab-' + tab.dataset.tab;
            const panel = document.getElementById(panelId);
            if (panel) panel.style.display = 'flex';
            if (tab.dataset.tab === 'note') loadNote();
        });
    });

    // ── Note: load & save ────────────────────────────
    const NOTE_LESSON_ID = <?= $lessonId ?>;
    const noteTextarea   = document.getElementById('noteContent');
    const noteSavedEl    = document.getElementById('noteSaved');
    let noteTimer = null;
    let noteLoaded = false;

    async function loadNote() {
        if (noteLoaded) return;
        try {
            const r = await fetch('api.php?action=get_note&lesson=' + NOTE_LESSON_ID);
            const d = await r.json();
            if (d.success) noteTextarea.value = d.content || '';
            noteLoaded = true;
        } catch(e) { console.error('Note load error', e); }
    }

    async function saveNote() {
        const content = noteTextarea.value;
        try {
            const r = await fetch('api.php?action=save_note', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ lessonId: NOTE_LESSON_ID, content })
            });
            const d = await r.json();
            if (d.success) {
                noteSavedEl.textContent = '✓ บันทึกแล้ว ' + new Date().toLocaleTimeString('th-TH');
                setTimeout(() => noteSavedEl.textContent = '', 3000);
            }
        } catch(e) { console.error('Note save error', e); }
    }

    noteTextarea.addEventListener('input', () => {
        if (noteTimer) clearTimeout(noteTimer);
        noteTimer = setTimeout(saveNote, 3000);
    });

    document.getElementById('noteSaveBtn').addEventListener('click', () => {
        if (noteTimer) clearTimeout(noteTimer);
        saveNote();
    });

    // ── Dropdown ─────────────────────────────────────
    const userMenuBtn = document.getElementById('userMenuBtn');
    const userMenu    = document.getElementById('userMenu');
    userMenuBtn.addEventListener('click', e => { e.stopPropagation(); userMenu.classList.toggle('open'); });
    document.addEventListener('click', () => userMenu.classList.remove('open'));
</script>
</body>
</html>