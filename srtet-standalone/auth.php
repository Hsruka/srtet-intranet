<?php
// auth.php — Middleware ตรวจสอบ Login
// require_once __DIR__ . '/auth.php'; ที่ต้นของทุกหน้า
// ใช้ PHP Session แยกต่างหากจาก AnonymousSession (Cookie) ใน session.php

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// ── ฟังก์ชัน helper ──────────────────────────────────────────────────────────

/** คืนค่า user ที่ login อยู่ หรือ null ถ้ายังไม่ได้ login */
function currentUser(): ?array {
    return $_SESSION['srtet_user'] ?? null;
}

/** ตรวจว่า login อยู่หรือไม่ */
function isLoggedIn(): bool {
    return isset($_SESSION['srtet_user']);
}

/** ตรวจสิทธิ์ CEO */
function isCEO(): bool {
    return ($_SESSION['srtet_user']['id_sec'] ?? '') === 'CEO';
}

/** บังคับ login — redirect ถ้ายังไม่ได้ login */
function requireLogin(): void {
    if (!isLoggedIn()) {
        header('Location: login.php?redirect=' . urlencode($_SERVER['REQUEST_URI']));
        exit;
    }
}

/** บังคับสิทธิ์ CEO — แสดง error ถ้าไม่ใช่ */
function requireCEO(): void {
    requireLogin();
    if (!isCEO()) {
        http_response_code(403);
        $name = htmlspecialchars($_SESSION['srtet_user']['staff_name'] ?? 'User');
        $role = htmlspecialchars($_SESSION['srtet_user']['id_sec'] ?? '');
        // แสดงหน้า error สั้น ๆ แล้ว exit
        echo '<!DOCTYPE html><html lang="th"><head><meta charset="UTF-8">
        <meta name="viewport" content="width=device-width,initial-scale=1">
        <title>ไม่มีสิทธิ์ — SRTET</title>
        <link rel="stylesheet" href="css/style.css"></head><body>
        <div style="display:flex;align-items:center;justify-content:center;min-height:100vh;">
        <div style="background:#fff;border-radius:16px;padding:40px 48px;text-align:center;
                    box-shadow:0 8px 32px rgba(0,0,0,.15);max-width:420px;width:90%;">
            <div style="font-size:3rem;margin-bottom:16px;">🚫</div>
            <h2 style="color:#dc2626;margin-bottom:8px;">ไม่มีสิทธิ์เข้าถึง</h2>
            <p style="color:#64748b;margin-bottom:6px;">
                <strong>' . $name . '</strong> (' . $role . ')<br>
                ไม่มีสิทธิ์ใช้งานหน้านี้
            </p>
            <p style="color:#94a3b8;font-size:.85rem;margin-bottom:24px;">
                เฉพาะ <strong>CEO</strong> เท่านั้นที่สามารถจัดการคอร์สได้
            </p>
            <a href="index.php" style="display:inline-block;background:linear-gradient(135deg,#667eea,#764ba2);
               color:#fff;padding:10px 28px;border-radius:8px;text-decoration:none;font-weight:600;">
               ← กลับหน้าหลัก
            </a>
        </div></div></body></html>';
        exit;
    }
}
