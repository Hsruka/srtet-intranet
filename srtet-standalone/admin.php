<?php
// admin.php - จัดการคอร์ส บทเรียน และวีดีโอ (CRUD)
// เฉพาะ CEO เท่านั้น (id_sec = 'CEO')

require_once __DIR__ . '/auth.php';
requireCEO(); // ตรวจสิทธิ์ CEO (บังคับ login + เช็ค id_sec)
$currentUser = currentUser();

require_once __DIR__ . '/db.php';

$action    = $_GET['action']    ?? 'courses';
$courseId  = isset($_GET['course_id'])  ? intval($_GET['course_id'])  : 0;
$lessonId  = isset($_GET['lesson_id'])  ? intval($_GET['lesson_id'])  : 0;
$message   = '';
$error     = '';

// ===== HANDLE POST =====
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $now = date('Y-m-d H:i:s');

    // --- Course: Save (Add / Edit) ---
    if ($_POST['form'] === 'save_course') {
        $title       = trim($_POST['title'] ?? '');
        $description = trim($_POST['description'] ?? '');
        $sortOrder   = intval($_POST['sort_order'] ?? 0);
        $id          = intval($_POST['id'] ?? 0);

        if ($title === '') {
            $error = 'กรุณากรอกชื่อคอร์ส';
        } elseif ($id > 0) {
            DB::execute(
                "UPDATE courses SET title=?, description=?, sort_order=?, updated_at=? WHERE id=?",
                [$title, $description, $sortOrder, $now, $id]
            );
            $message = 'แก้ไขคอร์สเรียบร้อยแล้ว';
        } else {
            DB::insert(
                "INSERT INTO courses (title, description, sort_order, is_active, created_at, updated_at) VALUES (?,?,?,1,?,?)",
                [$title, $description, $sortOrder, $now, $now]
            );
            $message = 'เพิ่มคอร์สเรียบร้อยแล้ว';
        }
        if (!$error) { header('Location: admin.php?action=courses&msg=' . urlencode($message)); exit; }
    }

    // --- Course: Delete ---
    elseif ($_POST['form'] === 'delete_course') {
        $id = intval($_POST['id'] ?? 0);
        DB::execute("DELETE FROM lessons WHERE course_id = ?", [$id]);
        DB::execute("DELETE FROM courses WHERE id = ?", [$id]);
        header('Location: admin.php?action=courses&msg=' . urlencode('ลบคอร์สเรียบร้อยแล้ว')); exit;
    }

    // --- Lesson: Save (Add / Edit) ---
    elseif ($_POST['form'] === 'save_lesson') {
        $cId       = intval($_POST['course_id'] ?? 0);
        $title     = trim($_POST['title'] ?? '');
        $duration  = intval($_POST['duration'] ?? 0);
        $sortOrder = intval($_POST['sort_order'] ?? 0);
        $id        = intval($_POST['id'] ?? 0);
        $filename  = trim($_POST['existing_filename'] ?? '');

        // อัปโหลดไฟล์วีดีโอ (ถ้ามี)
        if (!empty($_FILES['video']['name'])) {
            $uploadDir = __DIR__ . '/videos/';
            $ext = strtolower(pathinfo($_FILES['video']['name'], PATHINFO_EXTENSION));
            if (!in_array($ext, ['mp4', 'webm', 'ogg'])) {
                $error = 'รองรับไฟล์วีดีโอ .mp4 .webm .ogg เท่านั้น';
            } elseif ($_FILES['video']['size'] > 500 * 1024 * 1024) {
                $error = 'ไฟล์วีดีโอต้องไม่เกิน 500MB';
            } else {
                $safeFilename = preg_replace('/[^a-zA-Z0-9_.-]/', '_', $_FILES['video']['name']);
                $destPath = $uploadDir . $safeFilename;
                if (move_uploaded_file($_FILES['video']['tmp_name'], $destPath)) {
                    $filename = $safeFilename;
                } else {
                    $error = 'อัปโหลดไฟล์ไม่สำเร็จ กรุณาตรวจสอบสิทธิ์โฟลเดอร์ videos/';
                }
            }
        }

        if (!$error) {
            if ($title === '') { $error = 'กรุณากรอกชื่อบทเรียน'; }
            elseif ($filename === '') { $error = 'กรุณาเลือกไฟล์วีดีโอ'; }
        }

        if (!$error) {
            if ($id > 0) {
                DB::execute(
                    "UPDATE lessons SET title=?, filename=?, duration=?, sort_order=?, updated_at=? WHERE id=?",
                    [$title, $filename, $duration, $sortOrder, $now, $id]
                );
                $message = 'แก้ไขบทเรียนเรียบร้อยแล้ว';
            } else {
                DB::insert(
                    "INSERT INTO lessons (course_id, title, filename, duration, sort_order, is_active, created_at, updated_at) VALUES (?,?,?,?,?,1,?,?)",
                    [$cId, $title, $filename, $duration, $sortOrder, $now, $now]
                );
                $message = 'เพิ่มบทเรียนเรียบร้อยแล้ว';
            }
            header('Location: admin.php?action=lessons&course_id=' . $cId . '&msg=' . urlencode($message)); exit;
        }
    }

    // --- Lesson: Delete ---
    elseif ($_POST['form'] === 'delete_lesson') {
        $id  = intval($_POST['id'] ?? 0);
        $cId = intval($_POST['course_id'] ?? 0);
        DB::execute("DELETE FROM lessons WHERE id = ?", [$id]);
        header('Location: admin.php?action=lessons&course_id=' . $cId . '&msg=' . urlencode('ลบบทเรียนเรียบร้อยแล้ว')); exit;
    }
}

if (isset($_GET['msg'])) $message = $_GET['msg'];

// ===== FETCH DATA =====
$courses = DB::fetchAll("SELECT * FROM courses ORDER BY sort_order ASC, id ASC");
$currentCourse = $courseId ? DB::fetchOne("SELECT * FROM courses WHERE id = ?", [$courseId]) : null;
$lessons = $courseId
    ? DB::fetchAll("SELECT * FROM lessons WHERE course_id = ? ORDER BY sort_order ASC, id ASC", [$courseId])
    : [];

$editCourse = ($action === 'edit_course' && $courseId)
    ? DB::fetchOne("SELECT * FROM courses WHERE id = ?", [$courseId]) : null;
$editLesson = ($action === 'edit_lesson' && $lessonId)
    ? DB::fetchOne("SELECT * FROM lessons WHERE id = ?", [$lessonId]) : null;
if ($editLesson) $courseId = $editLesson['course_id'];

// ไฟล์วีดีโอที่มีอยู่ใน videos/
$videoFiles = array_values(array_filter(
    array_map('basename', glob(__DIR__ . '/videos/*.{mp4,webm,ogg}', GLOB_BRACE) ?: []),
    fn($f) => $f !== 'README.txt'
));
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - SRTET e-Learning</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <header class="header">
        <h1>⚙️ จัดการคอร์ส</h1>
        <p class="subtitle">สร้าง แก้ไข ลบ คอร์สและบทเรียน</p>
    </header>

    <div class="lessons-container">
        <!-- Breadcrumb & Nav -->
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px; flex-wrap:wrap; gap:10px;">
            <nav style="font-size:0.95rem; color:#666;">
                <a href="admin.php" style="color:#667eea;">🏠 คอร์สทั้งหมด</a>
                <?php if ($currentCourse || $editCourse || $editLesson || $action === 'add_lesson'): ?>
                    <?php $c = $currentCourse ?? $editCourse ?? ($editLesson ? DB::fetchOne("SELECT * FROM courses WHERE id=?", [$editLesson['course_id']]) : null); ?>
                    <?php if ($c): ?>
                        &nbsp;›&nbsp;<a href="admin.php?action=lessons&course_id=<?= $c['id'] ?>" style="color:#667eea;">
                            <?= htmlspecialchars($c['title']) ?>
                        </a>
                    <?php endif; ?>
                    <?php if ($action === 'edit_lesson' && $editLesson): ?>
                        &nbsp;›&nbsp; แก้ไขบทเรียน
                    <?php elseif ($action === 'add_lesson'): ?>
                        &nbsp;›&nbsp; เพิ่มบทเรียน
                    <?php endif; ?>
                <?php endif; ?>
            </nav>
            <a href="index.php" class="btn-admin">← กลับหน้าเรียน</a>
            <!-- User badge -->
            <div style="display:flex;align-items:center;gap:8px;font-size:.85rem;background:#f8f9fa;border-radius:8px;padding:6px 12px;">
                <span style="color:#4a5568;">👑 <?= htmlspecialchars($currentUser['staff_name']) ?></span>
                <a href="logout.php" style="color:#dc2626;text-decoration:none;font-weight:600;">ออก</a>
            </div>
        </div>

        <?php if ($message): ?>
            <div class="alert alert-success">✅ <?= htmlspecialchars($message) ?></div>
        <?php endif; ?>
        <?php if ($error): ?>
            <div class="alert alert-error">❌ <?= htmlspecialchars($error) ?></div>
        <?php endif; ?>

        <!-- ===== หน้าแก้ไข/เพิ่มคอร์ส ===== -->
        <?php if ($action === 'add_course' || $action === 'edit_course'): ?>
            <h2><?= $action === 'edit_course' ? '✏️ แก้ไขคอร์ส' : '➕ เพิ่มคอร์สใหม่' ?></h2>
            <form method="POST" class="admin-form">
                <input type="hidden" name="form" value="save_course">
                <input type="hidden" name="id" value="<?= $editCourse['id'] ?? 0 ?>">
                <div class="form-group">
                    <label>ชื่อคอร์ส *</label>
                    <input type="text" name="title" required
                        value="<?= htmlspecialchars($editCourse['title'] ?? '') ?>" placeholder="เช่น ระบบรถไฟฟ้า ร.ฟ.ท.">
                </div>
                <div class="form-group">
                    <label>คำอธิบาย</label>
                    <textarea name="description" rows="3" placeholder="คำอธิบายคอร์ส (ไม่บังคับ)"><?= htmlspecialchars($editCourse['description'] ?? '') ?></textarea>
                </div>
                <div class="form-group">
                    <label>ลำดับการแสดง</label>
                    <input type="number" name="sort_order" value="<?= $editCourse['sort_order'] ?? 0 ?>" min="0">
                </div>
                <div style="display:flex; gap:10px;">
                    <button type="submit" class="btn-save">💾 บันทึก</button>
                    <a href="admin.php" class="btn-cancel">ยกเลิก</a>
                </div>
            </form>

        <!-- ===== หน้าแก้ไข/เพิ่มบทเรียน ===== -->
        <?php elseif ($action === 'add_lesson' || $action === 'edit_lesson'): ?>
            <h2><?= $action === 'edit_lesson' ? '✏️ แก้ไขบทเรียน' : '➕ เพิ่มบทเรียนใหม่' ?></h2>
            <form method="POST" enctype="multipart/form-data" class="admin-form">
                <input type="hidden" name="form" value="save_lesson">
                <input type="hidden" name="id" value="<?= $editLesson['id'] ?? 0 ?>">
                <input type="hidden" name="course_id" value="<?= $courseId ?>">
                <input type="hidden" name="existing_filename" id="existingFilename"
                    value="<?= htmlspecialchars($editLesson['filename'] ?? '') ?>">
                <!-- duration ส่งค่าจริง (วินาที) ไปยัง server -->
                <input type="hidden" name="duration" id="durationValue"
                    value="<?= (int)($editLesson['duration'] ?? 0) ?>">

                <div class="form-group">
                    <label>ชื่อบทเรียน *</label>
                    <input type="text" name="title" required
                        value="<?= htmlspecialchars($editLesson['title'] ?? '') ?>"
                        placeholder="เช่น บทที่ 1: รู้จักกับระบบ">
                </div>

                <div class="form-group">
                    <label>ไฟล์วีดีโอ</label>
                    <?php if (!empty($videoFiles)): ?>
                        <select id="selectExisting" onchange="onSelectExisting(this.value)">
                            <option value="">-- เลือกจากไฟล์ที่มีในเซิร์ฟเวอร์ --</option>
                            <?php foreach ($videoFiles as $vf): ?>
                                <option value="<?= htmlspecialchars($vf) ?>"
                                    <?= ($editLesson['filename'] ?? '') === $vf ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($vf) ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                        <p style="margin:6px 0; color:#888; font-size:0.88rem;">— หรืออัปโหลดไฟล์ใหม่ —</p>
                    <?php else: ?>
                        <p style="color:#aaa; font-size:0.88rem;">ยังไม่มีไฟล์ในโฟลเดอร์ videos/ — กรุณาอัปโหลดไฟล์</p>
                    <?php endif; ?>
                    <input type="file" id="videoFileInput" name="video" accept="video/mp4,video/webm,video/ogg"
                        onchange="onUploadFile(this)">
                    <?php if ($editLesson['filename'] ?? ''): ?>
                        <p style="color:#667eea; font-size:0.88rem; margin-top:4px;">
                            ไฟล์ปัจจุบัน: <strong><?= htmlspecialchars($editLesson['filename']) ?></strong>
                        </p>
                    <?php endif; ?>
                </div>

                <!-- video element สำหรับอ่าน duration (ซ่อนไว้) -->
                <video id="videoProbe" style="display:none;" preload="metadata"></video>

                <div style="display:flex; gap:20px; flex-wrap:wrap;">
                    <div class="form-group" style="flex:1; min-width:150px;">
                        <label>ความยาว (วินาที)</label>
                        <!-- แสดงผลแบบ disabled — ค่าจริงอยู่ใน hidden input ด้านบน -->
                        <input type="text" id="durationDisplay"
                            value="<?= $editLesson['duration'] ?? 0 ?> วินาที<?= isset($editLesson['duration']) && $editLesson['duration'] > 0 ? ' (' . gmdate('H:i:s', $editLesson['duration']) . ')' : '' ?>"
                            disabled
                            style="background:#f1f5f9; color:#64748b; cursor:default;">
                        <small id="durationHint" style="color:#888;">
                            <?php if (empty($editLesson['duration'])): ?>
                                เลือกไฟล์วีดีโอเพื่อคำนวณอัตโนมัติ
                            <?php else: ?>
                                คำนวณจากไฟล์วีดีโอ
                            <?php endif; ?>
                        </small>
                    </div>
                    <div class="form-group" style="flex:1; min-width:150px;">
                        <label>ลำดับการแสดง</label>
                        <input type="number" name="sort_order" value="<?= $editLesson['sort_order'] ?? 0 ?>" min="0">
                    </div>
                </div>

                <div style="display:flex; gap:10px;">
                    <button type="submit" class="btn-save">💾 บันทึก</button>
                    <a href="admin.php?action=lessons&course_id=<?= $courseId ?>" class="btn-cancel">ยกเลิก</a>
                </div>
            </form>

            <script>
            const videoProbe   = document.getElementById('videoProbe');
            const durationVal  = document.getElementById('durationValue');
            const durationDisp = document.getElementById('durationDisplay');
            const durationHint = document.getElementById('durationHint');

            // แสดงผลเวลาในช่อง display
            function setDurationDisplay(seconds) {
                if (!seconds || isNaN(seconds) || seconds <= 0) {
                    durationDisp.value = '—';
                    durationHint.textContent = 'ไม่สามารถอ่านข้อมูลได้';
                    durationVal.value = 0;
                    return;
                }
                const secs = Math.round(seconds);
                const hms  = new Date(secs * 1000).toISOString().substring(11, 19); // HH:MM:SS
                durationDisp.value = secs + ' วินาที (' + hms + ')';
                durationHint.textContent = 'คำนวณจากไฟล์วีดีโอ';
                durationVal.value = secs;
            }

            // กำลังโหลด — แสดง loading
            function setDurationLoading() {
                durationDisp.value = '⏳ กำลังอ่านข้อมูล...';
                durationHint.textContent = '';
                durationVal.value = 0;
            }

            // อ่าน duration จาก src ที่ตั้งให้ videoProbe
            function probeDuration(src) {
                setDurationLoading();
                videoProbe.src = src;
                videoProbe.load();
            }

            videoProbe.addEventListener('loadedmetadata', function () {
                setDurationDisplay(videoProbe.duration);
                // คืน src ให้ว่างเพื่อไม่ค้างแบนด์วิดท์
                videoProbe.removeAttribute('src');
                videoProbe.load();
            });

            videoProbe.addEventListener('error', function () {
                durationDisp.value = '⚠️ ไม่สามารถอ่านไฟล์ได้';
                durationHint.textContent = 'กรุณาตรวจสอบไฟล์';
                durationVal.value = 0;
            });

            // เมื่ออัปโหลดไฟล์ใหม่
            function onUploadFile(input) {
                // ล้าง dropdown เพื่อไม่ให้ส่งทั้งสอง
                const sel = document.getElementById('selectExisting');
                if (sel) sel.value = '';
                document.getElementById('existingFilename').value = '';

                if (!input.files || !input.files[0]) return;
                const blobUrl = URL.createObjectURL(input.files[0]);
                probeDuration(blobUrl);
            }

            // เมื่อเลือกไฟล์จาก server
            function onSelectExisting(filename) {
                document.getElementById('existingFilename').value = filename;
                // ล้าง file input
                const fi = document.getElementById('videoFileInput');
                if (fi) fi.value = '';

                if (!filename) {
                    durationDisp.value = '—';
                    durationHint.textContent = 'เลือกไฟล์วีดีโอเพื่อคำนวณอัตโนมัติ';
                    durationVal.value = 0;
                    return;
                }
                // โหลดจาก path ของ server
                probeDuration('videos/' + encodeURIComponent(filename));
            }

            // โหลด duration ของไฟล์ปัจจุบัน (กรณี edit) ถ้ายังไม่มีค่า
            (function initEdit() {
                const sel = document.getElementById('selectExisting');
                if (sel && sel.value) {
                    // มีไฟล์เลือกอยู่แล้ว (edit mode) — อ่านเพื่อยืนยัน แต่ถ้า durationVal มีค่าแล้วก็ไม่ต้อง probe
                    const existingDur = parseInt(durationVal.value, 10);
                    if (existingDur > 0) {
                        // แสดงค่าเดิม ไม่ต้อง probe ใหม่
                        setDurationDisplay(existingDur);
                    } else {
                        onSelectExisting(sel.value);
                    }
                }
            })();
            </script>

        <!-- ===== หน้าบทเรียนของคอร์ส ===== -->
        <?php elseif ($action === 'lessons' && $currentCourse): ?>
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:15px; flex-wrap:wrap; gap:10px;">
                <h2 style="margin:0;">📋 บทเรียนของ: <?= htmlspecialchars($currentCourse['title']) ?></h2>
                <a href="admin.php?action=add_lesson&course_id=<?= $courseId ?>" class="btn-save">➕ เพิ่มบทเรียน</a>
            </div>
            <?php if (empty($lessons)): ?>
                <p style="text-align:center; color:#888; padding:40px 0;">ยังไม่มีบทเรียน — กดปุ่มเพิ่มบทเรียน</p>
            <?php else: ?>
                <div class="admin-table-wrap">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>ลำดับ</th>
                                <th>ชื่อบทเรียน</th>
                                <th>ไฟล์วีดีโอ</th>
                                <th>ความยาว</th>
                                <th>จัดการ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($lessons as $i => $ls): ?>
                                <tr>
                                    <td><?= $ls['sort_order'] ?: ($i + 1) ?></td>
                                    <td><?= htmlspecialchars($ls['title']) ?></td>
                                    <td style="font-size:0.85rem; color:#555;"><?= htmlspecialchars($ls['filename']) ?></td>
                                    <td><?= gmdate('i:s', $ls['duration']) ?> น.</td>
                                    <td>
                                        <div style="display:flex; gap:6px; flex-wrap:wrap;">
                                            <a href="player.php?lesson=<?= $ls['id'] ?>" class="btn-view" target="_blank">▶ ดู</a>
                                            <a href="admin.php?action=edit_lesson&lesson_id=<?= $ls['id'] ?>" class="btn-edit">✏️</a>
                                            <form method="POST" style="display:inline;"
                                                onsubmit="return confirm('ลบบทเรียนนี้ใช่หรือไม่?')">
                                                <input type="hidden" name="form" value="delete_lesson">
                                                <input type="hidden" name="id" value="<?= $ls['id'] ?>">
                                                <input type="hidden" name="course_id" value="<?= $courseId ?>">
                                                <button type="submit" class="btn-delete">🗑️</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>

        <!-- ===== หน้าหลัก: รายการคอร์ส ===== -->
        <?php else: ?>
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:15px; flex-wrap:wrap; gap:10px;">
                <h2 style="margin:0;">📂 คอร์สทั้งหมด</h2>
                <a href="admin.php?action=add_course" class="btn-save">➕ เพิ่มคอร์สใหม่</a>
            </div>
            <?php if (empty($courses)): ?>
                <p style="text-align:center; color:#888; padding:40px 0;">ยังไม่มีคอร์ส — กดปุ่มเพิ่มคอร์สใหม่</p>
            <?php else: ?>
                <div class="admin-table-wrap">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>ลำดับ</th>
                                <th>ชื่อคอร์ส</th>
                                <th>คำอธิบาย</th>
                                <th>จัดการ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($courses as $c): ?>
                                <tr>
                                    <td><?= $c['sort_order'] ?></td>
                                    <td>
                                        <a href="admin.php?action=lessons&course_id=<?= $c['id'] ?>" style="color:#667eea; font-weight:600;">
                                            <?= htmlspecialchars($c['title']) ?>
                                        </a>
                                        <br><small style="color:#aaa;">
                                            <?php
                                            $cnt = DB::fetchOne("SELECT COUNT(*) AS n FROM lessons WHERE course_id=?", [$c['id']]);
                                            echo $cnt['n'] . ' บทเรียน';
                                            ?>
                                        </small>
                                    </td>
                                    <td style="font-size:0.88rem; color:#666;">
                                        <?= htmlspecialchars(mb_substr($c['description'] ?? '', 0, 60)) ?>
                                        <?= mb_strlen($c['description'] ?? '') > 60 ? '…' : '' ?>
                                    </td>
                                    <td>
                                        <div style="display:flex; gap:6px; flex-wrap:wrap;">
                                            <a href="admin.php?action=lessons&course_id=<?= $c['id'] ?>" class="btn-view">📋 บทเรียน</a>
                                            <a href="admin.php?action=edit_course&course_id=<?= $c['id'] ?>" class="btn-edit">✏️</a>
                                            <form method="POST" style="display:inline;"
                                                onsubmit="return confirm('ลบคอร์สและบทเรียนทั้งหมดใช่หรือไม่?')">
                                                <input type="hidden" name="form" value="delete_course">
                                                <input type="hidden" name="id" value="<?= $c['id'] ?>">
                                                <button type="submit" class="btn-delete">🗑️</button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        <?php endif; ?>
    </div>

    <footer class="footer">
        <p>© 2026 SRTET - บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด</p>
    </footer>
</div>
</body>
</html>