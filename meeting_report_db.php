<?php
session_start();
require_once('ini/condb.php');

$current_page = 'meeting_report.php'; // กำหนดหน้าหลักที่ใช้ควบคุมสิทธิ์ของไฟล์นี้

if (isset($_SESSION['admin_role']) && $_SESSION['admin_role'] === 'super_admin') {
    $can_manage = true;
} else {
    // เช็คสิทธิ์รายบุคคลจากตาราง admin โดยใช้ชื่อพนักงาน
    $my_name = $_SESSION['admin_name']; 
    $perm_check = $mysqli->query("SELECT id FROM admin WHERE admin_name = '$my_name' AND page_name = '$current_page'");
    $can_manage = ($perm_check && $perm_check->num_rows > 0);
}

// ถ้าไม่มีสิทธิ์จัดการ ให้เด้งกลับทันที
if (!$can_manage) {
    header("Location: meeting_report.php?status=no_permission");
    exit();
}

// 1. เพิ่มข้อมูล
if (isset($_POST['add_meeting'])) {
    $detail = mysqli_real_escape_string($mysqli, $_POST['detail']);
    $publisher_name = mysqli_real_escape_string($mysqli, $_POST['publisher_name']);
    $file_path = "";

    if (isset($_FILES['meeting_file']) && $_FILES['meeting_file']['error'] == 0) {
        $target_dir = "uploads/meeting_reports/";
        if (!is_dir($target_dir)) mkdir($target_dir, 0777, true);
        
        $original_name = $_FILES["meeting_file"]["name"]; // เก็บชื่อไฟล์เดิม
        $target_file = $target_dir . $original_name;

        if (move_uploaded_file($_FILES["meeting_file"]["tmp_name"], $target_file)) {
            $file_path = $target_file;
        }
    }

    $sql = "INSERT INTO meeting_reports (detail, publish_date, publisher_name, file_path) 
            VALUES ('$detail', NOW(), '$publisher_name', '$file_path')";
    $mysqli->query($sql);
    header("Location: meeting_report.php?status=success");
}

// 2. แก้ไขข้อมูล
if (isset($_POST['edit_meeting'])) {
    $id = intval($_POST['id']);
    $detail = mysqli_real_escape_string($mysqli, $_POST['detail']);
    
    if (isset($_FILES['meeting_file']) && $_FILES['meeting_file']['error'] == 0) {
        $target_dir = "uploads/meeting_reports/";
        $original_name = $_FILES["meeting_file"]["name"];
        $new_file = $target_dir . $original_name;
        
        if (move_uploaded_file($_FILES["meeting_file"]["tmp_name"], $new_file)) {
            // ลบไฟล์เก่าออกก่อน
            $res = $mysqli->query("SELECT file_path FROM meeting_reports WHERE id = $id");
            $old = $res->fetch_assoc();
            if (!empty($old['file_path']) && file_exists($old['file_path'])) unlink($old['file_path']);
            
            $mysqli->query("UPDATE meeting_reports SET detail='$detail', file_path='$new_file' WHERE id=$id");
        }
    } else {
        $mysqli->query("UPDATE meeting_reports SET detail='$detail' WHERE id=$id");
    }
    header("Location: meeting_report.php?status=updated");
}

// 3. ลบข้อมูล
if (isset($_GET['delete'])) {
    $id = intval($_GET['delete']);
    $res = $mysqli->query("SELECT file_path FROM meeting_reports WHERE id = $id");
    $data = $res->fetch_assoc();
    
    if (!empty($data['file_path']) && file_exists($data['file_path'])) {
        unlink($data['file_path']);
    }
    
    $mysqli->query("DELETE FROM meeting_reports WHERE id = $id");
    header("Location: meeting_report.php?status=deleted");
}
?>