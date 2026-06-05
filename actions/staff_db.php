<?php
session_start();
require_once('../ini/condb.php');
require_once('../ini/auth_check.php');

if (!$can_manage) {
    header("Location: ../staff.php?status=no_permission");
    exit();
}

// 1. ส่วนของการเพิ่มพนักงานใหม่
if (isset($_POST['add_staff'])) {
    $id_no = mysqli_real_escape_string($mysqli, $_POST['id_no']);
    $staff_name = mysqli_real_escape_string($mysqli, $_POST['staff_name']);
    $priority = intval($_POST['priority']);
    $position = mysqli_real_escape_string($mysqli, $_POST['position']);
    $position_th = mysqli_real_escape_string($mysqli, $_POST['position_th']);
    $dept = mysqli_real_escape_string($mysqli, $_POST['dept']);
    $id_sec = mysqli_real_escape_string($mysqli, $_POST['id_sec']);
    $sec_name = mysqli_real_escape_string($mysqli, $_POST['sec_name']);
    $division = mysqli_real_escape_string($mysqli, $_POST['division']);
    $work_group = mysqli_real_escape_string($mysqli, $_POST['work_group']);
    $email = mysqli_real_escape_string($mysqli, $_POST['email']);
    $tel = mysqli_real_escape_string($mysqli, $_POST['tel']);
    $password = mysqli_real_escape_string($mysqli, $_POST['password']);
    $assigned_group = mysqli_real_escape_string($mysqli, $_POST['assigned_group']);
    $rec_status = intval($_POST['rec_status']);
    $staff_status = intval($_POST['staff_status']);

    // จัดการรูปภาพ
    $staff_img = "";
    if (isset($_FILES['staff_img']) && $_FILES['staff_img']['error'] == 0) {
        $ext = pathinfo($_FILES['staff_img']['name'], PATHINFO_EXTENSION);
        $file_name = 'staff_' . time() . '.' . $ext;
        $target = '../images/staff/' . $file_name;
        if (move_uploaded_file($_FILES['staff_img']['tmp_name'], $target)) {
            $staff_img = 'images/staff/' . $file_name;
        }
    }

    $sql = "INSERT INTO staff (id_no, staff_name, priority, position, position_th, dept, id_sec, sec_name, division, work_group, email, tel, password, staff_img, assigned_group, rec_status, staff_status) 
            VALUES ('$id_no', '$staff_name', $priority, '$position', '$position_th', '$dept', '$id_sec', '$sec_name', '$division', '$work_group', '$email', '$tel', '$password', '$staff_img', '$assigned_group', $rec_status, $staff_status)";

    if ($mysqli->query($sql)) {
        header("Location: ../staff.php?status=success");
    } else {
        header("Location: ../staff.php?status=error");
    }
    exit();
}

// 2. ส่วนของการแก้ไขข้อมูล (จุดที่มีปัญหา)
if (isset($_POST['edit_staff'])) {
    $id = intval($_POST['id']);
    $id_no = mysqli_real_escape_string($mysqli, $_POST['id_no']);
    $staff_name = mysqli_real_escape_string($mysqli, $_POST['staff_name']);
    $priority = intval($_POST['priority']);
    $position = mysqli_real_escape_string($mysqli, $_POST['position']);
    $position_th = mysqli_real_escape_string($mysqli, $_POST['position_th']);
    $dept = mysqli_real_escape_string($mysqli, $_POST['dept']);
    $id_sec = mysqli_real_escape_string($mysqli, $_POST['id_sec']);
    $sec_name = mysqli_real_escape_string($mysqli, $_POST['sec_name']);
    $division = mysqli_real_escape_string($mysqli, $_POST['division']);
    $work_group = mysqli_real_escape_string($mysqli, $_POST['work_group']);
    $email = mysqli_real_escape_string($mysqli, $_POST['email']);
    $tel = mysqli_real_escape_string($mysqli, $_POST['tel']);
    $password = mysqli_real_escape_string($mysqli, $_POST['password']);
    $assigned_group = mysqli_real_escape_string($mysqli, $_POST['assigned_group']);
    $rec_status = intval($_POST['rec_status']);
    $staff_status = intval($_POST['staff_status']);

    $update_img = "";
    if (isset($_FILES['staff_img']) && $_FILES['staff_img']['error'] == 0) {
        $ext = pathinfo($_FILES['staff_img']['name'], PATHINFO_EXTENSION);
        $file_name = 'staff_' . time() . '.' . $ext;
        $target = '../images/staff/' . $file_name;
        if (move_uploaded_file($_FILES['staff_img']['tmp_name'], $target)) {
            $new_img_path = 'images/staff/' . $file_name;
            $update_img = ", staff_img = '$new_img_path'";
        }
    }

    $sql = "UPDATE staff SET 
            id_no = '$id_no', 
            staff_name = '$staff_name', 
            priority = $priority, 
            position = '$position', 
            position_th = '$position_th', 
            dept = '$dept', 
            id_sec = '$id_sec', 
            sec_name = '$sec_name', 
            division = '$division', 
            work_group = '$work_group', 
            email = '$email', 
            tel = '$tel', 
            password = '$password', 
            assigned_group = '$assigned_group',
            rec_status = $rec_status,
            staff_status = $staff_status
            $update_img
            WHERE id = $id";

    if ($mysqli->query($sql)) {
        header("Location: ../staff.php?status=updated");
    } else {
        header("Location: ../staff.php?status=error");
    }
    exit();
}

// 3. ส่วนของการลบพนักงาน
if (isset($_GET['delete'])) {
    $id = intval($_GET['delete']);
    
    // อัปเดตสถานะ rec_status เป็น 0 (ลาออก) แทนการลบทิ้งจริง
    $sql = "UPDATE staff SET rec_status = 0 WHERE id = $id";
    
    if ($mysqli->query($sql)) {
        // เมื่อสำเร็จ ให้ส่งกลับหน้าหลักพร้อมแจ้งสถานะ deleted
        header("Location: ../staff.php?status=deleted");
    } else {
        header("Location: ../staff.php?status=error");
    }
    exit(); // จบการทำงานที่นี่
}
?>