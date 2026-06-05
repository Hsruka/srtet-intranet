<?php
require_once __DIR__ . '/auth.php';
requireCEO();
$currentUser = currentUser();
require_once __DIR__ . '/db.php';
require_once __DIR__ . '/session.php';

// ── KPI ──────────────────────────────────────────────
$totalCourses   = (int)DB::fetchOne("SELECT COUNT(*) AS n FROM courses WHERE is_active=1")['n'];
$totalLessons   = (int)DB::fetchOne("SELECT COUNT(*) AS n FROM lessons WHERE is_active=1")['n'];
$totalStudents  = (int)DB::fetchOne("SELECT COUNT(DISTINCT staff_id) AS n FROM lesson_progress WHERE staff_id IS NOT NULL")['n'];
$totalCompleted = (int)DB::fetchOne("SELECT COUNT(*) AS n FROM lesson_progress WHERE is_completed=1")['n'];
$totalWatched   = (int)(DB::fetchOne("SELECT SUM(max_watched_seconds) AS s FROM lesson_progress")['s'] ?? 0);
$totalStarted   = (int)DB::fetchOne("SELECT COUNT(*) AS n FROM lesson_progress WHERE staff_id IS NOT NULL")['n'];
$overallRate    = $totalStarted > 0 ? round($totalCompleted / $totalStarted * 100) : 0;

// ── คอร์ส + progress ──────────────────────────────────
$courses = DB::fetchAll("SELECT * FROM courses WHERE is_active=1 ORDER BY sort_order ASC");
foreach ($courses as &$c) {
    $c['total_lessons'] = (int)DB::fetchOne(
        "SELECT COUNT(*) AS n FROM lessons WHERE course_id=? AND is_active=1", [$c['id']]
    )['n'];
    $c['learners'] = (int)DB::fetchOne(
        "SELECT COUNT(DISTINCT lp.staff_id) AS n FROM lesson_progress lp
         INNER JOIN lessons l ON l.id=lp.lesson_id WHERE l.course_id=? AND lp.staff_id IS NOT NULL", [$c['id']]
    )['n'];
    $c['completions'] = (int)DB::fetchOne(
        "SELECT COUNT(*) AS n FROM lesson_progress lp
         INNER JOIN lessons l ON l.id=lp.lesson_id WHERE l.course_id=? AND lp.is_completed=1", [$c['id']]
    )['n'];
    $maxPossible       = $c['total_lessons'] * max($c['learners'], 1);
    $c['rate']         = round($c['completions'] / $maxPossible * 100);
}
unset($c);

// ── บทเรียนยอดนิยม (FIX: alias lesson_title) ─────────
$topLessons = DB::fetchAll(
    "SELECT l.title AS lesson_title, c.title AS course_title,
            COUNT(DISTINCT lp.staff_id) AS learners,
            SUM(lp.is_completed) AS completions
     FROM lesson_progress lp
     INNER JOIN lessons l ON l.id=lp.lesson_id
     INNER JOIN courses c ON c.id=l.course_id
     WHERE lp.staff_id IS NOT NULL
     GROUP BY lp.lesson_id ORDER BY learners DESC LIMIT 6"
);

// ── Top learners ──────────────────────────────────────
$topLearners = DB::fetchAll(
    "SELECT staff_id,
            COUNT(DISTINCT lesson_id) AS started,
            SUM(is_completed) AS completed,
            SUM(max_watched_seconds) AS total_sec
     FROM lesson_progress WHERE staff_id IS NOT NULL
     GROUP BY staff_id ORDER BY completed DESC, started DESC LIMIT 8"
);

// ── กิจกรรมล่าสุด ─────────────────────────────────────
$recentActivity = DB::fetchAll(
    "SELECT lp.staff_id, l.title AS lesson_title, c.title AS course_title,
            lp.is_completed, lp.max_watched_seconds, lp.updated_at
     FROM lesson_progress lp
     INNER JOIN lessons l ON l.id=lp.lesson_id
     INNER JOIN courses c ON c.id=l.course_id
     WHERE lp.staff_id IS NOT NULL
     ORDER BY lp.updated_at DESC LIMIT 12"
);

// ── Progress per student (สำหรับกราฟ) ───────────────
$studentProgress = DB::fetchAll(
    "SELECT staff_id,
            SUM(is_completed) AS done,
            COUNT(*) AS total,
            SUM(max_watched_seconds) AS secs
     FROM lesson_progress WHERE staff_id IS NOT NULL
     GROUP BY staff_id ORDER BY done DESC"
);

// ── JSON สำหรับ Chart.js ─────────────────────────────
$chartCourseLabels      = json_encode(array_column($courses, 'title'));
$chartCourseLearners    = json_encode(array_column($courses, 'learners'));
$chartCourseCompletions = json_encode(array_column($courses, 'completions'));
$chartCourseRates       = json_encode(array_column($courses, 'rate'));

$chartLessonLabels = json_encode(array_map(fn($l) => mb_substr($l['lesson_title'], 0, 20), $topLessons));
$chartLessonData   = json_encode(array_column($topLessons, 'learners'));
$chartLessonDone   = json_encode(array_column($topLessons, 'completions'));

$chartStaffLabels  = json_encode(array_map(fn($s) => 'Staff '.$s['staff_id'], $studentProgress));
$chartStaffDone    = json_encode(array_column($studentProgress, 'done'));
$chartStaffTotal   = json_encode(array_column($studentProgress, 'total'));
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin — SRTET</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js"></script>
    <style>
    /* ══ Page base ═══════════════════════════════════ */
    body { background: #0f172a; color: #e2e8f0; font-family: 'Segoe UI', sans-serif; min-height: 100vh; }

    .db-wrap { max-width: 1200px; margin: 0 auto; padding: 28px 20px 60px; }

    /* ══ KPI strip ═══════════════════════════════════ */
    .db-kpi {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
        gap: 14px; margin-bottom: 28px;
    }
    .db-kpi-card {
        background: linear-gradient(135deg, #1e293b, #1a2540);
        border: 1px solid #334155;
        border-radius: 16px; padding: 20px 18px;
        text-align: center; position: relative; overflow: hidden;
        transition: transform .2s, box-shadow .2s;
    }
    .db-kpi-card:hover { transform: translateY(-3px); box-shadow: 0 8px 24px rgba(0,0,0,.3); }
    .db-kpi-card::before {
        content: '';
        position: absolute; top: 0; left: 0; right: 0; height: 3px;
        background: var(--accent, linear-gradient(90deg,#7c3aed,#a855f7));
    }
    .db-kpi-icon { font-size: 1.7rem; margin-bottom: 8px; }
    .db-kpi-num  { font-size: 2rem; font-weight: 900; line-height: 1;
                   background: var(--accent, linear-gradient(135deg,#a78bfa,#c4b5fd));
                   -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
    .db-kpi-lbl  { font-size: .72rem; color: #64748b; margin-top: 6px; font-weight: 500; }

    /* ══ Section title ═══════════════════════════════ */
    .db-section-title {
        font-size: .92rem; font-weight: 700; color: #94a3b8;
        letter-spacing: .06em; text-transform: uppercase;
        margin-bottom: 14px; display: flex; align-items: center; gap: 8px;
    }
    .db-section-title::after {
        content: ''; flex: 1; height: 1px; background: #1e293b;
    }

    /* ══ Grid layout ════════════════════════════════ */
    .db-grid-2  { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
    .db-grid-3  { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 20px; margin-bottom: 20px; }
    .db-span-2  { grid-column: span 2; }
    @media(max-width:900px) { .db-grid-2, .db-grid-3 { grid-template-columns: 1fr; } .db-span-2 { grid-column: span 1; } }

    /* ══ Cards ══════════════════════════════════════ */
    .db-card {
        background: #1e293b;
        border: 1px solid #334155;
        border-radius: 16px; overflow: hidden;
    }
    .db-card-header {
        display: flex; align-items: center; justify-content: space-between;
        padding: 16px 20px 14px;
        border-bottom: 1px solid #334155;
        font-size: .88rem; font-weight: 700; color: #e2e8f0;
    }
    .db-card-header span { color: #64748b; font-size: .75rem; font-weight: 500; }
    .db-card-body { padding: 20px; }
    .db-chart-wrap { padding: 16px 20px 20px; }

    /* ══ Course rows ════════════════════════════════ */
    .db-course-list { padding: 8px 20px 16px; }
    .db-cr {
        display: flex; align-items: center; gap: 12px;
        padding: 10px 0; border-bottom: 1px solid #0f172a;
    }
    .db-cr:last-child { border-bottom: none; }
    .db-cr-dot { width: 10px; height: 10px; border-radius: 50%; flex-shrink: 0; }
    .db-cr-info { flex: 1; min-width: 0; }
    .db-cr-title { font-size: .85rem; font-weight: 600; color: #e2e8f0;
                   white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .db-cr-meta  { font-size: .72rem; color: #64748b; margin-top: 2px; }
    .db-cr-bar-wrap { width: 80px; flex-shrink: 0; }
    .db-cr-bar   { height: 5px; background: #334155; border-radius: 10px; overflow: hidden; }
    .db-cr-fill  { height: 100%; border-radius: 10px; }
    .db-cr-pct   { font-size: .72rem; font-weight: 700; color: #a78bfa; text-align: right; margin-top: 2px; }

    /* ══ Table ══════════════════════════════════════ */
    .db-table { width: 100%; border-collapse: collapse; font-size: .83rem; }
    .db-table th {
        padding: 10px 16px; text-align: left;
        color: #64748b; font-weight: 600; font-size: .72rem;
        text-transform: uppercase; letter-spacing: .05em;
        border-bottom: 1px solid #334155;
        background: #0f172a;
    }
    .db-table td { padding: 11px 16px; border-bottom: 1px solid #1a2540; color: #cbd5e1; }
    .db-table tr:last-child td { border-bottom: none; }
    .db-table tr:hover td { background: rgba(255,255,255,.02); }

    .db-badge {
        display: inline-block; font-size: .72rem; font-weight: 700;
        padding: 3px 10px; border-radius: 20px; white-space: nowrap;
    }
    .db-badge.done  { background: rgba(16,185,129,.15); color: #34d399; border: 1px solid rgba(16,185,129,.25); }
    .db-badge.prog  { background: rgba(251,191,36,.12); color: #fbbf24; border: 1px solid rgba(251,191,36,.25); }

    /* ══ Rank badge ════════════════════════════════ */
    .db-rank { display: inline-flex; align-items: center; justify-content: center;
               width: 24px; height: 24px; border-radius: 6px;
               font-size: .75rem; font-weight: 800; }
    .db-rank-1 { background: rgba(251,191,36,.2); color: #fbbf24; }
    .db-rank-2 { background: rgba(148,163,184,.15); color: #94a3b8; }
    .db-rank-3 { background: rgba(251,146,60,.15); color: #fb923c; }
    .db-rank-n { background: rgba(255,255,255,.06); color: #64748b; }

    /* ══ Stat bar (student progress) ═══════════════ */
    .sp-bar-bg { background: #0f172a; border-radius: 10px; height: 8px; overflow: hidden; }
    .sp-bar-fill { height: 100%; background: linear-gradient(90deg,#7c3aed,#a855f7); border-radius: 10px; }

    /* ══ Rate ring ══════════════════════════════════ */
    .rate-ring-wrap { display: flex; align-items: center; justify-content: center; gap: 28px; flex-wrap: wrap; padding: 8px 0; }
    .rate-ring { position: relative; width: 100px; height: 100px; flex-shrink: 0; }
    .rate-ring svg { transform: rotate(-90deg); }
    .rate-ring-val {
        position: absolute; inset: 0;
        display: flex; flex-direction: column; align-items: center; justify-content: center;
    }
    .rate-ring-num { font-size: 1.3rem; font-weight: 900; color: #e2e8f0; }
    .rate-ring-lbl { font-size: .65rem; color: #64748b; text-transform: uppercase; letter-spacing: .05em; }
    .rate-ring-info { text-align: center; }
    .rate-ring-info .big { font-size: 2rem; font-weight: 900; color: #a78bfa; line-height: 1; }
    .rate-ring-info .sub { font-size: .75rem; color: #64748b; margin-top: 4px; }
    </style>
</head>
<body>

<!-- ═══ HEADER ════════════════════════════════════════ -->
<header class="site-hero">
    <div class="hero-inner">
        <div class="hero-logo">🚇</div>
        <div>
            <h1 class="hero-title">Dashboard Admin</h1>
            <p class="hero-sub">ภาพรวมระบบ e-Learning</p>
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
                    <div class="hdr-dd-role">CEO</div>
                </div>
                <div class="hdr-dd-divider"></div>
                <a href="index.php" class="hdr-dd-item"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>หน้าหลัก</a>
                <a href="my_progress.php" class="hdr-dd-item"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>สถิติการเรียนของฉัน</a>
                <div class="hdr-dd-divider"></div>
                <a href="admin.php" class="hdr-dd-item"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"/><path d="M19.07 4.93a10 10 0 0 1 0 14.14M4.93 4.93a10 10 0 0 0 0 14.14"/></svg>จัดการคอร์ส</a>
                <a href="dashboard.php" class="hdr-dd-item active"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/></svg>Dashboard</a>
                <div class="hdr-dd-divider"></div>
                <a href="logout.php" class="hdr-dd-item hdr-dd-logout"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>ออกจากระบบ</a>
            </div>
        </div>
    </div>
</header>

<div class="db-wrap">

    <!-- ═══ KPI ════════════════════════════════════════ -->
    <div class="db-kpi">
        <div class="db-kpi-card" style="--accent:linear-gradient(90deg,#7c3aed,#a855f7)">
            <div class="db-kpi-icon">🎓</div>
            <div class="db-kpi-num" style="background:linear-gradient(135deg,#a78bfa,#c4b5fd);-webkit-background-clip:text;-webkit-text-fill-color:transparent;"><?= $totalCourses ?></div>
            <div class="db-kpi-lbl">คอร์สทั้งหมด</div>
        </div>
        <div class="db-kpi-card" style="--accent:linear-gradient(90deg,#3b82f6,#60a5fa)">
            <div class="db-kpi-icon">📖</div>
            <div class="db-kpi-num" style="background:linear-gradient(135deg,#60a5fa,#93c5fd);-webkit-background-clip:text;-webkit-text-fill-color:transparent;"><?= $totalLessons ?></div>
            <div class="db-kpi-lbl">บทเรียนทั้งหมด</div>
        </div>
        <div class="db-kpi-card" style="--accent:linear-gradient(90deg,#f59e0b,#fbbf24)">
            <div class="db-kpi-icon">👥</div>
            <div class="db-kpi-num" style="background:linear-gradient(135deg,#fbbf24,#fde68a);-webkit-background-clip:text;-webkit-text-fill-color:transparent;"><?= $totalStudents ?></div>
            <div class="db-kpi-lbl">ผู้เรียนทั้งหมด</div>
        </div>
        <div class="db-kpi-card" style="--accent:linear-gradient(90deg,#10b981,#34d399)">
            <div class="db-kpi-icon">✅</div>
            <div class="db-kpi-num" style="background:linear-gradient(135deg,#34d399,#6ee7b7);-webkit-background-clip:text;-webkit-text-fill-color:transparent;"><?= $totalCompleted ?></div>
            <div class="db-kpi-lbl">บทที่จบแล้ว</div>
        </div>
        <div class="db-kpi-card" style="--accent:linear-gradient(90deg,#ec4899,#f472b6)">
            <div class="db-kpi-icon">⏱️</div>
            <div class="db-kpi-num" style="background:linear-gradient(135deg,#f472b6,#f9a8d4);-webkit-background-clip:text;-webkit-text-fill-color:transparent;"><?= gmdate('H:i', $totalWatched) ?></div>
            <div class="db-kpi-lbl">ชั่วโมงเรียนรวม</div>
        </div>
        <div class="db-kpi-card" style="--accent:linear-gradient(90deg,#06b6d4,#22d3ee)">
            <div class="db-kpi-icon">📊</div>
            <div class="db-kpi-num" style="background:linear-gradient(135deg,#22d3ee,#67e8f9);-webkit-background-clip:text;-webkit-text-fill-color:transparent;"><?= $overallRate ?>%</div>
            <div class="db-kpi-lbl">อัตราการจบบทเรียน</div>
        </div>
    </div>

    <!-- ═══ ROW 1: Donut summary + Course bar chart ══ -->
    <div class="db-section-title">📈 ภาพรวมการเรียน</div>
    <div class="db-grid-2" style="margin-bottom:20px;">

        <!-- Donut: Overall completion -->
        <div class="db-card">
            <div class="db-card-header">อัตราการจบบทเรียนภาพรวม <span>จากทุก session</span></div>
            <div class="db-chart-wrap" style="display:flex;align-items:center;gap:24px;flex-wrap:wrap;">
                <div style="flex:0 0 200px;height:200px;position:relative;margin:0 auto;">
                    <canvas id="donutChart"></canvas>
                </div>
                <div style="flex:1;min-width:140px;">
                    <div style="margin-bottom:12px;">
                        <div style="display:flex;align-items:center;gap:8px;margin-bottom:6px;">
                            <span style="width:10px;height:10px;border-radius:50%;background:#34d399;flex-shrink:0;"></span>
                            <span style="font-size:.82rem;color:#94a3b8;">จบแล้ว</span>
                            <span style="margin-left:auto;font-weight:800;color:#34d399;"><?= $totalCompleted ?></span>
                        </div>
                        <div style="display:flex;align-items:center;gap:8px;margin-bottom:6px;">
                            <span style="width:10px;height:10px;border-radius:50%;background:#fbbf24;flex-shrink:0;"></span>
                            <span style="font-size:.82rem;color:#94a3b8;">กำลังเรียน</span>
                            <span style="margin-left:auto;font-weight:800;color:#fbbf24;"><?= $totalStarted - $totalCompleted ?></span>
                        </div>
                        <div style="display:flex;align-items:center;gap:8px;">
                            <span style="width:10px;height:10px;border-radius:50%;background:#334155;flex-shrink:0;"></span>
                            <span style="font-size:.82rem;color:#94a3b8;">ยังไม่เริ่ม</span>
                            <span style="margin-left:auto;font-weight:800;color:#64748b;"><?= max(0, $totalLessons * max($totalStudents,1) - $totalStarted) ?></span>
                        </div>
                    </div>
                    <div style="margin-top:16px;padding-top:14px;border-top:1px solid #334155;">
                        <div style="font-size:.72rem;color:#64748b;margin-bottom:4px;">อัตราความสำเร็จ</div>
                        <div style="font-size:2rem;font-weight:900;background:linear-gradient(135deg,#34d399,#6ee7b7);-webkit-background-clip:text;-webkit-text-fill-color:transparent;"><?= $overallRate ?>%</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bar: Learners per course -->
        <div class="db-card">
            <div class="db-card-header">ผู้เรียนและอัตราจบรายคอร์ส</div>
            <div class="db-chart-wrap" style="height:220px;">
                <canvas id="courseBarChart"></canvas>
            </div>
        </div>
    </div>

    <!-- ═══ ROW 2: Lesson popularity + Student progress ═ -->
    <div class="db-section-title">📚 บทเรียนและผู้เรียน</div>
    <div class="db-grid-2" style="margin-bottom:20px;">

        <!-- Horizontal bar: Top lessons -->
        <div class="db-card">
            <div class="db-card-header">บทเรียนยอดนิยม <span>เรียงจากผู้เรียนมากสุด</span></div>
            <div class="db-chart-wrap" style="height:240px;">
                <canvas id="lessonChart"></canvas>
            </div>
        </div>

        <!-- Course completion rate radar -->
        <div class="db-card">
            <div class="db-card-header">ความคืบหน้ารายคอร์ส <span>%</span></div>
            <div class="db-chart-wrap" style="height:240px;">
                <canvas id="radarChart"></canvas>
            </div>
        </div>
    </div>



 

</div><!-- .db-wrap -->

<footer class="site-footer"><p>© 2026 SRTET — บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด</p></footer>

<script>
// ── User dropdown ─────────────────────────────────
const userMenuBtn = document.getElementById('userMenuBtn');
const userMenu    = document.getElementById('userMenu');
userMenuBtn.addEventListener('click', e => { e.stopPropagation(); userMenu.classList.toggle('open'); });
document.addEventListener('click', () => userMenu.classList.remove('open'));

// ── Chart defaults ─────────────────────────────────
Chart.defaults.color = '#64748b';
Chart.defaults.font.family = "'Segoe UI', sans-serif";
Chart.defaults.font.size = 11;

const COLORS = {
    purple : 'rgba(124,58,237,.85)',
    purpleL: 'rgba(167,139,250,.85)',
    green  : 'rgba(16,185,129,.85)',
    greenL : 'rgba(52,211,153,.85)',
    amber  : 'rgba(251,191,36,.85)',
    blue   : 'rgba(59,130,246,.85)',
    pink   : 'rgba(236,72,153,.85)',
    slate  : 'rgba(100,116,139,.4)',
};
const gridColor = 'rgba(51,65,85,.6)';

// ── 1. Donut: Overall completion ──────────────────
new Chart(document.getElementById('donutChart'), {
    type: 'doughnut',
    data: {
        labels: ['จบแล้ว', 'กำลังเรียน', 'ยังไม่เริ่ม'],
        datasets: [{
            data: [
                <?= $totalCompleted ?>,
                <?= max(0, $totalStarted - $totalCompleted) ?>,
                <?= max(0, $totalLessons * max($totalStudents,1) - $totalStarted) ?>
            ],
            backgroundColor: [COLORS.green, COLORS.amber, COLORS.slate],
            borderWidth: 0,
            hoverOffset: 6,
        }]
    },
    options: {
        responsive: true, maintainAspectRatio: true,
        cutout: '68%',
        plugins: {
            legend: { display: false },
            tooltip: { callbacks: { label: ctx => ` ${ctx.label}: ${ctx.raw}` } }
        }
    }
});

// ── 2. Bar: Learners + completion rate per course ─
new Chart(document.getElementById('courseBarChart'), {
    type: 'bar',
    data: {
        labels: <?= $chartCourseLabels ?>,
        datasets: [
            {
                label: 'ผู้เรียน',
                data: <?= $chartCourseLearners ?>,
                backgroundColor: COLORS.purple,
                borderRadius: 6,
            },
            {
                label: 'บทที่จบ',
                data: <?= $chartCourseCompletions ?>,
                backgroundColor: COLORS.green,
                borderRadius: 6,
            }
        ]
    },
    options: {
        responsive: true, maintainAspectRatio: false,
        plugins: { legend: { labels: { color: '#94a3b8', boxWidth: 10, boxHeight: 10 } } },
        scales: {
            x: { grid: { color: gridColor }, ticks: { color: '#64748b' } },
            y: { grid: { color: gridColor }, ticks: { color: '#64748b', stepSize: 1 }, beginAtZero: true }
        }
    }
});

// ── 3. Horizontal bar: Top lessons ────────────────
new Chart(document.getElementById('lessonChart'), {
    type: 'bar',
    data: {
        labels: <?= $chartLessonLabels ?>,
        datasets: [
            {
                label: 'ผู้เรียน',
                data: <?= $chartLessonData ?>,
                backgroundColor: COLORS.blue,
                borderRadius: 4,
            },
            {
                label: 'จบแล้ว',
                data: <?= $chartLessonDone ?>,
                backgroundColor: COLORS.green,
                borderRadius: 4,
            }
        ]
    },
    options: {
        indexAxis: 'y',
        responsive: true, maintainAspectRatio: false,
        plugins: { legend: { labels: { color: '#94a3b8', boxWidth: 10, boxHeight: 10 } } },
        scales: {
            x: { grid: { color: gridColor }, ticks: { color: '#64748b', stepSize: 1 }, beginAtZero: true },
            y: { grid: { display: false }, ticks: { color: '#94a3b8' } }
        }
    }
});

// ── 4. Radar: Course completion % ─────────────────
new Chart(document.getElementById('radarChart'), {
    type: 'radar',
    data: {
        labels: <?= $chartCourseLabels ?>,
        datasets: [{
            label: 'อัตราจบ (%)',
            data: <?= $chartCourseRates ?>,
            backgroundColor: 'rgba(124,58,237,.2)',
            borderColor: '#7c3aed',
            borderWidth: 2,
            pointBackgroundColor: '#a855f7',
            pointRadius: 4,
        }]
    },
    options: {
        responsive: true, maintainAspectRatio: false,
        plugins: { legend: { display: false } },
        scales: {
            r: {
                min: 0, max: 100,
                grid: { color: gridColor },
                angleLines: { color: gridColor },
                ticks: { color: '#64748b', stepSize: 25, backdropColor: 'transparent', font: { size: 9 } },
                pointLabels: { color: '#94a3b8', font: { size: 11 } }
            }
        }
    }
});

// ── 5. Grouped bar: Student done vs total ────────
<?php if (!empty($studentProgress)): ?>
new Chart(document.getElementById('studentChart'), {
    type: 'bar',
    data: {
        labels: <?= $chartStaffLabels ?>,
        datasets: [
            {
                label: 'บทที่จบ',
                data: <?= $chartStaffDone ?>,
                backgroundColor: COLORS.green,
                borderRadius: 4,
            },
            {
                label: 'บทที่เริ่ม',
                data: <?= $chartStaffTotal ?>,
                backgroundColor: COLORS.purpleL,
                borderRadius: 4,
            }
        ]
    },
    options: {
        responsive: true, maintainAspectRatio: false,
        plugins: { legend: { labels: { color: '#94a3b8', boxWidth: 10, boxHeight: 10 } } },
        scales: {
            x: { grid: { display: false }, ticks: { color: '#64748b' } },
            y: { grid: { color: gridColor }, ticks: { color: '#64748b', stepSize: 1 }, beginAtZero: true }
        }
    }
});
<?php endif; ?>
</script>
</body>
</html>