<?php
session_start();
require_once('../ini/condb.php');
require_once('../ini/counter.php');
require_once('../ini/auth_check.php'); // เรียกใช้ไฟล์เช็คสิทธิ์ส่วนกลาง

// 1. รับค่าและกำหนดตัวแปรพื้นฐาน
$type = $_REQUEST['type'] ?? 'pr';
$action = $_POST['action'] ?? ($_GET['delete'] ? 'delete' : '');

$config = [
    'pr'    => ['page' => 'news_pr.php',    'table' => 'news_pr',    'dir' => '../uploads/news_pr/'],
    'daily' => ['page' => 'news_daily.php', 'table' => 'news_daily', 'dir' => '../uploads/news_daily/'],
    'media' => ['page' => 'news_media.php', 'table' => 'news_media', 'dir' => '../uploads/news_media/']
];

// ตรวจสอบความถูกต้องของประเภทข่าว
if (!isset($config[$type])) {
    die("Error: Invalid type specified.");
}
$target = $config[$type];
$redirect_page = $target['page'];
$table_name    = $target['table'];
$upload_dir    = $target['dir'];

// ตรวจสอบสิทธิ์การจัดการ
if (!check_permission($mysqli, $redirect_page)) {
    header("Location: ../" . $redirect_page . "?status=no_permission");
    exit();
}

// 2. ฟังก์ชันจัดการไฟล์อัปโหลด
function uploadNewsFile($file_input, $target_dir, $prefix) {
    if (isset($_FILES[$file_input]) && $_FILES[$file_input]['error'] == 0) {
        if (!is_dir($target_dir)) mkdir($target_dir, 0777, true);
        $ext = pathinfo($_FILES[$file_input]["name"], PATHINFO_EXTENSION);
        $new_filename = $prefix . "_" . time() . "_" . uniqid() . "." . $ext;
        if (move_uploaded_file($_FILES[$file_input]["tmp_name"], $target_dir . $new_filename)) {
            return $target_dir . $new_filename;
        }
    }
    return null;
}

// 3. เริ่มการจัดการ (Add, Edit, Delete)

// --- เพิ่มข่าว (Add) ---
if ($action == 'add') {
    $title = mysqli_real_escape_string($mysqli, $_POST['title']);
    $publisher = mysqli_real_escape_string($mysqli, $_POST['publisher_name']);
    $file_path = uploadNewsFile('news_file', $upload_dir, strtoupper($type));

    $sql = "INSERT INTO $table_name (title, publisher_name, file_path, created_at) VALUES ('$title', '$publisher', '$file_path', NOW())";
    $mysqli->query($sql);
    header("Location: ../$redirect_page?status=success");
}

// --- แก้ไขข่าว (Edit) ---
elseif ($action == 'edit') {
    $id = intval($_POST['id']);
    $title = mysqli_real_escape_string($mysqli, $_POST['title']);
    $new_file = uploadNewsFile('news_file', $upload_dir, strtoupper($type));

    if ($new_file) {
        // ลบไฟล์เก่าก่อน
        $res = $mysqli->query("SELECT file_path FROM $table_name WHERE id = $id");
        $old = $res->fetch_assoc();
        if (!empty($old['file_path']) && file_exists($old['file_path'])) unlink($old['file_path']);
        
        $mysqli->query("UPDATE $table_name SET title='$title', file_path='$new_file' WHERE id=$id");
    } else {
        $mysqli->query("UPDATE $table_name SET title='$title' WHERE id=$id");
    }
    header("Location: ../$redirect_page?status=updated");
}

// --- ลบข่าว (Delete) ---
elseif ($action == 'delete') {
    $id = intval($_GET['delete']);
    $res = $mysqli->query("SELECT file_path FROM $table_name WHERE id = $id");
    $data = $res->fetch_assoc();
    if (!empty($data['file_path']) && file_exists($data['file_path'])) unlink($data['file_path']);
    
    $mysqli->query("DELETE FROM $table_name WHERE id = $id");
    header("Location: ../$redirect_page?status=deleted");
}
?>