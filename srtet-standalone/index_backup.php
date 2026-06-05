<?php
// index.php
// โหมด 1: ไม่มี ?course → catalog + ค้นหาคอร์ส
// โหมด 2: มี ?course=N  → บทเรียนในคอร์สนั้น

require_once __DIR__ . '/db.php';
require_once __DIR__ . '/session.php';

$courseId  = isset($_GET['course']) ? intval($_GET['course']) : 0;
$sessionId = AnonymousSession::getSessionId();

/* ── โหมด 2: รายละเอียดคอร์ส ─────────────────────────── */
if ($courseId > 0) {
    $selectedCourse = DB::fetchOne(
        "SELECT * FROM courses WHERE id = ? AND is_active = 1 LIMIT 1",
        [$courseId]
    );
    if (!$selectedCourse) { header('Location: index.php'); exit; }

    $lessons = DB::fetchAll(
        "SELECT * FROM lessons WHERE course_id = ? AND is_active = 1 ORDER BY sort_order ASC, id ASC",
        [$courseId]
    );

    $allProgress = DB::fetchAll(
        "SELECT lesson_id, last_position_seconds, max_watched_seconds, is_completed
         FROM lesson_progress WHERE session_id = ?",
        [$sessionId]
    );
    $progressByLesson = [];
    foreach ($allProgress as $p) $progressByLesson[$p['lesson_id']] = $p;

    $totalLessons = count($lessons);
    $completedCount = $totalDuration = 0;
    foreach ($lessons as $l) {
        $pr = $progressByLesson[$l['id']] ?? null;
        if ($pr && $pr['is_completed']) $completedCount++;
        $totalDuration += (int)$l['duration'];
    }
    $overallPct = $totalLessons > 0 ? round(($completedCount / $totalLessons) * 100) : 0;
}

/* ── โหมด 1: catalog ─────────────────────────────────── */
else {
    $courses = DB::fetchAll(
        "SELECT * FROM courses WHERE is_active = 1 ORDER BY sort_order ASC, id ASC"
    );
    foreach ($courses as &$c) {
        $c['lessons']        = DB::fetchAll(
            "SELECT id, duration FROM lessons WHERE course_id = ? AND is_active = 1",
            [$c['id']]
        );
        $c['total']          = count($c['lessons']);
        $c['completed']      = 0;
        $c['total_duration'] = array_sum(array_column($c['lessons'], 'duration'));
        $lessonIds           = array_column($c['lessons'], 'id');
        if ($lessonIds) {
            $ph  = implode(',', array_fill(0, count($lessonIds), '?'));
            $prs = DB::fetchAll(
                "SELECT lesson_id, is_completed FROM lesson_progress
                 WHERE session_id = ? AND lesson_id IN ($ph)",
                array_merge([$sessionId], $lessonIds)
            );
            foreach ($prs as $pr) if ($pr['is_completed']) $c['completed']++;
        }
        $c['progress_pct'] = $c['total'] > 0 ? round(($c['completed'] / $c['total']) * 100) : 0;
    }
    unset($c);
    $totalCourses    = count($courses);
    $startedCourses  = count(array_filter($courses, fn($c) => $c['progress_pct'] > 0));
    $finishedCourses = count(array_filter($courses, fn($c) => $c['progress_pct'] >= 100 && $c['total'] > 0));
}
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= $courseId > 0 ? htmlspecialchars($selectedCourse['title']) . ' — ' : '' ?>SRTET e-Learning</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- ══════════════════════════════════════════════════
     HERO HEADER
     ══════════════════════════════════════════════════ -->
<header class="site-hero">
    <div class="hero-inner">
        <div class="hero-logo">🚇</div>
        <div>
            <h1 class="hero-title">SRTET e-Learning</h1>
            <p class="hero-sub">ระบบการเรียนรู้ออนไลน์ บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด</p>
        </div>
        <a href="admin.php" class="hero-admin-btn">⚙️ จัดการ</a>
    </div>
</header>

<div class="page-wrap">

<?php if ($courseId > 0): ?>
<!-- ══════════════════════════════════════════════════
     โหมด 2 — รายละเอียดบทเรียน
     ══════════════════════════════════════════════════ -->

    <!-- Breadcrumb -->
    <nav class="breadcrumb">
        <a href="index.php">🏠 คอร์สทั้งหมด</a>
        <span>›</span>
        <span class="bc-current"><?= htmlspecialchars($selectedCourse['title']) ?></span>
    </nav>

    <!-- Course summary card -->
    <div class="cdetail-card">
        <div class="cdetail-left">
            <div class="cdetail-icon <?= $overallPct >= 100 ? 'done' : '' ?>">
                <?php if ($overallPct >= 100): ?>
                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
                <?php else: ?>
                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                <?php endif; ?>
            </div>
        </div>
        <div class="cdetail-body">
            <h2 class="cdetail-title"><?= htmlspecialchars($selectedCourse['title']) ?></h2>
            <?php if ($selectedCourse['description']): ?>
                <p class="cdetail-desc"><?= htmlspecialchars($selectedCourse['description']) ?></p>
            <?php endif; ?>
            <div class="cdetail-stats">
                <div class="cdetail-stat"><span class="stat-num"><?= $totalLessons ?></span><span class="stat-lbl">บทเรียน</span></div>
                <div class="cdetail-stat"><span class="stat-num"><?= $completedCount ?></span><span class="stat-lbl">เสร็จแล้ว</span></div>
                <div class="cdetail-stat"><span class="stat-num"><?= $totalDuration > 0 ? gmdate($totalDuration >= 3600 ? 'H:i' : 'i:s', $totalDuration) : '—' ?></span><span class="stat-lbl">ชั่วโมง</span></div>
                <div class="cdetail-stat"><span class="stat-num <?= $overallPct >= 100 ? 'clr-green' : 'clr-purple' ?>"><?= $overallPct ?>%</span><span class="stat-lbl">คืบหน้า</span></div>
            </div>
            <div class="cdetail-bar-row">
                <div class="cdetail-bar"><div class="cdetail-bar-fill <?= $overallPct >= 100 ? 'done' : '' ?>" style="width:<?= $overallPct ?>%"></div></div>
            </div>
        </div>
        <div class="cdetail-actions">
            <button id="btnClearProgress" class="btn-clear-sm">🗑️ ล้างความคืบหน้า</button>
        </div>
    </div>

    <!-- Lessons -->
    <div class="section-row">
        <h3 class="section-title">📖 รายการบทเรียน</h3>
    </div>

    <?php if (empty($lessons)): ?>
        <div class="empty-state">
            <div class="empty-icon">📭</div>
            <p>ยังไม่มีบทเรียนในคอร์สนี้</p>
            <a href="admin.php?action=add_lesson&course_id=<?= $courseId ?>" class="btn-primary">+ เพิ่มบทเรียน</a>
        </div>
    <?php else: ?>
        <div class="lessons-grid">
            <?php foreach ($lessons as $idx => $lesson):
                $pr          = $progressByLesson[$lesson['id']] ?? null;
                $maxWatched  = $pr ? (int)$pr['max_watched_seconds'] : 0;
                $isCompleted = $pr ? (bool)$pr['is_completed'] : false;
                $pct         = $lesson['duration'] > 0
                    ? min(100, round(($maxWatched / $lesson['duration']) * 100)) : 0;
            ?>
                <div class="lesson-card <?= $isCompleted ? 'is-done' : ($pct > 0 ? 'in-progress' : '') ?>">
                    <div class="lc-num"><?= $idx + 1 ?></div>
                    <div class="lesson-icon <?= $isCompleted ? 'done' : '' ?>">
                        <?php if ($isCompleted): ?>
                            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
                        <?php else: ?>
                            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polygon points="5 3 19 12 5 21 5 3"/></svg>
                        <?php endif; ?>
                    </div>
                    <div class="lesson-content">
                        <h3><?= htmlspecialchars($lesson['title']) ?></h3>
                        <div class="lesson-meta">
                            <span class="duration">⏱️ <?= gmdate('i:s', $lesson['duration']) ?> นาที</span>
                            <span class="progress-badge <?= $isCompleted ? 'completed' : ($pct > 0 ? 'in-progress' : '') ?>">
                                <?= $isCompleted ? '✓ เสร็จสิ้น' : ($pct > 0 ? $pct . '%' : 'ยังไม่เริ่ม') ?>
                            </span>
                        </div>
                        <div class="progress-bar">
                            <div class="progress-fill" style="width:<?= $pct ?>%"></div>
                        </div>
                    </div>
                    <a href="player.php?lesson=<?= $lesson['id'] ?>" class="btn-play">
                        <?= $isCompleted ? 'ดูอีกครั้ง' : ($pct > 0 ? 'เรียนต่อ' : 'เริ่มเรียน') ?>
                    </a>
                </div>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>

<?php else: ?>
<!-- ══════════════════════════════════════════════════
     โหมด 1 — Catalog
     ══════════════════════════════════════════════════ -->

    <!-- Summary bar -->
    <?php if ($totalCourses > 0): ?>
    <div class="catalog-summary">
        <div class="cs-stat"><span class="cs-num"><?= $totalCourses ?></span><span class="cs-lbl">คอร์สทั้งหมด</span></div>
        <div class="cs-divider"></div>
        <div class="cs-stat"><span class="cs-num"><?= $startedCourses ?></span><span class="cs-lbl">กำลังเรียน</span></div>
        <div class="cs-divider"></div>
        <div class="cs-stat"><span class="cs-num clr-green"><?= $finishedCourses ?></span><span class="cs-lbl">เรียนจบแล้ว</span></div>
    </div>
    <?php endif; ?>

    <!-- Search + heading row -->
    <div class="catalog-toolbar">
        <h2 class="catalog-heading">🎓 คอร์สเรียนทั้งหมด</h2>
        <div class="search-wrap">
            <svg class="search-icon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
            </svg>
            <input id="courseSearch" type="text" class="search-input"
                placeholder="ค้นหาคอร์ส..." autocomplete="off">
            <button id="searchClear" class="search-clear" aria-label="ล้างการค้นหา">✕</button>
        </div>
    </div>

    <!-- No results -->
    <div id="noResults" class="empty-state" style="display:none;">
        <div class="empty-icon">🔍</div>
        <p>ไม่พบคอร์สที่ค้นหา</p>
        <button onclick="document.getElementById('courseSearch').value=''; filterCourses();" class="btn-primary">ล้างการค้นหา</button>
    </div>

    <!-- Empty DB -->
    <?php if (empty($courses)): ?>
        <div class="empty-state">
            <div class="empty-icon">📭</div>
            <p>ยังไม่มีคอร์สเรียน</p>
            <a href="admin.php" class="btn-primary">+ เพิ่มคอร์สใหม่</a>
        </div>
    <?php else: ?>
        <div class="courses-grid" id="coursesGrid">
            <?php foreach ($courses as $c): ?>
                <a href="index.php?course=<?= $c['id'] ?>" class="course-card"
                   data-search="<?= htmlspecialchars(mb_strtolower($c['title'] . ' ' . $c['description']), ENT_QUOTES) ?>">

                    <div class="cc-top">
                        <div class="cc-icon <?= $c['progress_pct'] >= 100 && $c['total'] > 0 ? 'done' : '' ?>">
                            <?php if ($c['progress_pct'] >= 100 && $c['total'] > 0): ?>
                                <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
                            <?php else: ?>
                                <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                            <?php endif; ?>
                        </div>
                        <?php if ($c['total'] === 0): ?>
                            <span class="cc-badge empty">ยังไม่มีบทเรียน</span>
                        <?php elseif ($c['progress_pct'] >= 100): ?>
                            <span class="cc-badge done">✓ จบแล้ว</span>
                        <?php elseif ($c['progress_pct'] > 0): ?>
                            <span class="cc-badge ongoing">กำลังเรียน</span>
                        <?php else: ?>
                            <span class="cc-badge new">ใหม่</span>
                        <?php endif; ?>
                    </div>

                    <h3 class="cc-title"><?= htmlspecialchars($c['title']) ?></h3>

                    <?php if ($c['description']): ?>
                        <p class="cc-desc"><?= htmlspecialchars(mb_substr($c['description'], 0, 72)) ?><?= mb_strlen($c['description']) > 72 ? '…' : '' ?></p>
                    <?php endif; ?>

                    <div class="cc-meta">
                        <span>📚 <?= $c['total'] ?> บทเรียน</span>
                        <?php if ($c['total_duration'] > 0): ?>
                            <span>⏱️ <?= gmdate($c['total_duration'] >= 3600 ? 'H:i' : 'i:s', $c['total_duration']) ?></span>
                        <?php endif; ?>
                    </div>

                    <div class="cc-progress-row">
                        <div class="cc-bar"><div class="cc-bar-fill <?= $c['progress_pct'] >= 100 ? 'done' : '' ?>" style="width:<?= $c['progress_pct'] ?>%"></div></div>
                        <span class="cc-pct"><?= $c['progress_pct'] ?>%</span>
                    </div>

                    <div class="cc-footer">
                        <span class="cc-sub"><?= $c['completed'] ?>/<?= $c['total'] ?> บทเสร็จแล้ว</span>
                        <span class="cc-arrow">เข้าเรียน →</span>
                    </div>
                </a>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>

<?php endif; ?>
</div><!-- .page-wrap -->

<footer class="site-footer">
    <p>© 2026 SRTET — บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด</p>
</footer>

<script>
// ── ล้างความคืบหน้า ──────────────────────────────────
const btnClear = document.getElementById('btnClearProgress');
if (btnClear) {
    btnClear.addEventListener('click', async () => {
        if (!confirm('ล้างความคืบหน้าทั้งหมดใช่หรือไม่?')) return;
        try {
            const r = await fetch('api.php?action=clear_progress', { method: 'POST' });
            const d = await r.json();
            if (d.success) { alert('ล้างเรียบร้อยแล้ว'); location.reload(); }
            else alert('เกิดข้อผิดพลาด: ' + (d.error || 'Unknown'));
        } catch { alert('เกิดข้อผิดพลาดในการเชื่อมต่อ'); }
    });
}

// ── ค้นหาคอร์ส (client-side) ─────────────────────────
function filterCourses() {
    const q       = document.getElementById('courseSearch').value.trim().toLowerCase();
    const cards   = document.querySelectorAll('#coursesGrid .course-card');
    const clearBtn = document.getElementById('searchClear');
    let visible   = 0;

    cards.forEach(card => {
        const match = !q || card.dataset.search.includes(q);
        card.style.display = match ? '' : 'none';
        if (match) visible++;
    });

    const noRes = document.getElementById('noResults');
    if (noRes) noRes.style.display = (q && visible === 0) ? 'flex' : 'none';
    if (clearBtn) clearBtn.style.display = q ? 'flex' : 'none';
}

const searchInput = document.getElementById('courseSearch');
if (searchInput) {
    searchInput.addEventListener('input', filterCourses);
    searchInput.addEventListener('keydown', e => { if (e.key === 'Escape') { searchInput.value = ''; filterCourses(); } });
}
const clearBtn = document.getElementById('searchClear');
if (clearBtn) {
    clearBtn.style.display = 'none';
    clearBtn.addEventListener('click', () => { searchInput.value = ''; searchInput.focus(); filterCourses(); });
}
</script>
</body>
</html>