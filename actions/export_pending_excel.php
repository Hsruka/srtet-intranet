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

// 1. ตรวจสอบสิทธิ์
if (!isset($_SESSION['staff_id']) || (isset($_SESSION['can_manage']) && $_SESSION['can_manage'] != 1)) {
    die("Permission Denied: คุณไม่มีสิทธิ์ดาวน์โหลดไฟล์นี้");
}

// 2. รับค่าสถานีที่เลือกมาจาก Popup
$station = isset($_GET['station']) ? $mysqli->real_escape_string($_GET['station']) : 'ALL';
$where_station = ($station !== 'ALL') ? " AND fl.station_name = '$station' " : "";

// 3. ดึงข้อมูล "ถังที่ยังไม่ได้ตรวจสอบ" พร้อมเงื่อนไขสถานี
$query = "
    SELECT 
        fl.serial_no,
        fl.is_fhc,
        fl.fhc_num,
        fl.station_name,
        fl.location_building,
        fl.location_detail
    FROM fire_locations fl
    LEFT JOIN (
        SELECT equipment_id 
        FROM fire_equipment_logs 
        WHERE (action_type IS NULL OR action_type != 'move') 
        AND MONTH(check_date) = MONTH(CURRENT_DATE()) 
        AND YEAR(check_date) = YEAR(CURRENT_DATE())
        GROUP BY equipment_id
    ) chk ON fl.serial_no = chk.equipment_id
    WHERE chk.equipment_id IS NULL $where_station
    ORDER BY fl.station_name ASC, fl.location_building ASC, fl.serial_no ASC
";

$result = $mysqli->query($query);

// เริ่มสร้างไฟล์ Excel
$spreadsheet = new Spreadsheet();
$sheet = $spreadsheet->getActiveSheet();

// ตั้งค่าฟอนต์มาตรฐาน
$spreadsheet->getDefaultStyle()->getFont()->setName('Sarabun')->setSize(12);

// ตั้งค่าความกว้างคอลัมน์
$sheet->getColumnDimension('A')->setWidth(10);
$sheet->getColumnDimension('B')->setWidth(20);
$sheet->getColumnDimension('C')->setWidth(20);
$sheet->getColumnDimension('D')->setWidth(15);
$sheet->getColumnDimension('E')->setWidth(15);
$sheet->getColumnDimension('F')->setWidth(35);

$rowNum = 1;
$monthYear = date('m/Y');
$station_text = ($station === 'ALL') ? 'ทุกสถานี' : "สถานี $station";

// ส่วนหัวเอกสาร
$sheet->mergeCells("A{$rowNum}:F{$rowNum}");
$sheet->setCellValue("A{$rowNum}", "รายงานถังดับเพลิงและตู้ FHC ที่ยังไม่ได้ตรวจสอบ (ค้างตรวจ) - {$station_text} ประจำเดือน {$monthYear}");
$sheet->getStyle("A{$rowNum}")->getFont()->setBold(true)->setSize(14)->getColor()->setARGB('FFFFFFFF');
$sheet->getStyle("A{$rowNum}")->getFill()->setFillType(Fill::FILL_SOLID)->getStartColor()->setARGB('FFEF4444');
$sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER)->setVertical(Alignment::VERTICAL_CENTER);
$sheet->getRowDimension($rowNum)->setRowHeight(35);
$rowNum++;

// หัวตาราง
$sheet->setCellValue("A{$rowNum}", "ลำดับ");
$sheet->setCellValue("B{$rowNum}", "Serial No. (รหัสถัง)");
$sheet->setCellValue("C{$rowNum}", "หมายเลขตู้ FHC");
$sheet->setCellValue("D{$rowNum}", "สถานี");
$sheet->setCellValue("E{$rowNum}", "ชั้น");
$sheet->setCellValue("F{$rowNum}", "จุดติดตั้งเจาะจง");

$sheet->getStyle("A{$rowNum}:F{$rowNum}")->applyFromArray([
    'fill' => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['argb' => 'FFF1F5F9']],
    'font' => ['bold' => true],
    'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER]
]);
$rowNum++;

$startTable = $rowNum - 1;

// วนลูปใส่ข้อมูล
if ($result && $result->num_rows > 0) {
    $i = 1;
    while($row = $result->fetch_assoc()) {
        $sheet->setCellValue("A{$rowNum}", $i++);
        $sheet->setCellValue("B{$rowNum}", $row['serial_no']);
        $sheet->setCellValue("C{$rowNum}", $row['is_fhc'] == 1 ? $row['fhc_num'] : '-');
        $sheet->setCellValue("D{$rowNum}", $row['station_name']);
        $sheet->setCellValue("E{$rowNum}", $row['location_building']);
        $sheet->setCellValue("F{$rowNum}", $row['location_detail']);

        $sheet->getStyle("A{$rowNum}:E{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
        $sheet->getStyle("B{$rowNum}")->getFont()->setBold(true);
        $rowNum++;
    }
} else {
    // กรณีไม่มีของค้างตรวจ
    $sheet->mergeCells("A{$rowNum}:F{$rowNum}");
    $sheet->setCellValue("A{$rowNum}", "ตรวจสอบครบถ้วน 100% แล้ว ไม่มีรายการค้างตรวจของ {$station_text} ในเดือนนี้ ยอดเยี่ยมมาก!");
    $sheet->getStyle("A{$rowNum}")->getFont()->setBold(true)->getColor()->setARGB('FF10B981');
    $sheet->getStyle("A{$rowNum}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER)->setVertical(Alignment::VERTICAL_CENTER);
    $sheet->getRowDimension($rowNum)->setRowHeight(40);
    $rowNum++;
}

// ตีเส้นกรอบตารางทั้งหมด
$sheet->getStyle("A1:F".($rowNum-1))->applyFromArray([
    'borders' => ['allBorders' => ['borderStyle' => Border::BORDER_THIN]]
]);

// 4. ตั้งค่าชื่อไฟล์และโหลด
$filename = "Pending_FireExtinguishers_{$station}_" . date('Ymd_Hi') . ".xlsx";

header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
header("Content-Disposition: attachment; filename=\"$filename\"");
header('Cache-Control: max-age=0');

$writer = new Xlsx($spreadsheet);
$writer->save('php://output');
exit;
?>