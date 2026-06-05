<?php
session_start();
require_once('../ini/condb.php'); 
require_once('../ini/auth_check.php'); // เรียกใช้ไฟล์เช็คสิทธิ์ส่วนกลาง
header('Content-Type: application/json');

$action = $_REQUEST['action'] ?? '';

try {
    // 1. ส่วนการดึงข้อมูล (Fetch): ให้พนักงานทุกคนเข้าถึงได้
    if ($action == 'fetch') {
        $events = [];

        // ดึงกิจกรรมทั่วไปจากตาราง calendar
        $res1 = $mysqli->query("SELECT id, title, start_event AS start, end_event AS end FROM calendar");
        while($row = $res1->fetch_assoc()) {
            $events[] = [
                'id'    => 'cal_' . $row['id'],
                'db_id' => $row['id'],
                'title' => $row['title'],
                'start' => $row['start'],
                'end'   => $row['end'],
                'color' => '#3788d8',
                'type'  => 'event'
            ];
        }

        // ดึงวันหยุด & ชดเชยจากตาราง holidays
        $res2 = $mysqli->query("SELECT id, holiday_name, start_date, end_date, comp_date FROM holidays");
        while($row = $res2->fetch_assoc()) {
            if ($row['start_date'] != '0000-00-00') {
                $end = (!empty($row['end_date']) && $row['end_date'] != '0000-00-00') ? $row['end_date'] : $row['start_date'];
                $events[] = [
                    'id'     => 'hol_' . $row['id'],
                    'title'  => '🚩 ' . $row['holiday_name'],
                    'start'  => $row['start_date'],
                    'end'    => date('Y-m-d', strtotime($end . ' +1 day')), // FullCalendar ต้องการวันสิ้นสุด +1 วัน
                    'color'  => '#e74c3c',
                    'allDay' => true,
                    'type'   => 'holiday'
                ];
            }
            if (!empty($row['comp_date']) && $row['comp_date'] != '0000-00-00') {
                $events[] = [
                    'id'     => 'sub_' . $row['id'],
                    'title'  => '🔄 ชดเชย: ' . $row['holiday_name'],
                    'start'  => $row['comp_date'],
                    'color'  => '#f39c12',
                    'allDay' => true,
                    'type'   => 'holiday'
                ];
            }
        }
        echo json_encode($events);
        exit;
    }

    // --- ส่วนป้องกัน: สำหรับการจัดการข้อมูล (Add, Update, Delete) ---
    // ใช้ฟังก์ชัน check_permission เพื่อตรวจสอบสิทธิ์หน้า index.php
    if (!check_permission($mysqli, 'index.php')) { 
        echo json_encode(['status' => 'error', 'message' => 'No permission']);
        exit; 
    }

    // 2. เพิ่มกิจกรรม
    if ($action == 'add') {
        $stmt = $mysqli->prepare("INSERT INTO calendar (title, start_event, end_event) VALUES (?, ?, ?)");
        $stmt->bind_param("sss", $_POST['title'], $_POST['start'], $_POST['end']);
        echo json_encode(['status' => $stmt->execute() ? 'success' : 'error']);
    }

    // 3. แก้ไขชื่อ (Update Title)
    else if ($action == 'update') {
        $stmt = $mysqli->prepare("UPDATE calendar SET title = ? WHERE id = ?");
        $stmt->bind_param("si", $_POST['title'], $_POST['id']);
        echo json_encode(['status' => $stmt->execute() ? 'success' : 'error']);
    }

    // 4. แก้ไขวันที่ (Update Date - สำหรับ Drag & Drop)
    else if ($action == 'update_date') {
        $stmt = $mysqli->prepare("UPDATE calendar SET start_event = ?, end_event = ? WHERE id = ?");
        $stmt->bind_param("ssi", $_POST['start'], $_POST['end'], $_POST['id']);
        echo json_encode(['status' => $stmt->execute() ? 'success' : 'error']);
    }

    // 5. แก้ไขทั้งชื่อ วันที่ และเวลา (Update Full)
    else if ($action == 'update_full') {
        $stmt = $mysqli->prepare("UPDATE calendar SET title = ?, start_event = ?, end_event = ? WHERE id = ?");
        $stmt->bind_param("sssi", $_POST['title'], $_POST['start'], $_POST['end'], $_POST['id']);
        echo json_encode(['status' => $stmt->execute() ? 'success' : 'error']);
    }

    // 6. ลบกิจกรรม (Delete)
    else if ($action == 'delete') {
        $stmt = $mysqli->prepare("DELETE FROM calendar WHERE id = ?");
        $stmt->bind_param("i", $_POST['id']);
        echo json_encode(['status' => $stmt->execute() ? 'success' : 'error']);
    }

} catch (Exception $e) {
    echo json_encode(['status' => 'error', 'message' => $e->getMessage()]);
}
?>