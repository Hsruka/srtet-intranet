<?php
session_start();
require_once('../ini/condb.php');
require_once('../ini/auth_check.php'); 

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = $_POST['action'] ?? '';

    // ฟังก์ชันจัดการอัปโหลดรูปภาพใหม่ให้ส่งกลับเป็น Array
    function handleMultipleUploadsArray() {
        $uploaded_images = [];
        if (isset($_FILES['images']) && !empty($_FILES['images']['name'][0])) {
            $upload_dir = "../uploads/fire_extinguishers/";
            if (!is_dir($upload_dir)) mkdir($upload_dir, 0777, true);
            
            foreach ($_FILES['images']['name'] as $key => $name) {
                if ($_FILES['images']['error'][$key] == 0) {
                    $ext = pathinfo($name, PATHINFO_EXTENSION);
                    $new_name = "fe_" . time() . "_" . $key . "." . $ext;
                    if (move_uploaded_file($_FILES['images']['tmp_name'][$key], $upload_dir . $new_name)) {
                        $uploaded_images[] = $new_name; 
                    }
                }
            }
        }
        return $uploaded_images;
    }

    function sanitizeDate($dateStr) {
        return !empty($dateStr) ? $dateStr : null;
    }

    // 1. เพิ่มข้อมูลใหม่ (Add)
    if ($action === 'add') {
        $serial_no = $_POST['serial_no'];
        $type = $_POST['type'];
        $size = $_POST['size'];
        $status = $_POST['status'] ?? 'available';
        
        $brand = $_POST['brand'] ?? null;
        $model = $_POST['model'] ?? null;
        $manufacturer = $_POST['manufacturer'] ?? null;
        
        $mfg_date = sanitizeDate($_POST['mfg_date'] ?? null);
        $warranty_start = sanitizeDate($_POST['warranty_start'] ?? null);
        $warranty_end = sanitizeDate($_POST['warranty_end'] ?? null);
        
        $new_images = handleMultipleUploadsArray(); 
        $images_json = !empty($new_images) ? json_encode($new_images) : null;

        $sql = "INSERT INTO fire_extinguishers 
                (serial_no, type, size, status, brand, model, manufacturer, mfg_date, warranty_start, warranty_end, images) 
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                
        $stmt = $mysqli->prepare($sql);
        $stmt->bind_param("ssdssssssss", $serial_no, $type, $size, $status, $brand, $model, $manufacturer, $mfg_date, $warranty_start, $warranty_end, $images_json);
        
        if ($stmt->execute()) {
            echo json_encode(['status' => 'success']);
        } else {
            echo json_encode(['status' => 'error', 'message' => $mysqli->error]);
        }
    }

    // 2. แก้ไขข้อมูล (Update)
    if ($action === 'update') {
        $id = $_POST['id'];
        $serial_no = $_POST['serial_no'];
        $type = $_POST['type'];
        $size = $_POST['size'];
        $status = $_POST['status'] ?? 'available'; 
        
        $brand = $_POST['brand'] ?? null;
        $model = $_POST['model'] ?? null;
        $manufacturer = $_POST['manufacturer'] ?? null;
        
        $mfg_date = sanitizeDate($_POST['mfg_date'] ?? null);
        $warranty_start = sanitizeDate($_POST['warranty_start'] ?? null);
        $warranty_end = sanitizeDate($_POST['warranty_end'] ?? null);

        // นำรูปภาพเก่าที่เหลือ (ที่ไม่ได้กดลบทิ้ง) มารวมกับรูปภาพใหม่ที่เพิ่งอัปโหลด
        $existing_images = isset($_POST['existing_images']) ? json_decode($_POST['existing_images'], true) : [];
        if (!is_array($existing_images)) $existing_images = [];

        $new_images = handleMultipleUploadsArray();
        
        // รวมอาร์เรย์รูปเก่ากับรูปใหม่
        $final_images = array_merge($existing_images, $new_images);
        $images_json = !empty($final_images) ? json_encode($final_images) : null;

        // บันทึกอัปเดตข้อมูล (อัปเดตช่องรูปภาพเสมอ)
        $sql = "UPDATE fire_extinguishers SET 
                serial_no=?, type=?, size=?, status=?, brand=?, model=?, manufacturer=?, mfg_date=?, warranty_start=?, warranty_end=?, images=? 
                WHERE id=?";
        $stmt = $mysqli->prepare($sql);
        $stmt->bind_param("ssdssssssssi", $serial_no, $type, $size, $status, $brand, $model, $manufacturer, $mfg_date, $warranty_start, $warranty_end, $images_json, $id);
        
        if ($stmt->execute()) {
            echo json_encode(['status' => 'success']);
        } else {
            echo json_encode(['status' => 'error', 'message' => $mysqli->error]);
        }
    }

    // 3. ลบข้อมูล (Delete)
    if ($action === 'delete') {
        $id = $_POST['id'];
        $sql = "DELETE FROM fire_extinguishers WHERE id = ?";
        $stmt = $mysqli->prepare($sql);
        $stmt->bind_param("i", $id);
        
        if ($stmt->execute()) {
            echo json_encode(['status' => 'success']);
        } else {
            echo json_encode(['status' => 'error', 'message' => $mysqli->error]);
        }
    }
}
?>