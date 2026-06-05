<?php
// auth_check.php - ไฟล์เช็คสิทธิ์การจัดการแบบกลุ่ม (Role-based)
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

/**
 * ฟังก์ชันสำหรับเช็คสิทธิ์การจัดการในแต่ละหน้า
 * @param mysqli $mysqli เชื่อมต่อฐานข้อมูล
 * @param string $page_name ชื่อไฟล์หน้าปัจจุบัน
 */
function check_permission($mysqli, $page_name) {
    // 1. ถ้าไม่ได้ Login หรือไม่มี Role ให้ไม่มีสิทธิ์
    if (!isset($_SESSION['admin_role'])) {
        return false;
    }

    // 2. ถ้าเป็น Super Admin ให้ผ่านทุกหน้า
    if ($_SESSION['admin_role'] === 'super_admin') {
        return true;
    }

    // 3. ระบบกลุ่มสิทธิ์: เช็คว่า "กลุ่มที่พนักงานสังกัด" มีสิทธิ์เข้าหน้านี้หรือไม่
    // ตรวจสอบว่า Session มีค่ากลุ่มสิทธิ์ (assigned_group) หรือไม่
    if (isset($_SESSION['assigned_group']) && !empty($_SESSION['assigned_group'])) {
        $group = mysqli_real_escape_string($mysqli, $_SESSION['assigned_group']);
        $page = mysqli_real_escape_string($mysqli, $page_name);
        
        // ค้นหาในตาราง admin_groups ว่ากลุ่มนี้มีสิทธิ์เข้าหน้า $page หรือไม่
        $sql = "SELECT id FROM admin_groups WHERE group_name = '$group' AND page_name = '$page'";
        $res = $mysqli->query($sql);
        
        return ($res && $res->num_rows > 0);
    }

    return false;
}

// --- ส่วนทำงานอัตโนมัติเมื่อ Include ไฟล์นี้ ---

// ดึงชื่อไฟล์ปัจจุบัน
$current_page = basename($_SERVER['PHP_SELF']);

// ตรวจสอบสิทธิ์และเก็บไว้ในตัวแปร $can_manage เพื่อใช้ในหน้า Frontend
// หมายเหตุ: ต้องมั่นใจว่าไฟล์ที่ Include นี้มีการเชื่อมต่อ $mysqli ไว้ก่อนแล้ว
if (isset($mysqli)) {
    $can_manage = check_permission($mysqli, $current_page);
} else {
    $can_manage = false;
}
?>