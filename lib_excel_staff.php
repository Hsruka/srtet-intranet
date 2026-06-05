<?php
require_once __DIR__ . '/vendor/autoload.php';
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;

function export_staff_excel(array $rows) {
    $spreadsheet = new Spreadsheet();
    $sheet = $spreadsheet->getActiveSheet();

    // กำหนดหัวข้อ Column
    $headers = [
        'ลำดับ', 'Priority', 'รหัสพนักงาน', 'ชื่อ-นามสกุล', 
        'ตำแหน่ง', 'ตัวย่อตำแหน่ง', 'แผนก (ไทย)', 'ส่วน (ไทย)', 
        'ฝ่าย', 'กลุ่มสายงาน', 'รหัสแผนกย่อ', 'อีเมล', 'เบอร์โทร'
    ];

    $col = 'A';
    foreach ($headers as $h) {
        $sheet->setCellValue($col.'1', $h);
        $sheet->getStyle($col.'1')->getFont()->setBold(true);
        $col++;
    }

    // ใส่ข้อมูลพนักงาน
    $r = 2;
    $i = 1; // ตัวเลขลำดับหน้าแถว
    foreach($rows as $row) {
        $data = [
            $i++,                                      // A: ลำดับ
            $row['priority'],                          // B: Priority
            $row['id_no'],                             // C: รหัสพนักงาน
            $row['staff_name'],                        // D: ชื่อ-นามสกุล
            $row['position'],                          // E: ตำแหน่ง
            $row['position_th'],                       // F: ตัวย่อตำแหน่ง
            $row['sec_name'],                          // G: แผนก (ภาษาไทย)
            $row['dept'],                              // H: ส่วน (ภาษาไทย)
            $row['division'],                          // I: ฝ่าย
            $row['work_group'],                        // J: กลุ่มสายงาน
            $row['id_sec'],                            // K: รหัสแผนกย่อ (เช่น CEO, ETS)
            $row['email'],                             // L: อีเมล
            $row['tel']                                // M: เบอร์โทร
        ];
        $sheet->fromArray($data, NULL, 'A'.$r);
        $r++;
    }

    // ปรับความกว้างคอลัมน์อัตโนมัติ
    foreach (range('A', 'M') as $c) {
        $sheet->getColumnDimension($c)->setAutoSize(true);
    }

    // การส่งไฟล์ออก (Output)
    $filename = 'staff_export_'.date('Ymd_His').'.xlsx';

    // ส่ง Header
    header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    header("Content-Disposition: attachment; filename=\"$filename\"");
    header('Cache-Control: max-age=0');
    header('Pragma: public');

    $writer = new Xlsx($spreadsheet);
    $writer->save('php://output');
    exit;
}