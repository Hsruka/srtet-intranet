<?php
// 1. เตรียมข้อมูลพื้นฐาน
$ip = $_SERVER['REMOTE_ADDR'];
$today = date('Y-m-d');
$computer_name = gethostbyaddr($ip);

/**
 * ส่วนที่ 1: ตรวจสอบและบันทึกข้อมูล (Unique IP Per Day)
 */
// ตรวจสอบจากตาราง IPS ก่อนว่าวันนี้ IP นี้เคยเข้ามาหรือยัง
$check_ip = $mysqli->query("SELECT id FROM web_counter_ips WHERE ip_address = '$ip' AND visit_date = '$today'");

if ($check_ip->num_rows == 0) {
    // --- เป็นคนใหม่ของวันนี้ (Unique Visit) ---
    
    // 1. บันทึกรายละเอียดลงตาราง IPS (เพื่อให้หน้า viewer.php มีข้อมูล)
    $stmt = $mysqli->prepare("INSERT INTO web_counter_ips (ip_address, visit_date, computer_name, first_visit, last_activity) VALUES (?, ?, ?, NOW(), NOW())");
    $stmt->bind_param("sss", $ip, $today, $computer_name);
    $stmt->execute();
    $stmt->close();

    // 2. อัปเดตยอดรวมในตาราง web_counter (เพื่อให้ Sidebar มีข้อมูล)
    $check_total = $mysqli->query("SELECT id FROM web_counter WHERE visit_date = '$today'");
    if ($check_total->num_rows > 0) {
        $mysqli->query("UPDATE web_counter SET visit_count = visit_count + 1 WHERE visit_date = '$today'");
    } else {
        // หากยังไม่มีวันที่ของวันนี้ ให้สร้างแถวใหม่ทันที
        $mysqli->query("INSERT INTO web_counter (visit_date, visit_count) VALUES ('$today', 1)");
    }
} else {
    // --- เป็นคนเดิมที่เข้ามาซ้ำ ---
    $mysqli->query("UPDATE web_counter_ips SET last_activity = NOW() WHERE ip_address = '$ip' AND visit_date = '$today'");
}

/**
 * ส่วนที่ 2: ฟังก์ชันสำหรับดึงข้อมูลไปแสดงผล (ใช้ SQL SUM เพื่อความแม่นยำ)
 */
function getTodayViews($mysqli) {
    $today = date("Y-m-d");
    $res = $mysqli->query("SELECT visit_count FROM web_counter WHERE visit_date = '$today'");
    $row = $res->fetch_assoc();
    return number_format($row['visit_count'] ?? 0);
}

function getMonthViews($mysqli) {
    $currentMonth = date("Y-m");
    $res = $mysqli->query("SELECT SUM(visit_count) as total FROM web_counter WHERE visit_date LIKE '$currentMonth%'");
    $row = $res->fetch_assoc();
    return number_format($row['total'] ?? 0);
}

function getYearViews($mysqli) {
    $currentYear = date("Y");
    $res = $mysqli->query("SELECT SUM(visit_count) as total FROM web_counter WHERE visit_date LIKE '$currentYear%'");
    $row = $res->fetch_assoc();
    return number_format($row['total'] ?? 0);
}
?>