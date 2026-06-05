<?php
session_start();
require_once('../ini/condb.php');
require_once('../ini/auth_check.php'); // ใช้ไฟล์สิทธิ์ส่วนกลาง

// เช็คสิทธิ์จัดการหน้า log.php
if (!$can_manage) {
    header("Location: ../log.php?status=no_permission");
    exit();
}

// 1. ฟังก์ชัน Import (นำ Title ออก)
if (isset($_POST['import_txt'])) {
    if ($_FILES['log_file']['error'] == 0) {
        $content = file_get_contents($_FILES['log_file']['tmp_name']);
        $sections = preg_split('/(?=\*.*Version\s*:)/', $content);
        foreach ($sections as $section) {
            $section = trim($section);
            if (empty($section)) continue;
            preg_match('/Version\s*:\s*([\d\.]+)/', $section, $version_match);
            $version = isset($version_match[1]) ? $version_match[1] : 'Unknown';
            $lines = explode("\n", $section);
            $clean_lines = [];
            foreach ($lines as $line) {
                $line = trim($line);
                if (stripos($line, 'Version') !== false || stripos($line, '@All') !== false || empty($line)) continue;
                $clean_lines[] = $line;
            }
            $body = mysqli_real_escape_string($mysqli, implode("\n", $clean_lines));
            $mysqli->query("INSERT INTO logs (log_version, log_content) VALUES ('$version', '$body')");
        }
    }
    header("Location: ../log.php?status=imported"); exit();
}

// 2. ฟังก์ชันเพิ่ม/แก้ไขข้อมูลผ่านหน้าเว็บ (ตัด Title ออก)
if (isset($_POST['add_log']) || isset($_POST['update_log'])) {
    $version = mysqli_real_escape_string($mysqli, $_POST['log_version']);
    $content = mysqli_real_escape_string($mysqli, $_POST['log_content']);
    if (isset($_POST['add_log'])) {
        $mysqli->query("INSERT INTO logs (log_version, log_content) VALUES ('$version', '$content')");
    } else {
        $id = intval($_POST['id']);
        $mysqli->query("UPDATE logs SET log_version='$version', log_content='$content' WHERE id=$id");
    }
    header("Location: ../log.php?status=success"); exit();
}

// 3. ฟังก์ชัน Delete และ Export
if (isset($_GET['delete'])) {
    $mysqli->query("DELETE FROM logs WHERE id=" . intval($_GET['delete']));
    header("Location: ../log.php?status=deleted"); exit();
}

if (isset($_GET['export']) && $_GET['export'] == 'txt') {
    $filename = "Update_Log_" . date('Ymd_His') . ".txt";
    header('Content-Type: text/plain; charset=utf-8');
    header('Content-Disposition: attachment; filename="' . $filename . '"');
    $res = $mysqli->query("SELECT * FROM logs ORDER BY id DESC");
    while ($row = $res->fetch_assoc()) {
        echo "*WEB Version : " . $row['log_version'] . "*\n\n" . $row['log_content'] . "\n--------------------------------------------------\n\n";
    }
    exit();
}
?>