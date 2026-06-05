<?php
// index.php — แสดง catalog คอร์ส → คลิกแล้วไป player.php บทแรก/บทที่กำลังเรียนโดยตรง

require_once __DIR__ . '/auth.php';
requireLogin();
$currentUser = currentUser();

require_once __DIR__ . '/db.php';
require_once __DIR__ . '/session.php';

$staffId = $currentUser['staff_id'];

$courses = DB::fetchAll(
    "SELECT * FROM courses WHERE is_active = 1 ORDER BY sort_order ASC, id ASC"
);

foreach ($courses as &$c) {
    $c['lessons']        = DB::fetchAll(
        "SELECT id, duration FROM lessons WHERE course_id = ? AND is_active = 1 ORDER BY sort_order ASC, id ASC",
        [$c['id']]
    );
    $c['total']          = count($c['lessons']);
    $c['completed']      = 0;
    $c['total_duration'] = array_sum(array_column($c['lessons'], 'duration'));
    $lessonIds           = array_column($c['lessons'], 'id');

    // progress ของ user นี้
    $c['first_lesson_id']      = $lessonIds[0] ?? null;
    $c['resume_lesson_id']     = null;

    if ($lessonIds) {
        $ph  = implode(',', array_fill(0, count($lessonIds), '?'));
        $prs = DB::fetchAll(
            "SELECT lesson_id, max_watched_seconds, is_completed FROM lesson_progress
             WHERE staff_id = ? AND lesson_id IN ($ph)",
            array_merge([$staffId], $lessonIds)
        );
        $progMap = [];
        foreach ($prs as $pr) {
            $progMap[$pr['lesson_id']] = $pr;
            if ($pr['is_completed']) $c['completed']++;
        }
        // หาบทที่กำลังเรียนอยู่ (ดูแล้วบางส่วนแต่ยังไม่จบ)
        foreach ($lessonIds as $lid) {
            $pr = $progMap[$lid] ?? null;
            if ($pr && !$pr['is_completed'] && (int)$pr['max_watched_seconds'] > 0) {
                $c['resume_lesson_id'] = $lid;
                break;
            }
        }
    }
    $c['progress_pct'] = $c['total'] > 0 ? round(($c['completed'] / $c['total']) * 100) : 0;
    // link ที่จะ redirect ไปเมื่อคลิก card
    $c['play_url'] = $c['resume_lesson_id']
        ? 'player.php?lesson=' . $c['resume_lesson_id']
        : ($c['first_lesson_id'] ? 'player.php?lesson=' . $c['first_lesson_id'] : '#');
}
unset($c);

$totalCourses    = count($courses);
$startedCourses  = count(array_filter($courses, fn($c) => $c['progress_pct'] > 0 && $c['progress_pct'] < 100));
$finishedCourses = count(array_filter($courses, fn($c) => $c['progress_pct'] >= 100 && $c['total'] > 0));
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SRTET e-Learning</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- ═══ HERO HEADER ═══════════════════════════════════ -->
<header class="site-hero">
    <div class="hero-inner">
        <div class="hero-logo">🚇</div>
        <div>
            <h1 class="hero-title">SRTET e-Learning</h1>
            <p class="hero-sub">ระบบการเรียนรู้ออนไลน์ บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด</p>
        </div>

        <!-- Dropdown menu -->
        <div class="hdr-dropdown-wrap">
            <button class="hdr-user-btn" id="userMenuBtn">
                <span class="hdr-avatar"><?= mb_substr($currentUser['staff_name'], 0, 1) ?></span>
                <span class="hdr-uname"><?= htmlspecialchars(mb_substr($currentUser['staff_name'], 0, 20)) ?></span>
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="6 9 12 15 18 9"/></svg>
            </button>
            <div class="hdr-dropdown" id="userMenu">
                <div class="hdr-dd-info">
                    <div class="hdr-dd-name"><?= htmlspecialchars($currentUser['staff_name']) ?></div>
                    <div class="hdr-dd-role"><?= htmlspecialchars($currentUser['id_sec']) ?></div>
                </div>
                <div class="hdr-dd-divider"></div>
                <a href="my_progress.php" class="hdr-dd-item">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
                    สถิติการเรียนของฉัน
                </a>
                <?php if (isCEO()): ?>
                <div class="hdr-dd-divider"></div>
                <a href="admin.php" class="hdr-dd-item">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"/><path d="M19.07 4.93a10 10 0 0 1 0 14.14M4.93 4.93a10 10 0 0 0 0 14.14"/></svg>
                    จัดการคอร์ส
                </a>
                <a href="dashboard.php" class="hdr-dd-item">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/></svg>
                    Dashboard Admin
                </a>
                <?php endif; ?>
                <div class="hdr-dd-divider"></div>
                <a href="logout.php" class="hdr-dd-item hdr-dd-logout">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                    ออกจากระบบ
                </a>
            </div>
        </div>
    </div>
</header>

<div class="page-wrap">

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

    <!-- Search + heading -->
    <div class="catalog-toolbar">
        <h2 class="catalog-heading">🎓 คอร์สเรียนทั้งหมด</h2>
        <div class="search-wrap">
            <svg class="search-icon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
            </svg>
            <input id="courseSearch" type="text" class="search-input" placeholder="ค้นหาคอร์ส..." autocomplete="off">
            <button id="searchClear" class="search-clear" aria-label="ล้าง">✕</button>
        </div>
    </div>

    <div id="noResults" class="empty-state" style="display:none;">
        <div class="empty-icon">🔍</div>
        <p>ไม่พบคอร์สที่ค้นหา</p>
        <button onclick="document.getElementById('courseSearch').value='';filterCourses();" class="btn-primary">ล้างการค้นหา</button>
    </div>

    <?php if (empty($courses)): ?>
        <div class="empty-state">
            <div class="empty-icon">📭</div>
            <p>ยังไม่มีคอร์สเรียน</p>
            <?php if (isCEO()): ?><a href="admin.php" class="btn-primary">+ เพิ่มคอร์สใหม่</a><?php endif; ?>
        </div>
    <?php else: ?>
        <div class="courses-grid" id="coursesGrid">
            <?php foreach ($courses as $c): ?>
                <!-- คลิก card → ไป player โดยตรง (บทที่กำลังเรียน หรือบทแรก) -->
                <a href="<?= $c['play_url'] ?>" class="course-card"
                   data-search="<?= htmlspecialchars(mb_strtolower($c['title'] . ' ' . ($c['description'] ?? '')), ENT_QUOTES) ?>">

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
                    <?php if ($c['description'] ?? ''): ?>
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
                        <span class="cc-arrow">
                            <?php if ($c['progress_pct'] >= 100): ?>ดูอีกครั้ง →
                            <?php elseif ($c['progress_pct'] > 0): ?>เรียนต่อ →
                            <?php else: ?>เริ่มเรียน →
                            <?php endif; ?>
                        </span>
                    </div>
                </a>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>

</div><!-- .page-wrap -->

<footer class="site-footer">
    <p>© 2026 SRTET — บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด</p>
</footer>

<script>
// ── Dropdown ──────────────────────────────────────────
const userMenuBtn = document.getElementById('userMenuBtn');
const userMenu    = document.getElementById('userMenu');
userMenuBtn.addEventListener('click', e => { e.stopPropagation(); userMenu.classList.toggle('open'); });
document.addEventListener('click', () => userMenu.classList.remove('open'));
userMenu.addEventListener('click', e => e.stopPropagation());

// ── ค้นหาคอร์ส ────────────────────────────────────────
function filterCourses() {
    const q = document.getElementById('courseSearch').value.trim().toLowerCase();
    const cards = document.querySelectorAll('#coursesGrid .course-card');
    const clearBtn = document.getElementById('searchClear');
    let visible = 0;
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
