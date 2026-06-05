<?php
session_start();
require_once('../ini/condb.php');
require_once('../ini/counter.php');
require_once('../ini/auth_check.php'); 

// 1. รับค่าประเภทฝ่าย (เช่น afd, cbd, sqd) และการกระทำ
$dept   = $_REQUEST['dept'] ?? ''; 
$action = $_POST['action'] ?? ($_GET['delete'] ? 'delete' : '');

// 2. ตารางกำหนดค่า (Configuration)
$config = [
    'afd' => ['page' => 'afd.php', 'table' => 'afd_documents', 'dir' => '../uploads/afd/'],
    'cbd' => ['page' => 'cbd.php', 'table' => 'cbd_documents', 'dir' => '../uploads/cbd/'],
    'cid' => ['page' => 'cid.php', 'table' => 'cid_documents', 'dir' => '../uploads/cid/'],
    'erd' => ['page' => 'erd.php', 'table' => 'erd_documents', 'dir' => '../uploads/erd/'],
    'exd' => ['page' => 'exd.php', 'table' => 'exd_documents', 'dir' => '../uploads/exd/'],
    'hcd' => ['page' => 'hcd.php', 'table' => 'hcd_documents', 'dir' => '../uploads/hcd/'],
    'iad' => ['page' => 'iad.php', 'table' => 'iad_documents', 'dir' => '../uploads/iad/'],
    'mcd' => ['page' => 'mcd.php', 'table' => 'mcd_documents', 'dir' => '../uploads/mcd/'],
    'opd' => ['page' => 'opd.php', 'table' => 'opd_documents', 'dir' => '../uploads/opd/'],
    'pcd' => ['page' => 'pcd.php', 'table' => 'pcd_documents', 'dir' => '../uploads/pcd/'],
    'sqd' => ['page' => 'sqd.php', 'table' => 'sqd_documents', 'dir' => '../uploads/sqd/'],
    'sod' => ['page' => 'sod.php', 'table' => 'sod_documents', 'dir' => '../uploads/sod/'],
    'scm' => ['page' => 'scm.php', 'table' => 'scm_documents', 'dir' => '../uploads/scm/']
];

// ตรวจสอบว่ามีการส่งค่า dept มาถูกต้องหรือไม่
if (empty($dept) || !isset($config[$dept])) { 
    die("Error: ไม่พบรหัสแผนกที่ระบุ (Dept: '$dept') กรุณาตรวจสอบการส่งค่าจากฟอร์ม"); 
}

$target = $config[$dept];

// 3. เช็คสิทธิ์การจัดการ
if (!check_permission($mysqli, $target['page'])) {
    header("Location: ../" . $target['page'] . "?status=no_permission");
    exit();
}

// 4. เริ่มการประมวลผล

// --- เพิ่มข้อมูล (Add) ---
if ($action == 'add') {
    $subject   = mysqli_real_escape_string($mysqli, $_POST['subject']);
    $doc_type  = mysqli_real_escape_string($mysqli, $_POST['doc_type']);
    $publisher = mysqli_real_escape_string($mysqli, $_POST['publisher_name']);
    $file_path = "";

    if (isset($_FILES['pdf_file']) && $_FILES['pdf_file']['error'] == 0) {
        if (!is_dir($target['dir'])) mkdir($target['dir'], 0777, true);
        $new_name = strtoupper($dept)."_".time().".".pathinfo($_FILES["pdf_file"]["name"], PATHINFO_EXTENSION);
        if (move_uploaded_file($_FILES["pdf_file"]["tmp_name"], $target['dir'] . $new_name)) {
            $file_path = $target['dir'] . $new_name;
        }
    }
    $sql = "INSERT INTO {$target['table']} (doc_type, subject, publish_date, publisher_name, file_path) 
            VALUES ('$doc_type', '$subject', NOW(), '$publisher', '$file_path')";
    $mysqli->query($sql);
    header("Location: ../{$target['page']}?status=success");
} 

// --- แก้ไขข้อมูล (Edit) ---
elseif ($action == 'edit') {
    $id       = intval($_POST['id']);
    $subject  = mysqli_real_escape_string($mysqli, $_POST['subject']);
    $doc_type = mysqli_real_escape_string($mysqli, $_POST['doc_type']);
    
    if (isset($_FILES['pdf_file']) && $_FILES['pdf_file']['error'] == 0) {
        $new_name = strtoupper($dept)."_EDIT_".time().".".pathinfo($_FILES["pdf_file"]["name"], PATHINFO_EXTENSION);
        if (move_uploaded_file($_FILES["pdf_file"]["tmp_name"], $target['dir'] . $new_name)) {
            // ลบไฟล์เก่า
            $res = $mysqli->query("SELECT file_path FROM {$target['table']} WHERE id = $id");
            $old = $res->fetch_assoc();
            if (!empty($old['file_path']) && file_exists($old['file_path'])) unlink($old['file_path']);
            
            $mysqli->query("UPDATE {$target['table']} SET subject='$subject', doc_type='$doc_type', file_path='".$target['dir'].$new_name."' WHERE id=$id");
        }
    } else {
        $mysqli->query("UPDATE {$target['table']} SET subject='$subject', doc_type='$doc_type' WHERE id=$id");
    }
    header("Location: ../{$target['page']}?status=updated");
} 

// --- ลบข้อมูล (Delete) ---
elseif ($action == 'delete') {
    $id = intval($_GET['delete']);
    $res = $mysqli->query("SELECT file_path FROM {$target['table']} WHERE id = $id");
    $data = $res->fetch_assoc();
    if (!empty($data['file_path']) && file_exists($data['file_path'])) unlink($data['file_path']);
    
    $mysqli->query("DELETE FROM {$target['table']} WHERE id = $id");
    header("Location: ../{$target['page']}?status=deleted");
}
?>