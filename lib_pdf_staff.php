<?php
// lib_pdf_staff.php
require_once __DIR__ . '/vendor/autoload.php';

function export_staff_pdf(array $rows) {
    $defaultConfig = (new \Mpdf\Config\ConfigVariables())->getDefaults();
    $fontDirs = $defaultConfig['fontDir'];

    $defaultFontConfig = (new \Mpdf\Config\FontVariables())->getDefaults();
    $fontData = $defaultFontConfig['fontdata'];

    // ตั้งค่า mPDF แนวนอน (A4-L) และลดระยะขอบ
    $mpdf = new \Mpdf\Mpdf([
        'fontDir' => array_merge($fontDirs, [__DIR__ . '/fonts']),
        'fontdata' => $fontData + [
            'sarabun' => [
                'R' => 'THSarabunNew.ttf',
                'B' => 'THSarabunNew Bold.ttf',
                'I' => 'THSarabunNew Italic.ttf',
                'BI' => 'THSarabunNew BoldItalic.ttf',
            ]
        ],
        'mode' => 'utf-8',
        'format' => 'A4-L', 
        'margin_left' => 10,
        'margin_right' => 10,
        'default_font' => 'sarabun'
    ]);

    // สร้างเนื้อหา HTML พร้อมทุก Column ตามที่คุณต้องการ
    $html = '
    <style>
        table { width: 100%; border-collapse: collapse; font-size: 10pt; }
        th { background-color: #bad9ff; padding: 8px; border: 1px solid #000; }
        td { padding: 5px; border: 1px solid #000; vertical-align: top; }
        .text-center { text-align: center; }
    </style>
    
    <h2 style="text-align:center;">รายงานรายชื่อพนักงานทั้งหมด</h2>
    <table>
        <thead>
            <tr>
                <th>ลำดับ</th>
                <th>Prio.</th>
                <th>รหัส</th>
                <th>ชื่อ-นามสกุล</th>
                <th>ตำแหน่ง</th>
                <th>ตัวย่อ</th>
                <th>แผนก (ไทย)</th>
                <th>ส่วน (ไทย)</th>
                <th>ฝ่าย</th>
                <th>กลุ่มงาน</th>
                <th>แผนกย่อ</th>
                <th>อีเมล</th>
                <th>เบอร์โทร</th>
            </tr>
        </thead>
        <tbody>';

    $i = 1;
    foreach ($rows as $row) {
        $html .= '
            <tr>
                <td class="text-center">'.$i++.'</td>
                <td class="text-center">'.$row['priority'].'</td>
                <td class="text-center">'.$row['id_no'].'</td>
                <td>'.$row['staff_name'].'</td>
                <td>'.$row['position'].'</td>
                <td class="text-center">'.$row['position_th'].'</td>
                <td>'.$row['sec_name'].'</td>
                <td>'.$row['dept'].'</td>
                <td>'.$row['division'].'</td>
                <td>'.$row['work_group'].'</td>
                <td class="text-center">'.$row['id_sec'].'</td>
                <td><small>'.$row['email'].'</small></td>
                <td>'.$row['tel'].'</td>
            </tr>';
    }

    $html .= '</tbody></table>';

    $mpdf->WriteHTML($html);
    $filename = 'staff_full_report_'.date('Ymd_His').'.pdf';
    $mpdf->Output($filename, 'D'); 
    exit;
}