<?php
session_start();
require_once('../ini/condb.php');
require_once('../ini/auth_check.php'); 

// ตรวจสอบสิทธิ์การเข้าถึง
if (!isset($_SESSION['staff_id']) || (isset($_SESSION['can_manage']) && $_SESSION['can_manage'] != 1)) {
    die(json_encode(['status' => 'error', 'message' => 'Permission Denied']));
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = $_POST['action'] ?? '';

    // รับค่าต่างๆ มาใช้งาน
    $serial_no = $_POST['serial_no'] ?? null;
    $station_name = $_POST['station_name'];
    $location_building = $_POST['location_building'];
    $location_detail = $_POST['location_detail'];
    $is_fhc = $_POST['is_fhc'] ?? 0;
    $fhc_num = $_POST['fhc_num'] ?? null; // รับค่าหมายเลขตู้ FHC

    if ($action === 'add' || $action === 'update') {
        if (empty($station_name)) {
            die(json_encode(['status' => 'error', 'message' => 'กรุณาระบุชื่อสถานี']));
        }
        if (empty($location_building)) {
            die(json_encode(['status' => 'error', 'message' => 'กรุณาระบุชั้นที่ติดตั้ง']));
        }
        if (empty($serial_no)) {
            die(json_encode(['status' => 'error', 'message' => 'กรุณาเลือกหมายเลขถัง']));
        }
    }

    // 1. เพิ่มข้อมูลสถานที่ (Add)
    if ($action === 'add') {
        $install_date = $_POST['install_date'];
        $sql = "INSERT INTO fire_locations (serial_no, station_name, location_building, location_detail, is_fhc, fhc_num, install_date) VALUES (?, ?, ?, ?, ?, ?, ?)";
        $stmt = $mysqli->prepare($sql);
        // sssssis = string(4) + integer(1) + string(1) = 6 ตัว
        $stmt->bind_param("ssssiss", $serial_no, $station_name, $location_building, $location_detail, $is_fhc, $fhc_num, $install_date);
        
        if ($stmt->execute()) {
            echo json_encode(['status' => 'success']);
        } else {
            echo json_encode(['status' => 'error', 'message' => $mysqli->error]);
        }
    }

    // 2. แก้ไขข้อมูลสถานที่ (Update)
    if ($action === 'update') {
        $id = $_POST['id'];
        $install_date = $_POST['install_date'];
        $sql = "UPDATE fire_locations SET serial_no = ?, station_name = ?, location_building = ?, location_detail = ?, is_fhc = ?, fhc_num = ?, install_date = ? WHERE id = ?";
        $stmt = $mysqli->prepare($sql);
        $stmt->bind_param("ssssissi", $serial_no, $station_name, $location_building, $location_detail, $is_fhc, $fhc_num, $install_date, $id);

        if ($stmt->execute()) {
            echo json_encode(['status' => 'success']);
        } else {
            echo json_encode(['status' => 'error', 'message' => $mysqli->error]);
        }
    }

    // 3. ลบข้อมูลสถานที่ (Delete)
    if ($action === 'delete') {
        $id = $_POST['id'];
        $sql = "DELETE FROM fire_locations WHERE id = ?";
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