<?php
require_once __DIR__ . '/auth.php';
requireLogin();
$currentUser = currentUser();
require_once __DIR__ . '/db.php';
require_once __DIR__ . '/session.php';

$staffId = $currentUser['staff_id'];

// ดึงคอร์สทั้งหมด พร้อม progress
$courses = DB::fetchAll("SELECT * FROM courses WHERE is_active = 1 ORDER BY sort_order ASC, id ASC");

$statsTotalLessons  = 0;
$statsDone          = 0;
$statsTotalSec      = 0;

foreach ($courses as &$c) {
    $c['lessons'] = DB::fetchAll(
        "SELECT * FROM lessons WHERE course_id = ? AND is_active = 1 ORDER BY sort_order ASC, id ASC",
        [$c['id']]
    );
    $c['total']          = count($c['lessons']);
    $c['completed']      = 0;
    $c['in_progress']    = 0;
    $c['total_duration'] = 0;
    $c['watched_sec']    = 0;
    $c['lesson_detail']  = [];

    $lessonIds = array_column($c['lessons'], 'id');
    $progMap   = [];
    if ($lessonIds) {
        $ph  = implode(',', array_fill(0, count($lessonIds), '?'));
        foreach (DB::fetchAll(
            "SELECT lesson_id, last_position_seconds, max_watched_seconds, is_completed, completed_at
             FROM lesson_progress WHERE staff_id = ? AND lesson_id IN ($ph)",
            array_merge([$staffId], $lessonIds)
        ) as $pr) $progMap[$pr['lesson_id']] = $pr;
    }

    foreach ($c['lessons'] as $l) {
        $c['total_duration'] += (int)$l['duration'];
        $pr = $progMap[$l['id']] ?? null;
        $maxW = $pr ? (int)$pr['max_watched_seconds'] : 0;
        $pct  = $l['duration'] > 0 ? min(100, round($maxW / $l['duration'] * 100)) : 0;
        $c['watched_sec'] += $maxW;
        if ($pr && $pr['is_completed']) $c['completed']++;
        elseif ($pct > 0) $c['in_progress']++;
        $c['lesson_detail'][] = array_merge($l, [
            'pct'          => $pct,
            'is_completed' => $pr ? (bool)$pr['is_completed'] : false,
            'completed_at' => $pr['completed_at'] ?? null,
        ]);
    }

    $c['progress_pct'] = $c['total'] > 0 ? round($c['completed'] / $c['total'] * 100) : 0;
    $statsTotalLessons += $c['total'];
    $statsDone         += $c['completed'];
    $statsTotalSec     += $c['watched_sec'];
}
unset($c);

// แยกคอร์สที่มี progress กับยังไม่เริ่ม
$coursesStarted  = array_filter($courses, fn($c) => $c['progress_pct'] > 0 || $c['in_progress'] > 0);
$coursesNotStart = array_filter($courses, fn($c) => $c['progress_pct'] === 0 && $c['in_progress'] === 0);
$overallPct      = $statsTotalLessons > 0 ? round($statsDone / $statsTotalLessons * 100) : 0;
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>สถิติการเรียนของฉัน — SRTET</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
    .mp-wrap { max-width: 900px; margin: 0 auto; padding: 28px 20px 60px; }

    /* Header summary */
    .mp-hero {
        background: linear-gradient(135deg, #1e293b, #0f172a);
        border-radius: 18px;
        padding: 28px 28px 24px;
        margin-bottom: 28px;
        display: flex; gap: 24px; flex-wrap: wrap; align-items: center;
    }
    .mp-hero-avatar {
        width: 64px; height: 64px; border-radius: 50%;
        background: linear-gradient(135deg, #7c3aed, #a855f7);
        display: flex; align-items: center; justify-content: center;
        font-size: 1.8rem; color: #fff; font-weight: 800; flex-shrink: 0;
    }
    .mp-hero-info { flex: 1; min-width: 0; }
    .mp-hero-name { font-size: 1.2rem; font-weight: 800; color: #f1f5f9; margin-bottom: 2px; }
    .mp-hero-role { font-size: .82rem; color: #64748b; }
    .mp-hero-stats { display: flex; gap: 20px; flex-wrap: wrap; margin-top: 16px; }
    .mp-hs { text-align: center; }
    .mp-hs-num { font-size: 1.6rem; font-weight: 800; color: #a78bfa; }
    .mp-hs-num.green { color: #34d399; }
    .mp-hs-lbl { font-size: .72rem; color: #64748b; }
    .mp-overall-bar { height: 8px; background: #334155; border-radius: 10px; overflow: hidden; margin-top: 16px; }
    .mp-overall-fill { height: 100%; background: linear-gradient(90deg, #7c3aed, #a855f7); border-radius: 10px; transition: width .5s; }

    /* Section headings */
    .mp-section { margin-bottom: 28px; }
    .mp-section-title {
        font-size: 1rem; font-weight: 700; color: #fff;
        margin-bottom: 14px; display: flex; align-items: center; gap: 8px;
    }
    .mp-section-badge {
        background: rgba(255,255,255,.12); border-radius: 12px;
        padding: 2px 10px; font-size: .75rem; color: #94a3b8;
    }

    /* Course progress card */
    .mp-course-card {
        background: #fff; border-radius: 14px;
        box-shadow: 0 2px 12px rgba(0,0,0,.1);
        margin-bottom: 16px; overflow: hidden;
    }
    .mp-cc-header {
        display: flex; align-items: center; gap: 14px;
        padding: 16px 20px; cursor: pointer;
        transition: background .12s;
    }
    .mp-cc-header:hover { background: #f8fafc; }
    .mp-cc-icon {
        width: 44px; height: 44px; border-radius: 10px; flex-shrink: 0;
        display: flex; align-items: center; justify-content: center;
    }
    .mp-cc-icon.done { background: linear-gradient(135deg, #059669, #10b981); color: #fff; }
    .mp-cc-icon.prog { background: linear-gradient(135deg, #7c3aed, #a855f7); color: #fff; }
    .mp-cc-body { flex: 1; min-width: 0; }
    .mp-cc-title { font-size: .95rem; font-weight: 700; color: #1e293b; }
    .mp-cc-meta  { font-size: .78rem; color: #94a3b8; margin-top: 2px; }
    .mp-cc-pct   { font-size: 1rem; font-weight: 800; color: #7c3aed; flex-shrink: 0; }
    .mp-cc-pct.done { color: #059669; }
    .mp-cc-bar   { height: 5px; background: #e2e8f0; }
    .mp-cc-bar-fill { height: 100%; transition: width .4s; background: linear-gradient(90deg, #7c3aed, #a855f7); }
    .mp-cc-bar-fill.done { background: linear-gradient(90deg, #059669, #10b981); }
    .mp-cc-toggle { font-size: .8rem; color: #94a3b8; flex-shrink: 0; }

    /* Lesson detail rows */
    .mp-cc-lessons { border-top: 1px solid #f1f5f9; display: none; }
    .mp-cc-lessons.open { display: block; }
    .mp-li {
        display: flex; align-items: center; gap: 10px;
        padding: 10px 20px; border-bottom: 1px solid #f8fafc;
        font-size: .84rem;
    }
    .mp-li:last-child { border-bottom: none; }
    .mp-li-num { color: #94a3b8; width: 22px; flex-shrink: 0; font-size: .75rem; }
    .mp-li-title { flex: 1; color: #334155; }
    .mp-li-pct {
        font-size: .73rem; font-weight: 700; padding: 2px 8px; border-radius: 10px;
    }
    .mp-li-pct.done { background: #d1fae5; color: #065f46; }
    .mp-li-pct.prog { background: #fef3c7; color: #92400e; }
    .mp-li-pct.new  { background: #f1f5f9; color: #94a3b8; }

    /* Not started */
    .mp-ns-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 12px; }
    .mp-ns-card {
        background: rgba(255,255,255,.06); border: 1px solid rgba(255,255,255,.1);
        border-radius: 12px; padding: 16px;
        display: flex; align-items: center; gap: 12px;
    }
    .mp-ns-icon {
        width: 40px; height: 40px; border-radius: 9px; flex-shrink: 0;
        background: rgba(255,255,255,.08);
        display: flex; align-items: center; justify-content: center; color: #64748b;
    }
    .mp-ns-title { font-size: .88rem; font-weight: 600; color: #94a3b8; }
    .mp-ns-meta  { font-size: .75rem; color: #475569; margin-top: 2px; }
    .mp-ns-link  { margin-left: auto; flex-shrink: 0; }
    .mp-ns-link a {
        background: rgba(124,58,237,.2); color: #a78bfa;
        padding: 5px 12px; border-radius: 6px; text-decoration: none;
        font-size: .78rem; font-weight: 600; white-space: nowrap;
    }
    .mp-ns-link a:hover { background: rgba(124,58,237,.35); }
    </style>
</head>
<body>

<!-- Header -->
<header class="site-hero">
    <div class="hero-inner">
        <div class="hero-logo">🚇</div>
        <div>
            <h1 class="hero-title">SRTET e-Learning</h1>
            <p class="hero-sub">สถิติการเรียน</p>
        </div>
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
                <a href="index.php" class="hdr-dd-item">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
                    หน้าหลัก
                </a>
                <a href="my_progress.php" class="hdr-dd-item active">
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

<div class="mp-wrap">

    <!-- User hero card -->
    <div class="mp-hero">
        <div class="mp-hero-avatar"><?= mb_substr($currentUser['staff_name'], 0, 1) ?></div>
        <div class="mp-hero-info" style="flex:1;">
            <div class="mp-hero-name"><?= htmlspecialchars($currentUser['staff_name']) ?></div>
            <div class="mp-hero-role"><?= htmlspecialchars($currentUser['id_sec']) ?></div>
            <div class="mp-hero-stats">
                <div class="mp-hs"><div class="mp-hs-num"><?= count($courses) ?></div><div class="mp-hs-lbl">คอร์สทั้งหมด</div></div>
                <div class="mp-hs"><div class="mp-hs-num green"><?= $statsDone ?></div><div class="mp-hs-lbl">บทที่จบแล้ว</div></div>
                <div class="mp-hs"><div class="mp-hs-num"><?= $statsTotalLessons ?></div><div class="mp-hs-lbl">บทเรียนรวม</div></div>
                <div class="mp-hs"><div class="mp-hs-num"><?= gmdate($statsTotalSec >= 3600 ? 'H:i' : 'i:s', $statsTotalSec) ?></div><div class="mp-hs-lbl">เวลาเรียนรวม</div></div>
                <div class="mp-hs"><div class="mp-hs-num"><?= $overallPct ?>%</div><div class="mp-hs-lbl">ความคืบหน้า</div></div>
            </div>
            <div class="mp-overall-bar" style="max-width:400px;">
                <div class="mp-overall-fill" style="width:<?= $overallPct ?>%"></div>
            </div>
        </div>
    </div>

    <!-- คอร์สที่เรียนแล้ว/กำลังเรียน -->
    <?php if (!empty($coursesStarted)): ?>
    <div class="mp-section">
        <div class="mp-section-title">
            📖 คอร์สที่กำลังเรียน / เรียนจบแล้ว
            <span class="mp-section-badge"><?= count($coursesStarted) ?> คอร์ส</span>
        </div>
        <?php foreach ($coursesStarted as $c): ?>
        <div class="mp-course-card">
            <div class="mp-cc-header" onclick="toggleDetail(this)">
                <div class="mp-cc-icon <?= $c['progress_pct'] >= 100 ? 'done' : 'prog' ?>">
                    <?php if ($c['progress_pct'] >= 100): ?>
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
                    <?php else: ?>
                        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polygon points="5 3 19 12 5 21 5 3"/></svg>
                    <?php endif; ?>
                </div>
                <div class="mp-cc-body">
                    <div class="mp-cc-title"><?= htmlspecialchars($c['title']) ?></div>
                    <div class="mp-cc-meta">
                        <?= $c['completed'] ?>/<?= $c['total'] ?> บทเรียน
                        <?php if ($c['in_progress'] > 0): ?> · กำลังเรียน <?= $c['in_progress'] ?> บท<?php endif; ?>
                        · <?= gmdate($c['total_duration'] >= 3600 ? 'H:i:s' : 'i:s', $c['watched_sec']) ?> / <?= gmdate($c['total_duration'] >= 3600 ? 'H:i:s' : 'i:s', $c['total_duration']) ?>
                    </div>
                </div>
                <div class="mp-cc-pct <?= $c['progress_pct'] >= 100 ? 'done' : '' ?>"><?= $c['progress_pct'] ?>%</div>
                <div class="mp-cc-toggle">▼</div>
            </div>
            <div class="mp-cc-bar">
                <div class="mp-cc-bar-fill <?= $c['progress_pct'] >= 100 ? 'done' : '' ?>" style="width:<?= $c['progress_pct'] ?>%"></div>
            </div>
            <div class="mp-cc-lessons">
                <?php foreach ($c['lesson_detail'] as $idx => $ld): ?>
                <div class="mp-li">
                    <div class="mp-li-num"><?= $idx + 1 ?></div>
                    <div class="mp-li-title"><?= htmlspecialchars($ld['title']) ?></div>
                    <span class="mp-li-pct <?= $ld['is_completed'] ? 'done' : ($ld['pct'] > 0 ? 'prog' : 'new') ?>">
                        <?= $ld['is_completed'] ? '✓ จบ' : ($ld['pct'] > 0 ? $ld['pct'].'%' : 'ยังไม่เริ่ม') ?>
                    </span>
                </div>
                <?php endforeach; ?>
            </div>
        </div>
        <?php endforeach; ?>
    </div>
    <?php endif; ?>

    <!-- คอร์สที่ยังไม่ได้เริ่ม -->
    <?php if (!empty($coursesNotStart)): ?>
    <div class="mp-section">
        <div class="mp-section-title">
            📚 คอร์สที่ยังไม่ได้เริ่มเรียน
            <span class="mp-section-badge"><?= count($coursesNotStart) ?> คอร์ส</span>
        </div>
        <div class="mp-ns-grid">
            <?php foreach ($coursesNotStart as $c): ?>
            <div class="mp-ns-card">
                <div class="mp-ns-icon">
                    <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                </div>
                <div>
                    <div class="mp-ns-title"><?= htmlspecialchars($c['title']) ?></div>
                    <div class="mp-ns-meta">📚 <?= $c['total'] ?> บทเรียน <?php if ($c['total_duration'] > 0): ?>· ⏱️ <?= gmdate($c['total_duration'] >= 3600 ? 'H:i' : 'i:s', $c['total_duration']) ?><?php endif; ?></div>
                </div>
                <?php if ($c['first_lesson_id'] ?? null): ?>
                <div class="mp-ns-link"><a href="player.php?lesson=<?= array_column($c['lessons'], 'id')[0] ?>">เริ่มเรียน</a></div>
                <?php endif; ?>
            </div>
            <?php endforeach; ?>
        </div>
    </div>
    <?php endif; ?>

    <?php if (empty($coursesStarted) && empty($coursesNotStart)): ?>
    <div class="empty-state">
        <div class="empty-icon">📭</div>
        <p>ยังไม่มีคอร์สในระบบ</p>
        <a href="index.php" class="btn-primary">กลับหน้าหลัก</a>
    </div>
    <?php endif; ?>

</div>

<footer class="site-footer"><p>© 2026 SRTET — บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด</p></footer>

<script>
const userMenuBtn = document.getElementById('userMenuBtn');
const userMenu    = document.getElementById('userMenu');
userMenuBtn.addEventListener('click', e => { e.stopPropagation(); userMenu.classList.toggle('open'); });
document.addEventListener('click', () => userMenu.classList.remove('open'));

function toggleDetail(header) {
    const lessons = header.parentElement.querySelector('.mp-cc-lessons');
    const toggle  = header.querySelector('.mp-cc-toggle');
    lessons.classList.toggle('open');
    toggle.textContent = lessons.classList.contains('open') ? '▲' : '▼';
}
</script>
</body>
</html>
