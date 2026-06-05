<?php
require_once __DIR__ . '/vendor/autoload.php'; 

function export_location_pdf_custom(array $rows) {
    try {
        $mpdf = new \Mpdf\Mpdf([
            'mode' => 'utf-8',
            'format' => 'A4',
            'margin_top' => 15,
            'margin_left' => 10,
            'margin_right' => 10,
            'default_font' => 'garuda'
        ]);

        $html = '<style>
            h2 { text-align: center; font-family: garuda; color: #333; margin-bottom: 20px; }
            .qr-table { width: 100%; border-collapse: collapse; text-align: center; }
            .qr-cell { 
                width: 33.33%; 
                padding: 25px 10px; 
                border: 1px dashed #aaa; 
                vertical-align: middle; 
            }
            .station-name { font-size: 12px; color: #666; margin-bottom: 8px; }
            .barcode-container { text-align: center; margin-bottom: 5px; }
            .qr-code-data { font-size: 16px; font-weight: bold; color: #000; margin-top: 5px; }
            .location-detail { font-size: 12px; color: #555; margin-top: 8px; line-height: 1.4; }
            /* CSS สำหรับป้ายกำกับตู้ FHC สีแดง */
            .fhc-label { font-size: 13px; color: #d9534f; font-weight: bold; display: block; margin-top: 3px; }
        </style>
        <h2>รายการคิวอาร์โค้ดสถานที่ติดตั้ง (QR Codes)</h2>
        <table class="qr-table"><tbody><tr>';

        $count = 0;
        
        // ==============================================================
        $base_url = "http://172.20.10.3/scan/check_fire.php?serial="; 
        // ==============================================================
        
        foreach ($rows as $row) {
            
            // 💡 1. เปลี่ยนมาใช้ serial_no (รหัสถัง) เป็นหลักในการทำ QR Code
            $qr_data = !empty($row['serial_no']) ? $row['serial_no'] : $row['fhc_num'];
            
            if (empty($qr_data)) continue; 

            $qr_link = $base_url . urlencode($qr_data);

            if ($count > 0 && $count % 3 == 0) {
                $html .= '</tr><tr>';
            }

            // 💡 2. จัดรูปแบบข้อความที่จะแสดงใต้ QR Code
            $display_title = htmlspecialchars($qr_data);
            
            if ($row['is_fhc']) {
                if (!empty($row['serial_no'])) {
                     // ถ้าเป็นตู้ FHC และมีถังอยู่ข้างใน -> โชว์เลขถัง และบรรทัดต่อมาบอกเลขตู้
                     $display_title = htmlspecialchars($row['serial_no']) . '<span class="fhc-label">(ตู้: ' . htmlspecialchars($row['fhc_num']) . ')</span>';
                } else {
                     // กรณีตู้ว่าง ไม่มีถัง
                     $display_title = htmlspecialchars($row['fhc_num']) . '<span class="fhc-label">(ไม่มีถังในตู้)</span>';
                }
            }

            $html .= '<td class="qr-cell">
                <div class="station-name">สถานี: '.htmlspecialchars($row['station_name']).'</div>
                
                <div class="barcode-container">
                    <barcode code="'.htmlspecialchars($qr_link).'" type="QR" size="1.5" error="M" disableborder="1" />
                </div>
                
                <div class="qr-code-data">'.$display_title.'</div>
                
                <div class="location-detail">
                    '.htmlspecialchars($row['location_building']).'<br>
                    '.htmlspecialchars($row['location_detail']).'
                </div>
            </td>';
            
            $count++;
        }

        while ($count % 3 != 0) {
            $html .= '<td class="qr-cell"></td>';
            $count++;
        }

        $html .= '</tr></tbody></table>';

        $mpdf->WriteHTML($html);
        $mpdf->Output('QRCode_Locations_'.date('Ymd_His').'.pdf', 'D');
        exit;
    } catch (\Exception $e) {
        die("Error PDF: " . $e->getMessage()); 
    }
}