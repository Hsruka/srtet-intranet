<?php
// player.php - หน้าเล่นวีดีโอ
// ดึงข้อมูล lesson จาก DB แทน config.php เดิม

require_once __DIR__ . '/db.php';
require_once __DIR__ . '/session.php';

$lessonId = isset($_GET['lesson']) ? intval($_GET['lesson']) : 0;

// ดึงข้อมูล lesson จาก DB (แทน VIDEOS[$lessonId] เดิม)
$lesson = DB::fetchOne(
    "SELECT l.*, c.title AS course_title 
     FROM lessons l
     LEFT JOIN courses c ON c.id = l.course_id
     WHERE l.id = ? AND l.is_active = 1 LIMIT 1",
    [$lessonId]
);

if (!$lesson) {
    header('Location: index.php');
    exit;
}

// หาบทก่อนหน้าและถัดไปในคอร์สเดียวกัน (แทน $lessonId ± 1 เดิม)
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

// ดึงความคืบหน้าจาก DB (เหมือนเดิม)
$sessionId = AnonymousSession::getSessionId();
$progress  = DB::fetchOne(
    "SELECT * FROM lesson_progress WHERE session_id = ? AND lesson_id = ? LIMIT 1",
    [$sessionId, $lessonId]
);

$initialMaxWatched    = $progress ? (int)$progress['max_watched_seconds'] : 0;
$initialLastPosition  = $progress ? (int)$progress['last_position_seconds'] : 0;
$initialIsCompleted   = $progress ? (bool)$progress['is_completed'] : false;
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($lesson['title']) ?> - SRTET Learning</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="player-page">
    <div class="player-container">
        <header class="player-header">
            <a href="index.php?course=<?= $lesson['course_id'] ?>" class="btn-back">← กลับรายการบทเรียน</a>
            <h1><?= htmlspecialchars($lesson['title']) ?></h1>
            <div class="progress-info">
                <span id="progressText">ความคืบหน้า: 0%</span>
            </div>
        </header>

        <main class="video-wrapper">
            <video id="videoPlayer" controls controlsList="nodownload">
                <source src="stream.php?lesson=<?= $lessonId ?>" type="video/mp4">
                เบราว์เซอร์ของคุณไม่รองรับการเล่นวิดีโอ
            </video>

            <div id="seekWarning" class="seek-warning">
                ⚠️ คุณยังดูไม่ถึงตรงนี้ กรุณาดูตามลำดับ
            </div>

            <div class="video-controls-info">
                <div class="info-item">
                    <strong>ตำแหน่งปัจจุบัน:</strong> <span id="currentTime">00:00</span>
                </div>
                <div class="info-item">
                    <strong>ดูไปแล้วสูงสุด:</strong> <span id="maxWatchedTime">00:00</span>
                </div>
                <div class="info-item">
                    <strong>สถานะ:</strong> <span id="statusText">กำลังโหลด...</span>
                </div>
            </div>
        </main>

        <nav class="lesson-nav">
            <?php if ($prevLesson): ?>
                <a href="player.php?lesson=<?= $prevLesson['id'] ?>" class="btn-nav btn-prev">← บทก่อนหน้า</a>
            <?php else: ?>
                <span class="btn-nav btn-disabled">← บทก่อนหน้า</span>
            <?php endif; ?>

            <?php if ($nextLesson): ?>
                <a href="player.php?lesson=<?= $nextLesson['id'] ?>" class="btn-nav btn-next">บทถัดไป →</a>
            <?php else: ?>
                <span class="btn-nav btn-disabled">บทถัดไป →</span>
            <?php endif; ?>
        </nav>
    </div>

    <script>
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

        // บันทึก progress ไป server (เหมือนเดิม)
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
                if (result.success) {
                    lastSavedPosition = currentPos;
                }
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

        // Event: loadedmetadata (เหมือนเดิม)
        video.addEventListener('loadedmetadata', function() {
            updateUI();
            document.getElementById('statusText').textContent = 'พร้อมเล่น';
            if (lastPositionSeconds > 0 && lastPositionSeconds < DURATION - 5) {
                isSeeking = true;
                video.currentTime = lastPositionSeconds;
                setTimeout(() => { isSeeking = false; }, 100);
            }
        });

        // Event: play (เหมือนเดิม)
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

        // Event: timeupdate (เหมือนเดิม - logic ตรวจสอบ progress ครบ)
        video.addEventListener('timeupdate', function() {
            const currentTime = Math.floor(video.currentTime);
            document.getElementById('currentTime').textContent = formatTime(currentTime);

            // ⚠️ CRITICAL: ป้องกันการกระโดดข้าม maxWatched
            if (!isCompleted && !isSeeking && currentTime > maxWatchedSeconds + 1) {
                isSeeking = true;
                video.currentTime = maxWatchedSeconds;
                video.pause();
                setTimeout(() => {
                    isSeeking = false;
                    showSeekWarning();
                }, 100);
                return;
            }

            // อัปเดต maxWatched เมื่อดูต่อเนื่อง
            if (currentTime > maxWatchedSeconds && currentTime <= maxWatchedSeconds + 2) {
                maxWatchedSeconds = currentTime;
                updateUI();
            }

            // ตรวจสอบดูครบ 100%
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

        // Event: seeking (เหมือนเดิม - ป้องกัน seek เกิน maxWatched)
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

        // Event: seeked (เหมือนเดิม - double check)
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
    </script>
</body>
</html>
