<?php
session_start();
require_once('ini/condb.php');
require_once __DIR__ . '/vendor/autoload.php';

use PhpOffice\PhpSpreadsheet\IOFactory;

if (isset($_POST['import_submit'])) {
    
    if (!isset($_FILES['import_file']) || $_FILES['import_file']['error'] !== UPLOAD_ERR_OK) {
        die("<script>alert('กรุณาเลือกไฟล์ก่อนกดนำเข้าข้อมูล'); window.history.back();</script>");
    }

    $fileTmpPath = $_FILES['import_file']['tmp_name'];
    
    try {
        $spreadsheet = IOFactory::load($fileTmpPath);
        $sheetData = $spreadsheet->getActiveSheet()->toArray();

        $import_count = 0;
        $update_count = 0;

        foreach ($sheetData as $index => $row) {
            // 1. เริ่มอ่านที่แถว 5 (Index 4) ตามโครงสร้างไฟล์ Excel ของคุณ
            if ($index < 4) continue;

            // 2. ตรวจสอบรหัสพนักงาน (Col C / Index 2) ถ้าว่างให้ข้าม
            if (empty($row[2])) continue;

            // 3. รวมชื่อพนักงานจาก Col D, E, F (คำนำหน้า, ชื่อ, นามสกุล)
            // Index 3 = คำนำหน้า, Index 4 = ชื่อ, Index 5 = นามสกุล
            $full_name = trim($row[3]) . trim($row[4]) . " " . trim($row[5]);
            $staff_name = mysqli_real_escape_string($mysqli, $full_name);

            // 4. แมปข้อมูลคอลัมน์อื่นๆ ตามไฟล์ CSV ที่ส่งมา
            $priority    = mysqli_real_escape_string($mysqli, $row[1]);  // Col B: Priority
            $id_no       = mysqli_real_escape_string($mysqli, $row[2]);  // Col C: รหัสพนักงาน
            $position    = mysqli_real_escape_string($mysqli, $row[6]);  // Col G: ตำแหน่ง
            $position_th = mysqli_real_escape_string($mysqli, $row[7]);  // Col H: ตัวย่อตำแหน่ง
            $sec_name    = mysqli_real_escape_string($mysqli, $row[8]);  // Col I: แผนก (ไทย)
            $dept        = mysqli_real_escape_string($mysqli, $row[9]);  // Col J: ส่วน (ไทย)
            $division    = mysqli_real_escape_string($mysqli, $row[10]); // Col K: ฝ่าย
            $work_group  = mysqli_real_escape_string($mysqli, $row[11]); // Col L: กลุ่มสายงาน
            $id_sec      = mysqli_real_escape_string($mysqli, $row[12]); // Col M: รหัสแผนกย่อ

            // 5. ตรวจสอบและบันทึกข้อมูล
            $check = $mysqli->query("SELECT id FROM staff WHERE id_no = '$id_no'");

            if ($check && $check->num_rows > 0) {
                // อัปเดตข้อมูลเดิม
                $sql = "UPDATE staff SET 
                priority = '$priority',
                staff_name = '$staff_name', 
                position = '$position',
                position_th = '$position_th', 
                dept = '$dept', 
                sec_name = '$sec_name',
                division = '$division',
                work_group = '$work_group',
                id_sec = '$id_sec',
                password = '1234567890' 
                WHERE id_no = '$id_no'";
                $mysqli->query($sql);
                $update_count++;
            } else {
                // เพิ่มข้อมูลใหม่
                $sql = "INSERT INTO staff (priority, id_no, staff_name, position, position_th, dept, sec_name, division, work_group, id_sec, password) 
                VALUES ('$priority', '$id_no', '$staff_name', '$position', '$position_th', '$dept', '$sec_name', '$division', '$work_group', '$id_sec', '1234567890')";
                $mysqli->query($sql);
                $import_count++;
            }
        }

        echo "<script>
                alert('นำเข้าข้อมูลสำเร็จ!\\nเพิ่มใหม่: $import_count รายการ\\nอัปเดตข้อมูลเดิม: $update_count รายการ');
                window.location.href='staff.php';
              </script>";

    } catch (Exception $e) {
        echo "เกิดข้อผิดพลาดในการอ่านไฟล์: " . $e->getMessage();
    }
}