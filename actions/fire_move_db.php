<?php
session_start();
require_once('../ini/condb.php');

// --- เพิ่มส่วนตรวจสอบสิทธิ์การเข้าถึง (Backend Protection) ---
if (!isset($_SESSION['staff_id']) || (isset($_SESSION['can_manage']) && $_SESSION['can_manage'] != 1)) {
    echo "<script>alert('Permission Denied: คุณไม่มีสิทธิ์ในการย้ายตำแหน่งถังดับเพลิง'); window.history.back();</script>";
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $serial = $_POST['serial_no'];
    $move_date = $_POST['move_date'];
    $station = $_POST['station'];
    $detail = $_POST['detail'];

    // 1. ดึงข้อมูลเก่า
    $old_data_query = "SELECT station_name, location_detail FROM fire_locations WHERE serial_no = ?";
    $stmt_old = $mysqli->prepare($old_data_query);
    $stmt_old->bind_param("s", $serial);
    $stmt_old->execute();
    $old_data = $stmt_old->get_result()->fetch_assoc();

    // 2. อัปเดตข้อมูลใหม่ (รวม previous)
    $sql = "UPDATE fire_locations SET 
            station_name=?, 
            location_detail=?, 
            previous_station=?, 
            previous_detail=? 
            WHERE serial_no=?";
    $stmt = $mysqli->prepare($sql);
    $stmt->bind_param("sssss", 
        $station, 
        $detail, 
        $old_data['station_name'], 
        $old_data['location_detail'], 
        $serial
    );

    // ทำการ execute เพียงครั้งเดียว
    if ($stmt->execute()) {
        // 3. บันทึกประวัติในตาราง log
        $remark = "ย้ายจาก: {$old_data['station_name']} ({$old_data['location_detail']}) -> ไปที่: $station ($detail)";
        $log_sql = "INSERT INTO fire_equipment_logs (equipment_id, action_type, checker_name, remark, check_date) VALUES (?, 'move', ?, ?, ?)";
        $log_stmt = $mysqli->prepare($log_sql);
        $staff_name = $_SESSION['staff_name'] ?? 'System';
        $log_stmt->bind_param("ssss", $serial, $staff_name, $remark, $move_date);
        $log_stmt->execute();

        echo "<script>alert('ย้ายถังสำเร็จ'); window.location='../fire_location.php';</script>";
    } else {
        echo "<script>alert('เกิดข้อผิดพลาดในการย้ายถัง'); window.history.back();</script>";
    }
}