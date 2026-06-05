<?php
session_start();
require_once('../ini/condb.php'); 
require_once('../ini/auth_check.php'); 
header('Content-Type: application/json');

$action = $_POST['action'] ?? '';

if (!$can_manage) { 
    echo json_encode(['status' => 'error', 'message' => 'No permission']); 
    exit(); 
}

try {
    // --- เพิ่ม Banner ใหม่ ---
    if ($action == 'add') {
        $file = $_FILES['file'];
        $target_dir = "../images/banner/";
        
        if (!is_dir($target_dir)) mkdir($target_dir, 0777, true);

        $file_name = time() . '_' . basename($file["name"]);
        $target_file = $target_dir . $file_name;
        
        $db_path = "images/banner/" . $file_name;

        if (move_uploaded_file($file["tmp_name"], $target_file)) {
            // 1. หาค่า sort_order ที่สูงที่สุดในปัจจุบัน
            $res_max = $mysqli->query("SELECT MAX(sort_order) as max_order FROM banners");
            $row_max = $res_max->fetch_assoc();
            $next_order = ($row_max['max_order'] ?? 0) + 1; // ถ้าไม่มีข้อมูลเลยจะเริ่มที่ 1

            // 2. บันทึกข้อมูลพร้อมเลขลำดับใหม่
            $stmt = $mysqli->prepare("INSERT INTO banners (file_path, banner_type, is_active, sort_order) VALUES (?, 'image', 1, ?)");
            $stmt->bind_param("si", $db_path, $next_order);
            
            if ($stmt->execute()) {
                echo json_encode(['status' => 'success']);
            } else {
                echo json_encode(['status' => 'error', 'message' => $mysqli->error]);
            }
            $stmt->close();
        } else {
            echo json_encode(['status' => 'error', 'message' => 'Upload failed']);
        }
        exit();
    } 

    // --- เปิด/ปิด สถานะ Banner ---
    elseif ($action == 'toggle_status') {
        $id = intval($_POST['id']);
        $status = intval($_POST['status']);
        $mysqli->query("UPDATE banners SET is_active = $status WHERE id = $id");
        echo json_encode(['status' => 'success']);
    } 

    // --- ลบ Banner ---
    elseif ($action == 'delete') {
        $id = intval($_POST['id']);
        
        // ดึงพาธไฟล์มาลบในเครื่อง
        $res = $mysqli->query("SELECT file_path FROM banners WHERE id = $id");
        $row = $res->fetch_assoc();
        
        if ($row) {
            $real_path = "../" . $row['file_path'];
            if (file_exists($real_path)) {
                unlink($real_path);
            }
            $mysqli->query("DELETE FROM banners WHERE id = $id");
            echo json_encode(['status' => 'success']);
        }
    }

    elseif ($action == 'update_order') {
        $id = intval($_POST['id']);
        $sort_order = intval($_POST['sort_order']);
        
        $stmt = $mysqli->prepare("UPDATE banners SET sort_order = ? WHERE id = ?");
        $stmt->bind_param("ii", $sort_order, $id);
        
        if ($stmt->execute()) {
            echo json_encode(['status' => 'success']);
        } else {
            echo json_encode(['status' => 'error', 'message' => $mysqli->error]);
        }
        $stmt->close();
        exit();
    }

} catch (Exception $e) {
    echo json_encode(['status' => 'error', 'message' => $e->getMessage()]);
}
?>