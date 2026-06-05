<?php
session_start();
require_once('../ini/condb.php');
require_once('../ini/auth_check.php');

if (!$can_manage) {
    header("Location: ../it_manual.php?status=no_permission");
    exit();
}

// 1. ส่วนของการเพิ่มคู่มือใหม่
if (isset($_POST['add_manual'])) {
    $subject = mysqli_real_escape_string($mysqli, $_POST['subject']);
    $publisher_name = mysqli_real_escape_string($mysqli, $_POST['publisher_name']);
    $file_path = "";

    if (isset($_FILES['manual_file']) && $_FILES['manual_file']['error'] == 0) {
        $target_dir = "../uploads/it_manual/"; // ถอยหลังออกไปเก็บที่ root
        if (!is_dir($target_dir)) mkdir($target_dir, 0777, true);
        
        // ตั้งชื่อไฟล์ใหม่เพื่อป้องกันการซ้ำ
        $ext = pathinfo($_FILES["manual_file"]["name"], PATHINFO_EXTENSION);
        $new_filename = "MANUAL_ADD_" . time() . "_" . uniqid() . "." . $ext;
        $target_file = $target_dir . $new_filename;
        
        if (move_uploaded_file($_FILES["manual_file"]["tmp_name"], $target_file)) {
            // บันทึกลง DB โดยไม่มี ../ เพื่อให้หน้า it_manual.php เรียกใช้งานได้ทันที
            $file_path = "uploads/it_manual/" . $new_filename;
        }
    }

    $sql = "INSERT INTO it_manual (subject, created_at, publisher_name, file_path) VALUES ('$subject', NOW(), '$publisher_name', '$file_path')";
    if ($mysqli->query($sql)) {
        header("Location: ../it_manual.php?status=success");
    } else {
        header("Location: ../it_manual.php?status=error");
    }
    exit();
}

// 2. ส่วนของการแก้ไขข้อมูล
if (isset($_POST['edit_manual'])) {
    $id = intval($_POST['id']);
    $subject = mysqli_real_escape_string($mysqli, $_POST['subject']);
    
    if (isset($_FILES['manual_file']) && $_FILES['manual_file']['error'] == 0) {
        $target_dir = "../uploads/it_manual/";
        $ext = pathinfo($_FILES["manual_file"]["name"], PATHINFO_EXTENSION);
        $new_file_name = "MANUAL_EDIT_" . time() . "_" . uniqid() . "." . $ext;
        $target_file = $target_dir . $new_file_name;
        
        if (move_uploaded_file($_FILES["manual_file"]["tmp_name"], $target_file)) {
            // ลบไฟล์เก่าออกจาก Server
            $res = $mysqli->query("SELECT file_path FROM it_manual WHERE id = $id");
            $old = $res->fetch_assoc();
            if (!empty($old['file_path']) && file_exists('../' . $old['file_path'])) {
                unlink('../' . $old['file_path']);
            }
            
            $db_path = "uploads/it_manual/" . $new_file_name;
            $mysqli->query("UPDATE it_manual SET subject='$subject', file_path='$db_path' WHERE id=$id");
            header("Location: ../it_manual.php?status=success");
        } else {
            header("Location: ../it_manual.php?status=error");
        }
    } else {
        $mysqli->query("UPDATE it_manual SET subject='$subject' WHERE id=$id");
        header("Location: ../it_manual.php?status=success");
    }
    exit();
}

// 3. ส่วนของการลบข้อมูล
if (isset($_GET['delete'])) {
    $id = intval($_GET['delete']);
    
    // ดึงข้อมูลเพื่อลบไฟล์จริงออกจาก Server ก่อนลบ record
    $res = $mysqli->query("SELECT file_path FROM it_manual WHERE id = $id");
    $data = $res->fetch_assoc();
    
    if (!empty($data['file_path']) && file_exists('../' . $data['file_path'])) {
        unlink('../' . $data['file_path']);
    }
    
    if ($mysqli->query("DELETE FROM it_manual WHERE id = $id")) {
        header("Location: ../it_manual.php?status=deleted");
    } else {
        header("Location: ../it_manual.php?status=error");
    }
    exit();
}
?>