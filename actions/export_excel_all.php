<?php
session_start();
require_once('../ini/condb.php');

// เรียกใช้งานไลบรารี PhpSpreadsheet
require_once '../vendor/autoload.php';

use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use PhpOffice\PhpSpreadsheet\Style\Alignment;
use PhpOffice\PhpSpreadsheet\Style\Border;
use PhpOffice\PhpSpreadsheet\Style\Fill;

// ตรวจสอบสิทธิ์
if (!isset($_SESSION['staff_id']) || (isset($_SESSION['can_manage']) && $_SESSION['can_manage'] != 1)) {
    die("Permission Denied: คุณไม่มีสิทธิ์ดาวน์โหลดไฟล์นี้");
}

$type = $_GET['type'] ?? 'ALL'; // เปลี่ยนค่าเริ่มต้นเป็น ALL
$station = isset($_GET['station']) ? $mysqli->real_escape_string($_GET['station']) : 'ALL';
$year = isset($_GET['year']) ? $mysqli->real_escape_string($_GET['year']) : date('Y');

$start = $_GET['start'] ?? '';
$end = $_GET['end'] ?? '';
$date_condition = "";
if (!empty($start) && !empty($end)) {
    $date_condition = " AND check_date BETWEEN '$start' AND '$end' ";
} else {
    $date_condition = " AND YEAR(check_date) = '$year' ";
}

function formatCheck($val) {
    if ($val === null || $val === '') return '-';
    return $val == 1 ? '/' : 'X';
}

$spreadsheet = new Spreadsheet();
$spreadsheet->getDefaultStyle()->getFont()->setName('Sarabun')->setSize(12);

$sheetIndex = 0; // ตัวแปรสำหรับนับจำนวนแท็บ (Sheet)

// ==========================================
// ส่วนที่ 1: สำหรับส่งออก ถังดับเพลิงปกติ
// ==========================================
// แก้ไขให้ทำงานเมื่อเลือก FE หรือเลือก ALL
if ($type === 'FE' || $type === 'ALL') {
    if ($sheetIndex > 0) { $spreadsheet->createSheet(); }
    $spreadsheet->setActiveSheetIndex($sheetIndex);
    $sheet = $spreadsheet->getActiveSheet();
    $sheet->setTitle('Fire Extinguisher'); // ตั้งชื่อแท็บที่ 1
    
    $rowNum = 1;
    $has_data_fe = false;
    
    $where_station = ($station !== 'ALL') ? " AND fl.station_name = '$station' " : "";
    $eq_query = $mysqli->query("SELECT fe.serial_no, fe.type, fl.station_name, fl.location_detail 
                                FROM fire_extinguishers fe 
                                LEFT JOIN fire_locations fl ON fe.serial_no = fl.serial_no 
                                WHERE (fl.is_fhc != 1 OR fl.is_fhc IS NULL) $where_station
                                GROUP BY fe.serial_no 
                                ORDER BY fl.station_name ASC, fe.serial_no ASC");
    
    if ($eq_query && $eq_query->num_rows > 0) {
        $sheet->getColumnDimension('A')->setWidth(15);
        $sheet->getColumnDimension('B')->setWidth(12);
        $sheet->getColumnDimension('C')->setWidth(12);
        $sheet->getColumnDimension('D')->setWidth(12);
        $sheet->getColumnDimension('E')->setWidth(15);
        $sheet->getColumnDimension('F')->setWidth(25);
        $sheet->getColumnDimension('G')->setWidth(30);

        while ($eq = $eq_query->fetch_assoc()) {
            $eq_id = $eq['serial_no'];
            $logs = [];
            $lq = $mysqli->query("SELECT * FROM fire_equipment_logs WHERE equipment_id = '$eq_id' $date_condition ORDER BY check_date ASC");
            if ($lq) { while ($r = $lq->fetch_assoc()) { $logs[] = $r; } }
            
            if (empty($logs)) continue; 
            $has_data_fe = true;
            
            $st_name = $eq['station_name'] ?? '-';
            $loc_det = $eq['location_detail'] ?? '-';
            $eq_type = $eq['type'] ?? '-';

            $sheet->mergeCells("A{$rowNum}:G{$rowNum}");
            $sheet->setCellValue("A{$rowNum}", "FM-STD-037 Rev. 00 Eff. Date: 30/04/2569");
            $sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_RIGHT);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:G{$rowNum}");
            $sheet->setCellValue("A{$rowNum}", "SRTET");
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true)->setSize(22);
            $sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:G{$rowNum}");
            $sheet->setCellValue("A{$rowNum}", "แบบฟอร์มตรวจเช็คอุปกรณ์ดับเพลิง (Fire Extinguisher Checklist)");
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true)->setSize(14);
            $sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:B{$rowNum}"); $sheet->setCellValue("A{$rowNum}", "หมายเลขถังดับเพลิง :");
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true);
            $sheet->mergeCells("C{$rowNum}:D{$rowNum}"); $sheet->setCellValue("C{$rowNum}", $eq_id);
            
            $sheet->setCellValue("E{$rowNum}", "สถานี :");
            $sheet->getStyle("E{$rowNum}")->getFont()->setBold(true);
            $sheet->mergeCells("F{$rowNum}:G{$rowNum}"); $sheet->setCellValue("F{$rowNum}", $st_name);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:B{$rowNum}"); $sheet->setCellValue("A{$rowNum}", "ประเภทถังดับเพลิง :");
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true);
            $sheet->mergeCells("C{$rowNum}:D{$rowNum}"); $sheet->setCellValue("C{$rowNum}", $eq_type);
            
            $sheet->setCellValue("E{$rowNum}", "จุดติดตั้ง :");
            $sheet->getStyle("E{$rowNum}")->getFont()->setBold(true);
            $sheet->mergeCells("F{$rowNum}:G{$rowNum}"); $sheet->setCellValue("F{$rowNum}", $loc_det);
            $rowNum += 2;

            $startTable = $rowNum;
            $sheet->setCellValue("A{$rowNum}", "วันที่");
            $sheet->setCellValue("B{$rowNum}", "มาตรวัด");
            $sheet->setCellValue("C{$rowNum}", "สลักนิรภัย");
            $sheet->setCellValue("D{$rowNum}", "ตัวถัง");
            $sheet->setCellValue("E{$rowNum}", "สาย / หัวฉีด");
            $sheet->setCellValue("F{$rowNum}", "ลงชื่อผู้ตรวจ");
            $sheet->setCellValue("G{$rowNum}", "หมายเหตุ");
            
            $sheet->getStyle("A{$rowNum}:G{$rowNum}")->applyFromArray([
                'fill' => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['argb' => 'FFD9D9D9']],
                'font' => ['bold' => true],
                'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER]
            ]);
            $rowNum++;

            foreach ($logs as $log) {
                $sheet->setCellValue("A{$rowNum}", date('d/m/Y', strtotime($log['check_date'])));
                $sheet->setCellValue("B{$rowNum}", $log['pressure_gauge'] == 1 ? '/' : 'X');
                $sheet->setCellValue("C{$rowNum}", $log['safety_pin'] == 1 ? '/' : 'X');
                $sheet->setCellValue("D{$rowNum}", $log['body_condition'] == 1 ? '/' : 'X');
                $sheet->setCellValue("E{$rowNum}", $log['hose_condition'] == 1 ? '/' : 'X');
                $sheet->setCellValue("F{$rowNum}", $log['checker_name']);
                $sheet->setCellValue("G{$rowNum}", $log['remark']);
                
                $sheet->getStyle("A{$rowNum}:E{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
                $rowNum++;
            }

            $sheet->getStyle("A{$startTable}:G".($rowNum-1))->applyFromArray([
                'borders' => ['allBorders' => ['borderStyle' => Border::BORDER_THIN]]
            ]);
            $rowNum++;

            $sheet->setCellValue("A{$rowNum}", "/ = ปกติ, X = ผิดปกติ");
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true);
            
            $sheet->setBreak("A{$rowNum}", \PhpOffice\PhpSpreadsheet\Worksheet\Worksheet::BREAK_ROW);
            $rowNum += 2;
        }
    }
    
    if (!$has_data_fe) {
        $sheet->setCellValue('A1', "ไม่มีประวัติการตรวจถังดับเพลิง ในสถานีที่เลือก");
        $sheet->getStyle('A1')->getFont()->setBold(true)->setSize(16);
    }
    $sheetIndex++;
}

// ==========================================
// ส่วนที่ 2: สำหรับส่งออก ตู้ FHC
// ==========================================
// ตัดคำว่า else ออก เพื่อให้ทำงานต่อกันได้ถ้าเลือก ALL
if ($type === 'FHC' || $type === 'ALL') {
    if ($sheetIndex > 0) { $spreadsheet->createSheet(); }
    $spreadsheet->setActiveSheetIndex($sheetIndex);
    $sheet = $spreadsheet->getActiveSheet();
    $sheet->setTitle('FHC'); // ตั้งชื่อแท็บที่ 2
    
    $rowNum = 1;
    $has_data_fhc = false;
    
    $where_station = ($station !== 'ALL') ? " AND fl.station_name = '$station' " : "";
    $loc_query = $mysqli->query("SELECT fl.fhc_num, fl.station_name, fl.location_detail, fl.serial_no, fe.type 
                                 FROM fire_locations fl 
                                 LEFT JOIN fire_extinguishers fe ON fl.serial_no = fe.serial_no 
                                 WHERE fl.is_fhc = 1 AND fl.fhc_num IS NOT NULL AND fl.fhc_num != '' $where_station
                                 GROUP BY fl.station_name, fl.fhc_num 
                                 ORDER BY fl.station_name ASC, fl.fhc_num ASC");
    
    if ($loc_query && $loc_query->num_rows > 0) {
        $sheet->getColumnDimension('A')->setWidth(12);
        $sheet->getColumnDimension('B')->setWidth(15);
        $sheet->getColumnDimension('C')->setWidth(15);
        $sheet->getColumnDimension('D')->setWidth(16);
        $sheet->getColumnDimension('E')->setWidth(16);
        $sheet->getColumnDimension('F')->setWidth(15);
        $sheet->getColumnDimension('G')->setWidth(10);
        $sheet->getColumnDimension('H')->setWidth(10);
        $sheet->getColumnDimension('I')->setWidth(10);
        $sheet->getColumnDimension('J')->setWidth(12);
        $sheet->getColumnDimension('K')->setWidth(13);
        $sheet->getColumnDimension('L')->setWidth(18);
        $sheet->getColumnDimension('M')->setWidth(18);
        $sheet->getColumnDimension('N')->setWidth(20);
        $sheet->getColumnDimension('O')->setWidth(20);

        while ($fhc = $loc_query->fetch_assoc()) {
            $fhc_num = $fhc['fhc_num'];
            $logs = [];
            $fe_serial_db = !empty($fhc['serial_no']) ? $fhc['serial_no'] : '';

            $sql_logs = "SELECT * FROM fire_equipment_logs 
             WHERE (equipment_id = '$fhc_num' OR equipment_id LIKE '$fhc_num (%' OR fhc_num = '$fhc_num' 
             " . ($fe_serial_db ? "OR equipment_id = '$fe_serial_db'" : "") . ") 
             $date_condition ORDER BY check_date ASC";

            $lq = $mysqli->query($sql_logs);
            if ($lq) { while ($r = $lq->fetch_assoc()) { $logs[] = $r; } }
            
            if (empty($logs)) continue; 
            $has_data_fhc = true;
            
            $st_name = $fhc['station_name'] ?? '-';
            $loc_det = $fhc['location_detail'] ?? '-';
            $fe_serial = !empty($fhc['serial_no']) ? $fhc['serial_no'] : '- ไม่มีถัง -';
            $fe_type = $fhc['type'] ?? '-';

            $sheet->mergeCells("A{$rowNum}:O{$rowNum}");
            $sheet->setCellValue("A{$rowNum}", "FM-STD-038 Rev 00 Eff. Date: 30/04/2569");
            $sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_RIGHT);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:O{$rowNum}");
            $sheet->setCellValue("A{$rowNum}", "SRTET");
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true)->setSize(22);
            $sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:O{$rowNum}");
            $sheet->setCellValue("A{$rowNum}", "สถานี : " . $st_name);
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true);
            $sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_LEFT);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:O{$rowNum}");
            $sheet->setCellValue("A{$rowNum}", "แบบฟอร์มบันทึกการตรวจเช็คตู้เก็บอุปกรณ์ดับเพลิง (Fire Host Cabinet Checklist) หมายเลขตู้ : " . $fhc_num);
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true)->setSize(14);
            $sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:F{$rowNum}"); 
            $sheet->setCellValue("A{$rowNum}", "หมายเลขถังดับเพลิง : " . $fe_serial);
            $sheet->mergeCells("G{$rowNum}:O{$rowNum}"); 
            $sheet->setCellValue("G{$rowNum}", "จุดติดตั้ง : " . $loc_det);
            $sheet->getStyle("A{$rowNum}:O{$rowNum}")->getFont()->setBold(true);
            $rowNum++;

            $sheet->mergeCells("A{$rowNum}:O{$rowNum}"); 
            $sheet->setCellValue("A{$rowNum}", "ประเภทถังดับเพลิง : " . $fe_type);
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true);
            $rowNum += 2;

            $startTable = $rowNum;
            $sheet->mergeCells("A{$rowNum}:A".($rowNum+1)); $sheet->setCellValue("A{$rowNum}", "วันที่");
            $sheet->mergeCells("B{$rowNum}:B".($rowNum+1)); $sheet->setCellValue("B{$rowNum}", "ประตูอยู่ในสภาพ\nปกติ");
            $sheet->mergeCells("C{$rowNum}:C".($rowNum+1)); $sheet->setCellValue("C{$rowNum}", "ความสะอาดของตู้");
            $sheet->mergeCells("D{$rowNum}:D".($rowNum+1)); $sheet->setCellValue("D{$rowNum}", "อุปกรณ์ของหัวจ่าย");
            $sheet->mergeCells("E{$rowNum}:E".($rowNum+1)); $sheet->setCellValue("E{$rowNum}", "สายดับเพลิงเก็บได้\nถูกต้อง");
            $sheet->mergeCells("F{$rowNum}:F".($rowNum+1)); $sheet->setCellValue("F{$rowNum}", "วาล์วอยู่ในสภาพ\nปิด");
            
            $sheet->mergeCells("G{$rowNum}:J{$rowNum}"); $sheet->setCellValue("G{$rowNum}", "มีถังดับเพลิงประจำตู้");
            $sheet->mergeCells("K{$rowNum}:M{$rowNum}"); $sheet->setCellValue("K{$rowNum}", "มีสติ๊กเกอร์ (รูปภาพ)");
            
            $sheet->mergeCells("N{$rowNum}:N".($rowNum+1)); $sheet->setCellValue("N{$rowNum}", "ลงชื่อผู้ตรวจ");
            $sheet->mergeCells("O{$rowNum}:O".($rowNum+1)); $sheet->setCellValue("O{$rowNum}", "หมายเหตุ");

            $rowNum++;
            $sheet->setCellValue("G{$rowNum}", "มาตรวัด");
            $sheet->setCellValue("H{$rowNum}", "สลักนิรภัย");
            $sheet->setCellValue("I{$rowNum}", "ตัวถัง");
            $sheet->setCellValue("J{$rowNum}", "สาย/หัวฉีด");
            $sheet->setCellValue("K{$rowNum}", "ถังดับเพลิง");
            $sheet->setCellValue("L{$rowNum}", "สายฉีดน้ำดับเพลิง");
            $sheet->setCellValue("M{$rowNum}", "หัวจ่ายน้ำดับเพลิง");

            $sheet->getStyle("A{$startTable}:O{$rowNum}")->applyFromArray([
                'fill' => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['argb' => 'FFD9D9D9']],
                'font' => ['bold' => true],
                'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true]
            ]);
            $rowNum++;

            foreach ($logs as $log) {
                $sheet->setCellValue("A{$rowNum}", date('d/m/Y', strtotime($log['check_date'])));
                $sheet->setCellValue("B{$rowNum}", formatCheck($log['door_status']));
                $sheet->setCellValue("C{$rowNum}", formatCheck($log['clean_status']));
                $sheet->setCellValue("D{$rowNum}", formatCheck($log['dispenser_equip']));
                $sheet->setCellValue("E{$rowNum}", formatCheck($log['hose_stored']));
                $sheet->setCellValue("F{$rowNum}", formatCheck($log['valve_status']));
                
                $sheet->setCellValue("G{$rowNum}", formatCheck($log['pressure_gauge']));
                $sheet->setCellValue("H{$rowNum}", formatCheck($log['safety_pin']));
                $sheet->setCellValue("I{$rowNum}", formatCheck($log['body_condition']));
                $sheet->setCellValue("J{$rowNum}", formatCheck($log['hose_condition']));
                
                $sheet->setCellValue("K{$rowNum}", formatCheck($log['sticker_extinguisher']));
                $sheet->setCellValue("L{$rowNum}", formatCheck($log['sticker_hose']));
                $sheet->setCellValue("M{$rowNum}", formatCheck($log['sticker_nozzle']));
                
                $sheet->setCellValue("N{$rowNum}", $log['checker_name']);
                $sheet->setCellValue("O{$rowNum}", $log['remark']);
                
                $sheet->getStyle("A{$rowNum}:M{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
                $rowNum++;
            }

            $sheet->getStyle("A{$startTable}:O".($rowNum-1))->applyFromArray([
                'borders' => ['allBorders' => ['borderStyle' => Border::BORDER_THIN]]
            ]);
            $rowNum++;

            $sheet->setCellValue("A{$rowNum}", "/ = ปกติ, X = ผิดปกติ");
            $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true);
            $sheet->setBreak("A{$rowNum}", \PhpOffice\PhpSpreadsheet\Worksheet\Worksheet::BREAK_ROW);
            $rowNum += 2;
        }
    }
    
    if (!$has_data_fhc) {
        $sheet->setCellValue('A1', "ไม่มีประวัติการตรวจตู้ FHC ในสถานีที่เลือก");
        $sheet->getStyle('A1')->getFont()->setBold(true)->setSize(16);
    }
    $sheetIndex++;
}

// นำผู้ใช้กลับมาที่แท็บแรกเสมอ (ในกรณีที่ Export แบบ ALL จะมี 2 แท็บ)
$spreadsheet->setActiveSheetIndex(0);

// ==========================================
// ส่งออกไฟล์ Excel (.xlsx) 
// ==========================================
if ($type === 'ALL') {
    $filename = "All_Equipment_Logs_{$station}_" . date('Ymd_Hi') . ".xlsx";
} else {
    $filename = ($type === 'FHC') ? "FHC_Logs_{$station}_" . date('Ymd_Hi') . ".xlsx" : "FireExtinguisher_Logs_{$station}_" . date('Ymd_Hi') . ".xlsx";
}

header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
header("Content-Disposition: attachment; filename=\"$filename\"");
header('Cache-Control: max-age=0');

$writer = new Xlsx($spreadsheet);
$writer->save('php://output');
exit;
?>