<?php
// lib_pdf_log.php
require_once __DIR__ . '/vendor/autoload.php';

function export_log_pdf(array $rows) {
    $defaultConfig = (new \Mpdf\Config\ConfigVariables())->getDefaults();
    $fontDirs = $defaultConfig['fontDir'];

    $defaultFontConfig = (new \Mpdf\Config\FontVariables())->getDefaults();
    $fontData = $defaultFontConfig['fontdata'];

    // ตั้งค่า mPDF (ใช้แนวตั้ง A4)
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
        'format' => 'A4', 
        'margin_top' => 20,
        'default_font' => 'sarabun'
    ]);

    $html = '
    <style>
        h2 { text-align: center; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th { background-color: #bad9ff; padding: 10px; border: 1px solid #333; font-size: 14px; }
        td { padding: 8px; border: 1px solid #333; vertical-align: top; font-size: 12px; }
        .version { font-weight: bold; color: #7571f9; text-align: center; }
        .date { color: #666; font-size: 10px; text-align: center; }
    </style>
    
    <h2>ประวัติการอัปเดตระบบ (System Update Logs)</h2>
    <table>
        <thead>
            <tr>
                <th width="15%">Version</th>
                <th width="65%">รายละเอียดการอัปเดต</th>
                <th width="20%">วันที่ดำเนินการ</th>
            </tr>
        </thead>
        <tbody>';

    foreach ($rows as $row) {
        $html .= '
            <tr>
                <td class="version">v'.$row['log_version'].'</td>
                <td style="white-space: pre-wrap;">'.$row['log_content'].'</td>
                <td class="date">'.date('d/m/Y H:i', strtotime($row['log_date'])).' น.</td>
            </tr>';
    }

    $html .= '</tbody></table>';

    $mpdf->WriteHTML($html);
    $filename = 'system_logs_'.date('Ymd_His').'.pdf';
    $mpdf->Output($filename, 'D'); 
    exit;
}