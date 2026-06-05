<?php
require_once('../ini/condb.php');
require_once('../ini/counter.php');
require_once('../ini/auth_check.php'); // ใช้ไฟล์เช็คสิทธิ์ส่วนกลาง

// 1. รับค่าประเภทระบบ (เช่น sap, cmms, ess) และการกระทำ
$sys = $_REQUEST['sys'] ?? ''; 
$action = $_POST['action'] ?? ($_GET['delete'] ? 'delete' : '');

// 2. กำหนดค่า Configuration ตามระบบที่ส่งมา
$config = [
    'sap'  => ['page' => 'sap.php',  'table' => 'sap_manual',  'dir' => '../uploads/sap/',  'file_input' => 'sap_file'],
    'cmms' => ['page' => 'cmms.php', 'table' => 'cmms_manual', 'dir' => '../uploads/cmms/', 'file_input' => 'cmms_file'],
    'dms'  => ['page' => 'dms.php',  'table' => 'dms_manual',  'dir' => '../uploads/dms/',  'file_input' => 'dms_file'],
    'ess'  => ['page' => 'ess.php',  'table' => 'ess_manual',  'dir' => '../uploads/ess/',  'file_input' => 'ess_file'],
    'po'   => ['page' => 'po.php',   'table' => 'po_manual',   'dir' => '../uploads/po/',   'file_input' => 'po_file']
];

if (!isset($config[$sys])) { exit("Invalid System Parameter"); }
$target = $config[$sys];

// 3. เช็คสิทธิ์การจัดการ
if (!check_permission($mysqli, $target['page'])) {
    header("Location: ../{$target['page']}?status=no_permission"); exit();
}

// 4. เริ่มการประมวลผล

// --- เพิ่มข้อมูล (Add) ---
if ($action == 'add') {
    $title = mysqli_real_escape_string($mysqli, $_POST['title']);
    $type = mysqli_real_escape_string($mysqli, $_POST['content_type']);
    $publisher = $_SESSION['admin_name'];
    $file_path = "";

    if (isset($_FILES[$target['file_input']]) && $_FILES[$target['file_input']]['error'] == 0) {
        if (!is_dir($target['dir'])) mkdir($target['dir'], 0777, true);
        $ext = pathinfo($_FILES[$target['file_input']]["name"], PATHINFO_EXTENSION);
        $filename = "MANUAL_" . time() . "_" . uniqid() . "." . $ext;
        if (move_uploaded_file($_FILES[$target['file_input']]["tmp_name"], $target['dir'] . $filename)) {
            $file_path = $target['dir'] . $filename;
        }
    }

    $sql = "INSERT INTO {$target['table']} (content_type, title, file_path, upload_date, publisher) 
            VALUES ('$type', '$title', '$file_path', NOW(), '$publisher')";
    $mysqli->query($sql);
    header("Location: ../{$target['page']}?status=success");
}

// --- แก้ไขข้อมูล (Edit/Update) ---
elseif ($action == 'update') {
    $id = intval($_POST['id']);
    $title = mysqli_real_escape_string($mysqli, $_POST['title']);
    $content_type = mysqli_real_escape_string($mysqli, $_POST['content_type']);
    
    if (isset($_FILES[$target['file_input']]) && $_FILES[$target['file_input']]['error'] == 0) {
        $new_name = "MANUAL_EDIT_" . time() . "." . pathinfo($_FILES[$target['file_input']]["name"], PATHINFO_EXTENSION);
        if (move_uploaded_file($_FILES[$target['file_input']]["tmp_name"], $target['dir'] . $new_name)) {
            // ลบไฟล์เก่า
            $res = $mysqli->query("SELECT file_path FROM {$target['table']} WHERE id = $id");
            $old = $res->fetch_assoc();
            if (!empty($old['file_path']) && file_exists($old['file_path'])) unlink($old['file_path']);
            
            $mysqli->query("UPDATE {$target['table']} SET title='$title', content_type='$content_type', file_path='".$target['dir'].$new_name."' WHERE id=$id");
        }
    } else {
        $mysqli->query("UPDATE {$target['table']} SET title='$title', content_type='$content_type' WHERE id=$id");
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