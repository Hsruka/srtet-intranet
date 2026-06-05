<?php
session_start();
require_once('ini/condb.php');

$current_page = 'video.php'; // กำหนดหน้าหลักที่ใช้ควบคุมสิทธิ์ของไฟล์นี้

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
    header("Location: video.php?status=no_permission");
    exit();
}

// 1. เพิ่มวิดีโอ
if (isset($_POST['add_video'])) {
    if ($_FILES['video_file']['error'] !== UPLOAD_ERR_OK) {
        echo "<script>alert('อัปโหลดล้มเหลว: ไฟล์อาจใหญ่เกินไป (โปรดเช็ค php.ini)'); window.history.back();</script>";
        exit();
    }

    $title = mysqli_real_escape_string($mysqli, $_POST['v_title']);
    $desc = mysqli_real_escape_string($mysqli, $_POST['v_desc']);
    $id_sec = mysqli_real_escape_string($mysqli, $_POST['id_sec']); // รับค่าแผนก
    
    $dir = "uploads/gallery/";
    if (!is_dir($dir)) mkdir($dir, 0777, true);

    $ext = pathinfo($_FILES["video_file"]["name"], PATHINFO_EXTENSION);
    $path = $dir . "VID_" . time() . "_" . uniqid() . "." . $ext;

    if (move_uploaded_file($_FILES["video_file"]["tmp_name"], $path)) {
        // เพิ่ม id_sec ลงในคำสั่ง INSERT
        $mysqli->query("INSERT INTO video_gallery (v_title, v_desc, v_path, id_sec) VALUES ('$title', '$desc', '$path', '$id_sec')");
    }
    header("Location: video.php?status=success");
}

// 2. แก้ไขวิดีโอ
if (isset($_POST['update_video'])) {
    $id = intval($_POST['id']);
    $title = mysqli_real_escape_string($mysqli, $_POST['v_title']);
    $desc = mysqli_real_escape_string($mysqli, $_POST['v_desc']);
    $id_sec = mysqli_real_escape_string($mysqli, $_POST['id_sec']);

    if (isset($_FILES['video_file']) && $_FILES['video_file']['error'] == 0) {
        $dir = "uploads/gallery/";
        $new_path = $dir . "VID_EDIT_" . time() . "_" . uniqid() . ".mp4";
        
        if (move_uploaded_file($_FILES["video_file"]["tmp_name"], $new_path)) {
            $res = $mysqli->query("SELECT v_path FROM video_gallery WHERE id = $id");
            $old = $res->fetch_assoc();
            if (file_exists($old['v_path'])) unlink($old['v_path']);
            // อัปเดตพร้อมไฟล์ใหม่และแผนก
            $mysqli->query("UPDATE video_gallery SET v_title='$title', v_desc='$desc', v_path='$new_path', id_sec='$id_sec' WHERE id=$id");
        }
    } else {
        // อัปเดตเฉพาะข้อมูลข้อความและแผนก
        $mysqli->query("UPDATE video_gallery SET v_title='$title', v_desc='$desc', id_sec='$id_sec' WHERE id=$id");
    }
    header("Location: video.php?status=updated");
}

// 3. ลบวิดีโอ
if (isset($_GET['delete'])) {
    $id = intval($_GET['delete']);
    $res = $mysqli->query("SELECT v_path FROM video_gallery WHERE id = $id");
    $row = $res->fetch_assoc();
    if (file_exists($row['v_path'])) unlink($row['v_path']);
    $mysqli->query("DELETE FROM video_gallery WHERE id = $id");
    header("Location: video.php?status=deleted");
}
?>