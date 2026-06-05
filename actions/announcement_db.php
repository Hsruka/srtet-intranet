<?php
session_start();
require_once('../ini/condb.php'); 
require_once('../ini/auth_check.php'); 
header('Content-Type: application/json');

$action = $_REQUEST['action'] ?? '';

// ตรวจสอบสิทธิ์ผ่านตัวแปรจาก auth_check.php
if (!$can_manage) { 
    echo json_encode(['status' => 'error', 'message' => 'No permission']); 
    exit(); 
}

try {
    if ($action == 'add_new' || $action == 'update_item') {
        $content = $_POST['content'];
        $file_name = null;

        if (isset($_FILES['file']) && $_FILES['file']['error'] == 0) {
            $target_dir = '../uploads/'; 
            if (!is_dir($target_dir)) mkdir($target_dir, 0777, true);
            
            $ext = pathinfo($_FILES['file']['name'], PATHINFO_EXTENSION);
            $file_name = 'ann_' . time() . '_' . uniqid() . '.' . $ext;
            
            if (move_uploaded_file($_FILES['file']['tmp_name'], $target_dir . $file_name)) {
                if ($action == 'update_item') {
                    $id = intval($_POST['id']);
                    $res = $mysqli->query("SELECT file_attachment FROM announcements WHERE id = $id");
                    $old = $res->fetch_assoc();
                    // ลบไฟล์เก่าทิ้งเมื่อมีการอัปโหลดไฟล์ใหม่ทับ
                    if (!empty($old['file_attachment']) && file_exists($target_dir . $old['file_attachment'])) {
                        unlink($target_dir . $old['file_attachment']);
                    }
                }
            }
        }

        if ($action == 'add_new') {
            $stmt = $mysqli->prepare("INSERT INTO announcements (content, file_attachment) VALUES (?, ?)");
            $stmt->bind_param("ss", $content, $file_name);
        } else {
            $id = intval($_POST['id']);
            if ($file_name) {
                $stmt = $mysqli->prepare("UPDATE announcements SET content = ?, file_attachment = ? WHERE id = ?");
                $stmt->bind_param("ssi", $content, $file_name, $id);
            } else {
                $stmt = $mysqli->prepare("UPDATE announcements SET content = ? WHERE id = ?");
                $stmt->bind_param("si", $content, $id);
            }
        }
        echo json_encode(['status' => $stmt->execute() ? 'success' : 'error']);
    } 
    else if ($action == 'delete_item') {
        $id = intval($_POST['id']);
        
        $res = $mysqli->query("SELECT file_attachment FROM announcements WHERE id = $id");
        $data = $res->fetch_assoc();
        if (!empty($data['file_attachment']) && file_exists('../uploads/' . $data['file_attachment'])) {
            unlink('../uploads/' . $data['file_attachment']);
        }
        
        $mysqli->query("DELETE FROM announcements WHERE id = $id");
        echo json_encode(['status' => 'success']);
    }
} catch (Exception $e) { 
    echo json_encode(['status' => 'error', 'message' => $e->getMessage()]); 
}
?>