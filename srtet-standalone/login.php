<?php
// login.php — หน้า Login
// ══════════════════════════════════════════════════════════════════
//  โหมด 1: MOCKUP  — ใช้ array ภายใน (ไม่ต่อ DB)
//  โหมด 2: REAL DB — query ตาราง staff ใน DB intranet (mysqli)
//
//  วิธีสลับ: comment/uncomment บล็อก MOCKUP หรือ REAL DB
//  ในส่วน "Authentication Logic" ด้านล่าง
// ══════════════════════════════════════════════════════════════════

if (session_status() === PHP_SESSION_NONE) session_start();

// redirect ถ้า login อยู่แล้ว
if (isset($_SESSION['srtet_user'])) {
    header('Location: index.php');
    exit;
}

// ══════════════════════════════════════════════════════════════════
//  [MOCKUP] ── ข้อมูลผู้ใช้จำลอง
//  ลบ const MOCK_USERS ทั้งบล็อกนี้เมื่อ deploy จริง
// ══════════════════════════════════════════════════════════════════
// const MOCK_USERS = [
//     // CEO — มีสิทธิ์เข้า admin.php / dashboard.php
//     'sutep.p@srtet.co.th' => [
//         'staff_id'   => 1,
//         'id_no'      => '',
//         'staff_name' => 'นายสุเทพ พันธุ์เพ็ง',
//         'id_sec'     => 'CEO',
//         'email'      => 'sutep.p@srtet.co.th',
//         'password'   => '1234567890',
//     ],
//     // พนักงานทั่วไป — ดูบทเรียนได้ ไม่มีสิทธิ์ admin
//     'chookiat.s@srtet.co.th' => [
//         'staff_id'   => 18,
//         'id_no'      => '10000003',
//         'staff_name' => 'นาย ชูเกียรติ สิทธิศักดิ์',
//         'id_sec'     => 'ETS',
//         'email'      => 'chookiat.s@srtet.co.th',
//         'password'   => '1234567890',
//     ],
//     'pattaraphong.k@srtet.co.th' => [
//         'staff_id'   => 516,
//         'id_no'      => '10001123',
//         'staff_name' => 'ว่าที่ ร.ต. ภัทรพงศ์ เกตุแก้ว',
//         'id_sec'     => 'CIS',
//         'email'      => 'pattaraphong.k@srtet.co.th',
//         'password'   => '1234567890',
//     ],
// ];
// ══════════════════════════════════════════════════════════════════

$error    = '';
$redirect = $_GET['redirect'] ?? 'index.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email    = trim($_POST['username'] ?? '');
    $password = trim($_POST['password'] ?? '');
    $authUser = null; // จะถูก set จาก MOCKUP หรือ REAL DB ด้านล่าง

    // ════════════════════════════════════════════════════════════
    //  ▼▼▼  เลือกใช้ โหมดใดโหมดหนึ่ง ▼▼▼
    //  comment บล็อกที่ไม่ใช้ออก
    // ════════════════════════════════════════════════════════════


    // ──────────────────────────────────────────────────────────
    //  โหมด 1: MOCKUP (เปิดอยู่)
    //  เพื่อปิด: เพิ่ม /* ก่อนบรรทัด "$mockUser = ..." และ */ หลัง "}"
    // ──────────────────────────────────────────────────────────
    // $mockUser = MOCK_USERS[$email] ?? null;
    // if ($mockUser && ($password === $mockUser['password'] || password_verify($password, $mockUser['password']))) {
    //     $authUser = [
    //         'staff_id'   => $mockUser['staff_id'],
    //         'id_no'      => $mockUser['id_no'],
    //         'staff_name' => $mockUser['staff_name'],
    //         'id_sec'     => $mockUser['id_sec'],
    //         'email'      => $mockUser['email'],
    //     ];
    // }
    // ──────────────────────────────────────────────────────────



    // ──────────────────────────────────────────────────────────
    //  โหมด 2: REAL DB — query จาก DB intranet ตาราง staff
    //
    //  วิธีเปิดใช้:
    //    1. ลบ  /*  บรรทัดก่อน "โหมด 2: REAL DB" นี้ออก
    //    2. ลบ  * /  บรรทัดสุดท้ายของบล็อกนี้ออก
    //    3. comment โหมด 1 ด้านบนออก
    //    4. แก้ค่า $db_* ให้ตรงกับ DB intranet
    // ──────────────────────────────────────────────────────────
    //
    //  ── DB intranet connection settings ──────────────────────
    $db_host = '127.0.0.1';   // host ของ DB intranet
    $db_user = 'root';         // ชื่อ user DB intranet
    $db_pass = 'Jeda2002';             // รหัสผ่าน DB intranet
    $db_name = 'intranet';     // ชื่อ database ที่มีตาราง staff
    $db_port = 3306;

    $mysqli_intranet = new mysqli($db_host, $db_user, $db_pass, $db_name, $db_port);
    $mysqli_intranet->set_charset('utf8mb4');

    if ($mysqli_intranet->connect_error) {
        $error = 'ไม่สามารถเชื่อมต่อฐานข้อมูลได้ กรุณาติดต่อผู้ดูแลระบบ';
    } else {
        // query เหมือน login.php เดิมของระบบ intranet
        // ดึง: id (→staff_id), id_no, staff_name, id_sec, email, password
        $stmt = $mysqli_intranet->prepare(
            "SELECT id, id_no, staff_name, id_sec, email, password
             FROM staff
             WHERE email = ?
             LIMIT 1"
        );
        $stmt->bind_param('s', $email);
        $stmt->execute();
        $result = $stmt->get_result();
        $row    = $result->fetch_assoc();
        $stmt->close();
        $mysqli_intranet->close();

        if ($row && ($password === $row['password'] || password_verify($password, $row['password']))) {
            $authUser = [
                'staff_id'   => (int)$row['id'],        // staff.id → ใช้เป็น staff_id ใน lesson_progress
                'id_no'      => $row['id_no'] ?? '',
                'staff_name' => $row['staff_name'],
                'id_sec'     => $row['id_sec'],          // 'CEO', 'ETS', 'CIS', ฯลฯ
                'email'      => $row['email'],
            ];
        }
    }
    // ──────────────────────────────────────────────────────────



    // ════════════════════════════════════════════════════════════
    //  ▲▲▲  จบส่วนเลือกโหมด ▲▲▲
    // ════════════════════════════════════════════════════════════

    if ($authUser) {
        session_regenerate_id(true);
        $_SESSION['srtet_user'] = $authUser;

        // ป้องกัน open redirect — รับเฉพาะ absolute path ภายในเซิร์ฟเวอร์
        $safe = (str_starts_with($redirect, '/') && !str_starts_with($redirect, '//'))
            ? $redirect
            : 'index.php';
        header('Location: ' . $safe);
        exit;
    } elseif (!$error) {
        $error = 'Username หรือ Password ไม่ถูกต้อง หรือไม่มีสิทธิ์เข้าใช้งาน';
    }
}
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — SRTET e-Learning</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Sarabun:wght@300;400;600;700&display=swap');
        *, *::before, *::after { margin:0; padding:0; box-sizing:border-box; font-family:'Sarabun',sans-serif; }

        body {
            background: linear-gradient(135deg, #4f46e5 0%, #7c3aed 60%, #a855f7 100%);
            min-height: 100vh;
            display: flex; align-items: center; justify-content: center;
            padding: 20px;
        }

        .login-card {
            background: #fff; border-radius: 20px;
            padding: 48px 40px; width: 100%; max-width: 400px;
            box-shadow: 0 24px 60px rgba(0,0,0,.2); text-align: center;
        }

        .login-logo  { font-size: 3rem; margin-bottom: 10px; }
        .login-title { font-size: 1.4rem; font-weight: 700; color: #1e293b; margin-bottom: 4px; }
        .login-sub   { font-size: .88rem; color: #94a3b8; margin-bottom: 32px; }

        .input-wrap { position:relative; margin-bottom:16px; text-align:left; }
        .input-icon {
            position: absolute; left: 16px; top: 50%; transform: translateY(-50%);
            color: #7c3aed; font-size: 1rem; pointer-events: none;
        }
        .form-input {
            width: 100%; padding: 13px 14px 13px 44px;
            border: 2px solid #e2e8f0; border-radius: 10px;
            font-size: .95rem; color: #1e293b; outline: none;
            transition: border-color .2s, box-shadow .2s;
        }
        .form-input:focus { border-color: #7c3aed; box-shadow: 0 0 0 3px rgba(124,58,237,.15); }

        .btn-login {
            width: 100%; padding: 13px;
            background: linear-gradient(135deg, #7c3aed, #a855f7);
            color: #fff; border: none; border-radius: 10px;
            font-size: 1rem; font-weight: 700; cursor: pointer; font-family: inherit;
            margin-top: 8px; box-shadow: 0 6px 18px rgba(124,58,237,.3);
            transition: opacity .2s, transform .15s;
        }
        .btn-login:hover { opacity: .9; transform: translateY(-1px); }

        .error-box {
            background: #fff5f5; color: #dc2626;
            border: 1px solid #fca5a5; border-left: 4px solid #dc2626;
            border-radius: 8px; padding: 10px 14px;
            font-size: .85rem; margin-bottom: 18px; text-align: left;
        }

        /* ── Mockup hint — ลบ div.hint-box ออกเมื่อ deploy จริง ── */
        .hint-box {
            background: #f0fdf4; border: 1px solid #bbf7d0; border-radius: 8px;
            padding: 12px 14px; margin-top: 20px; text-align: left;
        }
        .hint-box .hint-title { font-size: .78rem; font-weight: 700; color: #166534; margin-bottom: 6px; }
        .hint-box p { font-size: .78rem; color: #166534; margin-bottom: 4px; }
        .hint-box p:last-child { margin-bottom: 0; }
        .hint-box code {
            background: #dcfce7; padding: 1px 5px; border-radius: 4px;
            font-size: .78rem; user-select: all;
        }
    </style>
</head>
<body>
<div class="login-card">
    <div class="login-logo">🚇</div>
    <h1 class="login-title">SRTET e-Learning</h1>
    <p class="login-sub">กรุณาเข้าสู่ระบบด้วยบัญชีพนักงาน</p>

    <?php if ($error): ?>
        <div class="error-box">
            <i class="fa-solid fa-circle-exclamation"></i>
            &nbsp;<?= htmlspecialchars($error) ?>
        </div>
    <?php endif; ?>

    <form method="POST">
        <input type="hidden" name="redirect" value="<?= htmlspecialchars($redirect) ?>">
        <div class="input-wrap">
            <input type="text" name="username" class="form-input"
                placeholder="อีเมลพนักงาน" required autocomplete="off">
            <i class="fa-solid fa-user input-icon"></i>
        </div>
        <div class="input-wrap">
            <input type="password" name="password" class="form-input"
                placeholder="รหัสผ่าน" required>
            <i class="fa-solid fa-lock input-icon"></i>
        </div>
        <button type="submit" class="btn-login">เข้าสู่ระบบ</button>
    </form>

    <?php
    // ── แสดง hint เฉพาะตอนใช้ MOCKUP — ลบ div นี้ออกเมื่อ deploy จริง ──
    if (defined('MOCK_USERS')): ?>
    <div class="hint-box">
        <div class="hint-title">🔧 Mockup accounts (dev only) — ลบออกเมื่อ deploy จริง</div>
        <p>👑 CEO &nbsp;&nbsp;: <code>sutep.p@srtet.co.th</code> / <code>1234567890</code></p>
        <p>👤 Staff 1: <code>chookiat.s@srtet.co.th</code> / <code>1234567890</code></p>
        <p>👤 Staff 2: <code>pattaraphong.k@srtet.co.th</code> / <code>1234567890</code></p>
    </div>
    <?php endif; ?>

</div>
</body>
</html>