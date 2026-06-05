<?php
session_start();
require_once('../ini/condb.php');

// 1. AJAX: เจนรหัสกลุ่มถัดไป
if (isset($_GET['get_next_code'])) {
    $dept = mysqli_real_escape_string($mysqli, $_GET['get_next_code']);
    $res = $mysqli->query("SELECT group_name FROM admin_groups WHERE dept_code = '$dept' GROUP BY group_name ORDER BY group_name DESC LIMIT 1");
    $num = ($res->num_rows > 0) ? intval(substr($res->fetch_assoc()['group_name'], -3)) + 1 : 1;
    echo str_pad($num, 3, "0", STR_PAD_LEFT);
    exit();
}

// 2. AJAX: เช็คชื่อกลุ่มซ้ำ
if (isset($_GET['check_group_name'])) {
    $name = mysqli_real_escape_string($mysqli, $_GET['check_group_name']);
    $res = $mysqli->query("SELECT id FROM admin_groups WHERE group_name = '$name' LIMIT 1");
    echo ($res->num_rows > 0) ? 'taken' : 'available';
    exit();
}

// 3. บันทึก / แก้ไข กลุ่มสิทธิ์
if (isset($_POST['save_group'])) {
    $group_name = mysqli_real_escape_string($mysqli, $_POST['group_name']);
    $dept_code = mysqli_real_escape_string($mysqli, $_POST['dept_code']);
    $old_group_name = mysqli_real_escape_string($mysqli, $_POST['old_group_name']);
    $pages = $_POST['access_pages'] ?? [];

    // --- จุดแก้ไขที่ 1: ตรวจสอบชื่อซ้ำก่อนจะเริ่มทำงานใดๆ ---
    // เช็คกรณี "เพิ่มใหม่" หรือ "เปลี่ยนชื่อกลุ่มใหม่" ที่ไม่ใช่ชื่อเดิมของตัวเอง
    if ($group_name !== $old_group_name) {
        $check = $mysqli->query("SELECT id FROM admin_groups WHERE group_name = '$group_name' LIMIT 1");
        if ($check && $check->num_rows > 0) {
            header("Location: ../admin.php?status=name_taken");
            exit();
        }
    }

    // --- จุดแก้ไขที่ 2: ลบข้อมูลเก่ากรณีแก้ไข (ลบโดยใช้ชื่อกลุ่มเดิม) ---
    if (!empty($old_group_name)) {
        $mysqli->query("DELETE FROM admin_groups WHERE group_name = '$old_group_name'");
        
        // อัปเดตรายชื่อพนักงานที่สังกัดกลุ่มนี้ด้วย หากมีการเปลี่ยนชื่อกลุ่ม
        if ($old_group_name !== $group_name) {
            $mysqli->query("UPDATE staff SET assigned_group = '$group_name' WHERE assigned_group = '$old_group_name'");
        }
    }

    // บันทึกสิทธิ์ใหม่ลงไป
    foreach ($pages as $page) {
        $page = mysqli_real_escape_string($mysqli, $page);
        $mysqli->query("INSERT INTO admin_groups (group_name, dept_code, page_name) VALUES ('$group_name', '$dept_code', '$page')");
    }

    header("Location: ../admin.php?status=success");
    exit();
}

// 4. ลบกลุ่มสิทธิ์
if (isset($_GET['delete_group'])) {
    $name = mysqli_real_escape_string($mysqli, $_GET['delete_group']);
    $mysqli->query("DELETE FROM admin_groups WHERE group_name = '$name'");
    header("Location: ../admin.php?status=deleted");
    exit();
}