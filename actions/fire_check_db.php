<?php
session_start();
require_once('../ini/condb.php');

if (!isset($_SESSION['staff_id']) && !isset($_SESSION['user_id']) && !isset($_SESSION['id'])) {
    die("Permission Denied: คุณไม่มีสิทธิ์เข้าถึงส่วนนี้");
}

if (isset($_POST['save_check']) || isset($_POST['update_check'])) {
    
    $equipment_id    = $_POST['equipment_id'];
    $station_name    = $_POST['station_name'];
    $equipment_type  = $_POST['display_type']; 
    $location_detail = $_POST['location_detail'];
    $checker_name    = $_POST['checker_name'];
    $recorder_name   = $_POST['recorder_name'] ?? ''; // รับค่าผู้บันทึก
    $user_remark     = $_POST['remark'];
    $check_date      = $_POST['check_date'];
    
    // ดึง ID ผู้ใช้จาก Session
    $checker_id      = $_SESSION['staff_id'] ?? $_SESSION['user_id'] ?? $_SESSION['id'] ?? 0;

    function handleMultipleUploadsArray() {
        $uploaded_images = [];
        if (isset($_FILES['check_images']) && !empty($_FILES['check_images']['name'][0])) {
            $upload_dir = "../uploads/fire_checks/";
            if (!is_dir($upload_dir)) mkdir($upload_dir, 0777, true);
            
            foreach ($_FILES['check_images']['name'] as $key => $name) {
                if ($_FILES['check_images']['error'][$key] == 0) {
                    $ext = pathinfo($name, PATHINFO_EXTENSION);
                    $new_name = "fire_chk_" . time() . "_" . $key . "." . $ext;
                    if (move_uploaded_file($_FILES['check_images']['tmp_name'][$key], $upload_dir . $new_name)) {
                        $uploaded_images[] = $new_name;
                    }
                }
            }
        }
        return $uploaded_images;
    }

    function checkStatus($val) { return (isset($val) && $val == 'ปกติ') ? 1 : 0; }

    $p_gauge  = checkStatus($_POST['pressure_gauge'] ?? null);
    $s_pin    = checkStatus($_POST['safety_pin'] ?? null);
    $h_cond   = checkStatus($_POST['hose_condition'] ?? null);
    $b_cond   = checkStatus($_POST['body_condition'] ?? null);
    $d_status = isset($_POST['door_status']) ? checkStatus($_POST['door_status']) : NULL;
    $v_status = isset($_POST['valve_status']) ? checkStatus($_POST['valve_status']) : NULL;
    $c_status = isset($_POST['clean_status']) ? checkStatus($_POST['clean_status']) : NULL;
    $disp_eq  = isset($_POST['dispenser_equip']) ? checkStatus($_POST['dispenser_equip']) : NULL;
    $h_stored = isset($_POST['hose_stored']) ? checkStatus($_POST['hose_stored']) : NULL;
    $s_ext    = isset($_POST['sticker_extinguisher']) ? checkStatus($_POST['sticker_extinguisher']) : NULL;
    $s_hose   = isset($_POST['sticker_hose']) ? checkStatus($_POST['sticker_hose']) : NULL;
    $s_noz    = isset($_POST['sticker_nozzle']) ? checkStatus($_POST['sticker_nozzle']) : NULL;

    if (isset($_POST['save_check'])) {
        
        $new_images = handleMultipleUploadsArray();
        $images_json = !empty($new_images) ? json_encode($new_images) : null;

        $sql = "INSERT INTO fire_equipment_logs 
                (equipment_id, station_name, equipment_type, location_detail, check_date, 
                 pressure_gauge, safety_pin, hose_condition, body_condition, door_status, 
                 valve_status, clean_status, dispenser_equip, hose_stored, sticker_extinguisher, 
                 sticker_hose, sticker_nozzle, checker_id, checker_name, recorder_name, remark, check_image) 
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                
        $stmt = $mysqli->prepare($sql);
        
        // 22 Parameters: 5s + 13i + 4s
        $stmt->bind_param("sssssiiiiiiiiiiiiissss", 
            $equipment_id, $station_name, $equipment_type, $location_detail, $check_date, 
            $p_gauge, $s_pin, $h_cond, $b_cond, $d_status, $v_status, $c_status, $disp_eq, $h_stored, 
            $s_ext, $s_hose, $s_noz, $checker_id, $checker_name, $recorder_name, $user_remark, $images_json
        );
        $status = "success";
        
    } else {
        
        $id = $_POST['id'];
        
        $existing_images = isset($_POST['existing_images']) ? json_decode($_POST['existing_images'], true) : [];
        if (!is_array($existing_images)) $existing_images = [];

        $new_images = handleMultipleUploadsArray();
        
        $final_images = array_merge($existing_images, $new_images);
        $images_json = !empty($final_images) ? json_encode($final_images) : null;

        $sql = "UPDATE fire_equipment_logs SET 
                equipment_id=?, station_name=?, equipment_type=?, location_detail=?, check_date=?, 
                pressure_gauge=?, safety_pin=?, hose_condition=?, body_condition=?, 
                door_status=?, valve_status=?, clean_status=?, dispenser_equip=?, hose_stored=?, 
                sticker_extinguisher=?, sticker_hose=?, sticker_nozzle=?, checker_name=?, recorder_name=?, remark=?, check_image=? 
                WHERE id=?";

        $stmt = $mysqli->prepare($sql);
        
        // 22 Parameters: 5s + 12i + 4s + 1i
        $types = "sssssiiiiiiiiiiiissssi";
        $stmt->bind_param($types,
            $equipment_id, $station_name, $equipment_type, $location_detail, $check_date, 
            $p_gauge, $s_pin, $h_cond, $b_cond, $d_status, $v_status, $c_status, $disp_eq, $h_stored, 
            $s_ext, $s_hose, $s_noz, $checker_name, $recorder_name, $user_remark, $images_json, $id
        );
        
        $status = "updated";
    }
    
    if (!$stmt->execute()) {
        die("บันทึกข้อมูลไม่สำเร็จ: " . $stmt->error);
    }
    
    header("Location: ../fire_check.php?status=$status");
    exit;
}

if (isset($_GET['delete'])) {
    $id = (int)$_GET['delete'];
    $mysqli->query("DELETE FROM fire_equipment_logs WHERE id = $id");
    header("Location: ../fire_check.php?status=deleted");
    exit;
}
?>