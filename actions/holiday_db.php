<?php
session_start();
// แก้ไข Path ให้ถูกต้องสำหรับไฟล์ในโฟลเดอร์ actions/
require_once('../ini/condb.php');
require_once('../ini/auth_check.php'); 

// เช็คสิทธิ์ก่อนเริ่มทำงาน
if (!$can_manage) {
    header("Location: ../holiday.php?status=no_permission");
    exit();
}

function thai_date_full($date) {
    if (empty($date) || $date == '0000-00-00') return "";
    $thai_months = [
        1 => "มกราคม", 2 => "กุมภาพันธ์", 3 => "มีนาคม", 4 => "เมษายน",
        5 => "พฤษภาคม", 6 => "มิถุนายน", 7 => "กรกฎาคม", 8 => "สิงหาคม",
        9 => "กันยายน", 10 => "ตุลาคม", 11 => "พฤศจิกายน", 12 => "ธันวาคม"
    ];
    $thai_days = ["อาทิตย์", "จันทร์", "อังคาร", "พุธ", "พฤหัสบดี", "ศุกร์", "เสาร์"];
    
    $time = strtotime($date);
    $d = date('w', $time);
    $j = date('j', $time);
    $m = date('n', $time);
    $y = date('Y', $time) + 543;
    
    return "วัน" . $thai_days[$d] . "ที่ " . $j . " " . $thai_months[$m] . " " . $y;
}

// ลบหลายรายการพร้อมกัน (Bulk Delete)
if (isset($_POST['bulk_delete']) && isset($_POST['ids'])) {
    $ids = $_POST['ids'];
    $id_list = implode(',', array_map('intval', $ids)); 
    
    $sql = "DELETE FROM holidays WHERE id IN ($id_list)";
    if ($mysqli->query($sql)) {
        header("Location: ../holiday.php?status=deleted");
    } else {
        echo "Error: " . $mysqli->error;
    }
    exit();
}

// เพิ่มข้อมูล
if (isset($_POST['add_holiday'])) {
    $name = mysqli_real_escape_string($mysqli, $_POST['holiday_name']);
    $start = $_POST['start_date'];
    $end = $_POST['end_date'];
    $comp_date = $_POST['comp_date'];

    if (empty($end) || $start == $end) {
        $date_text = thai_date_full($start);
    } else {
        $date_text = thai_date_full($start) . " - " . thai_date_full($end);
    }
    
    $comp_text = !empty($comp_date) ? "ชดเชย" . thai_date_full($comp_date) : "";

    $sql = "INSERT INTO holidays (holiday_name, holiday_date_text, compensation_text, start_date, end_date, comp_date) 
            VALUES ('$name', '$date_text', '$comp_text', '$start', '$end', '$comp_date')";
    
    $mysqli->query($sql);
    header("Location: ../holiday.php?status=success");
    exit();
}

// แก้ไขข้อมูล
if (isset($_POST['update_holiday'])) {
    $id = intval($_POST['holiday_id']);
    $name = mysqli_real_escape_string($mysqli, $_POST['holiday_name']);
    $start = $_POST['start_date'];
    $end = $_POST['end_date'];
    $comp_date = $_POST['comp_date'];

    if (empty($end) || $start == $end) {
        $date_text = thai_date_full($start);
    } else {
        $date_text = thai_date_full($start) . " - " . thai_date_full($end);
    }
    
    $comp_text = !empty($comp_date) ? "ชดเชย" . thai_date_full($comp_date) : "";

    $sql = "UPDATE holidays SET 
            holiday_name = '$name', 
            holiday_date_text = '$date_text', 
            compensation_text = '$comp_text',
            start_date = '$start',
            end_date = '$end',
            comp_date = '$comp_date'
            WHERE id = $id";
            
    $mysqli->query($sql);
    header("Location: ../holiday.php?status=updated");
    exit();
}

// ลบข้อมูลรายบุคคล
if (isset($_GET['delete'])) {
    $id = intval($_GET['delete']);
    $mysqli->query("DELETE FROM holidays WHERE id = $id");
    header("Location: ../holiday.php?status=deleted");
    exit();
}
?>