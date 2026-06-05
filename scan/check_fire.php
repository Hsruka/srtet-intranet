<?php
session_start();
require_once('../ini/condb.php');

$serial = isset($_GET['serial']) ? $mysqli->real_escape_string(trim($_GET['serial'])) : '';

$data = null;
if (!empty($serial)) {
    $sql = "SELECT fl.*, fe.type, fe.size, fe.status, fe.brand, fe.model, fe.manufacturer, fe.warranty_end, fe.images 
            FROM fire_locations fl 
            LEFT JOIN fire_extinguishers fe ON fl.serial_no = fe.serial_no 
            WHERE fl.serial_no = '$serial' OR fl.fhc_num = '$serial' LIMIT 1";
    $result = $mysqli->query($sql);
    if ($result && $result->num_rows > 0) {
        $data = $result->fetch_assoc();
    }
}

$limit = 5;
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

$logs = [];
$total_pages = 0;

if (!empty($data)) {
    $search_id = !empty($data['serial_no']) ? $data['serial_no'] : $data['fhc_num'];

    // 1. นับจำนวนทั้งหมดก่อน
    $total_res = $mysqli->query("SELECT COUNT(*) as total FROM fire_equipment_logs WHERE equipment_id = '$search_id' OR fhc_num = '$search_id'");
    $total_records = $total_res->fetch_assoc()['total'];
    $total_pages = ceil($total_records / $limit);

    // 2. ดึงข้อมูลแบบแบ่งหน้า
    $sql_logs = "SELECT * FROM fire_equipment_logs 
                 WHERE equipment_id = '$search_id' OR fhc_num = '$search_id' 
                 ORDER BY check_date DESC LIMIT $limit OFFSET $offset";
    $log_res = $mysqli->query($sql_logs);
    if ($log_res) {
        while ($row = $log_res->fetch_assoc()) {
            $logs[] = $row;
        }
    }
}

$status_label = [
    'available' => ['text' => 'พร้อมใช้งาน', 'class' => 'success', 'icon' => 'fa-check-circle'],
    'repair'    => ['text' => 'ส่งซ่อม', 'class' => 'warning', 'icon' => 'fa-tools'],
    'damage'    => ['text' => 'ชำรุด', 'class' => 'danger', 'icon' => 'fa-times-circle']
];

if ($data) {
    $current_status = !empty($data['status']) ? $data['status'] : 'available';
    $st_text = $status_label[$current_status]['text'];
    $st_class = $status_label[$current_status]['class'];
    $st_icon = $status_label[$current_status]['icon'];
}
?>
<!DOCTYPE html>
<html lang="th">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>ตรวจสอบทรัพย์สิน</title>

    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Sarabun:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --bg: #f4f7fd;
            --primary: #7571f9;
        }

        body {
            font-family: 'Sarabun', sans-serif;
            background: var(--bg);
            padding: 10px;
            color: #333;
        }

        .detail-card {
            border-radius: 25px;
            border: none;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.05);
            background: #fff;
            overflow: hidden;
            max-width: 600px;
            margin: 0 auto;
        }

        .card-header-custom {
            background: linear-gradient(135deg, var(--primary) 0%, #ac66ff 100%);
            padding: 40px 20px;
            color: #fff;
            text-align: center;
            position: relative;
        }

        .status-badge-large {
            position: absolute;
            bottom: -20px;
            left: 50%;
            transform: translateX(-50%);
            padding: 8px 25px;
            border-radius: 50px;
            font-size: 1rem;
            font-weight: 800;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
            border: 3px solid #fff;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            white-space: nowrap;
        }

        .info-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .info-list li {
            padding: 12px 15px;
            border-bottom: 1px solid #f1f4f9;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 0.95rem;
        }

        .info-list li:last-child {
            border-bottom: none;
        }

        .info-label {
            color: #8e94a9;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .info-value {
            color: #2c324f;
            font-weight: 800;
            text-align: right;
        }

        .image-preview-container {
            display: flex;
            gap: 10px;
            overflow-x: auto;
            padding: 10px 0;
            -webkit-overflow-scrolling: touch;
        }

        .image-preview-container img {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 15px;
            border: 2px solid #edf1f9;
        }

        .btn-action-main {
            border-radius: 12px;
            padding: 15px;
            font-weight: 700;
            font-size: 1.1rem;
            letter-spacing: 0.5px;
            width: 100%;
            margin-bottom: 10px;
        }

        /* สไตล์ Pagination แบบทันสมัย */
        .pagination {
            margin-top: 20px;
            gap: 5px;
            /* เว้นระยะระหว่างปุ่ม */
        }

        .pagination .page-link {
            border-radius: 50px !important;
            /* ทำขอบให้เป็นทรงเม็ดยา */
            margin: 0 3px;
            padding: 8px 16px;
            border: none;
            background-color: #f8f9fa;
            color: #6c757d;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .pagination .page-link:hover {
            background-color: #7571f9;
            /* สีม่วงหลักของระบบคุณ */
            color: #fff;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(117, 113, 249, 0.3);
        }

        .pagination .page-item.active .page-link {
            background-color: #7571f9 !important;
            color: #fff;
            box-shadow: 0 4px 10px rgba(117, 113, 249, 0.4);
        }

        .pagination .page-item.disabled .page-link {
            background-color: #eee;
            color: #adb5bd;
        }
    </style>
</head>

<body>

    <div class="container-fluid px-0">
        <?php if (!empty($_SESSION['staff_id'])): ?>
            <div style="max-width: 600px; margin: 0 auto 15px auto; text-align: right;">
                <a href="../logout.php" class="btn btn-sm btn-outline-danger shadow-sm" style="border-radius: 20px; font-weight: bold; background: #fff;">
                    <i class="fa fa-sign-out-alt mr-1"></i> ออกจากระบบ
                </a>
            </div>
        <?php endif; ?>

        <?php if (empty($serial)): ?>
            <div class="alert alert-warning text-center rounded-lg p-4 shadow-sm" style="max-width: 600px; margin: 50px auto;">
                <i class="fa fa-qrcode fa-3x mb-3 text-warning"></i>
                <h4 class="font-weight-bold">ไม่พบรหัสอ้างอิง</h4>
            </div>
        <?php elseif (!$data): ?>
            <div class="alert alert-danger text-center rounded-lg p-4 shadow-sm" style="max-width: 600px; margin: 50px auto;">
                <i class="fa fa-exclamation-triangle fa-3x mb-3 text-danger"></i>
                <h4 class="font-weight-bold">ไม่พบข้อมูลในระบบ</h4>
            </div>
        <?php else: ?>
            <div class="detail-card mb-4">
                <div class="card-header-custom">
                    <h2 class="font-weight-bold mb-1"><?= htmlspecialchars($data['is_fhc'] ? $data['fhc_num'] : $data['serial_no']) ?></h2>
                    <p class="mb-0 opacity-75"><i class="fa fa-map-marker-alt mr-1"></i> สถานี <?= htmlspecialchars($data['station_name']) ?></p>
                    <div class="status-badge-large bg-<?= $st_class ?> text-white"><i class="fa <?= $st_icon ?>"></i> <?= $st_text ?></div>
                </div>

                <div class="card-body" style="padding: 40px 20px 20px 20px;">
                    <h5 class="font-weight-bold text-primary mb-3" style="border-left: 4px solid var(--primary); padding-left: 10px;">สถานที่ติดตั้ง</h5>
                    <ul class="info-list mb-4">
                        <li>
                            <div class="info-label"><i class="fa fa-building text-info"></i> ชั้น</div>
                            <div class="info-value"><?= htmlspecialchars($data['location_building'] ?: '-') ?></div>
                        </li>
                        <li>
                            <div class="info-label"><i class="fa fa-crosshairs text-info"></i> จุดติดตั้ง</div>
                            <div class="info-value"><?= htmlspecialchars($data['location_detail'] ?: '-') ?></div>
                        </li>
                        <?php if ($data['is_fhc']): ?>
                            <li>
                                <div class="info-label"><i class="fa fa-box text-info"></i> ตู้ FHC</div>
                                <div class="info-value"><?= htmlspecialchars($data['fhc_num']) ?></div>
                            </li>
                        <?php endif; ?>
                    </ul>

                    <h5 class="font-weight-bold text-primary mb-3" style="border-left: 4px solid var(--primary); padding-left: 10px;">สเปคถังดับเพลิง</h5>
                    <ul class="info-list mb-4">
                        <li>
                            <div class="info-label"><i class="fa fa-barcode text-danger"></i> Serial</div>
                            <div class="info-value"><?= htmlspecialchars($data['serial_no'] ?: 'ไม่มีถัง (จุดว่าง)') ?></div>
                        </li>
                        <li>
                            <div class="info-label"><i class="fa fa-fire-extinguisher text-danger"></i> ชนิด/ขนาด</div>
                            <div class="info-value"><?= htmlspecialchars($data['type'] ?: '-') ?> <?= $data['size'] ? '(' . htmlspecialchars($data['size']) . ' LBS)' : '' ?></div>
                        </li>
                        <li>
                            <div class="info-label"><i class="fa fa-tag text-danger"></i> รุ่น/ยี่ห้อ</div>
                            <div class="info-value"><?= htmlspecialchars($data['brand'] ?: '-') ?></div>
                        </li>
                        <li>
                            <div class="info-label"><i class="fa fa-calendar-times text-danger"></i> หมดประกัน</div>
                            <div class="info-value <?= (strtotime($data['warranty_end']) < time() && !empty($data['warranty_end'])) ? 'text-danger' : '' ?>"><?= !empty($data['warranty_end']) ? date('d/m/Y', strtotime($data['warranty_end'])) : '-' ?></div>
                        </li>
                    </ul>

                    <hr class="my-4 border-light">
                    <h5 class="font-weight-bold text-info mb-3" style="border-left: 4px solid #17a2b8; padding-left: 10px;">ประวัติการตรวจล่าสุด</h5>

                    <?php if (!empty($logs)): ?>
                        <div class="table-responsive">
                            <table class="table table-sm table-bordered text-center mb-0" style="font-size: 0.85rem; border-radius: 10px; overflow: hidden; background: #fff;">
                                <thead class="bg-light text-muted">
                                    <tr>
                                        <th class="py-2">วันที่ตรวจ</th>
                                        <th class="py-2">ผู้ตรวจสอบ</th>
                                        <th class="py-2">สถานะ</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php foreach ($logs as $log):
                                        $is_ok = true;
                                        $fields = ['pressure_gauge', 'safety_pin', 'hose_condition', 'body_condition', 'door_status', 'valve_status', 'clean_status', 'dispenser_equip', 'hose_stored', 'sticker_extinguisher', 'sticker_hose', 'sticker_nozzle'];
                                        foreach ($fields as $f) {
                                            if (isset($log[$f]) && $log[$f] === "0") {
                                                $is_ok = false;
                                                break;
                                            }
                                        }
                                    ?>
                                        <tr>
                                            <td class="font-weight-bold text-dark align-middle"><?= date('d/m/Y', strtotime($log['check_date'])) ?></td>
                                            <td class="align-middle text-muted"><?= htmlspecialchars($log['checker_name'] ?: '-') ?></td>
                                            <td class="align-middle">
                                                <?php if ($is_ok): ?>
                                                    <span class="badge badge-success rounded-pill px-2 py-1"><i class="fa fa-check-circle"></i> ปกติ</span>
                                                <?php else: ?>
                                                    <span class="badge badge-danger rounded-pill px-2 py-1"><i class="fa fa-times-circle"></i> ผิดปกติ</span>
                                                <?php endif; ?>
                                            </td>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>

                        <nav aria-label="Page navigation">
                            <ul class="pagination justify-content-center">
                                <li class="page-item <?= ($page <= 1) ? 'disabled' : '' ?>">
                                    <a class="page-link" href="?serial=<?= urlencode($serial) ?>&page=<?= $page - 1 ?>">
                                        <i class="fa fa-chevron-left"></i>
                                    </a>
                                </li>

                                <?php for ($i = 1; $i <= $total_pages; $i++): ?>
                                    <li class="page-item <?= ($i == $page) ? 'active' : '' ?>">
                                        <a class="page-link" href="?serial=<?= urlencode($serial) ?>&page=<?= $i ?>"><?= $i ?></a>
                                    </li>
                                <?php endfor; ?>

                                <li class="page-item <?= ($page >= $total_pages) ? 'disabled' : '' ?>">
                                    <a class="page-link" href="?serial=<?= urlencode($serial) ?>&page=<?= $page + 1 ?>">
                                        <i class="fa fa-chevron-right"></i>
                                    </a>
                                </li>
                            </ul>
                        </nav>

                    <?php else: ?>
                        <div class="alert alert-secondary text-center small mb-0" style="border-radius: 12px; background:#f8f9fa;">
                            <i class="fa fa-info-circle mr-1"></i> ยังไม่มีประวัติการตรวจสอบ
                        </div>
                    <?php endif; ?>
                    <?php
                    $images = !empty($data['images']) ? json_decode($data['images'], true) : [];
                    if (!empty($images)):
                    ?>
                        <hr class="my-4 border-light">
                        <h5 class="font-weight-bold text-primary mb-3" style="border-left: 4px solid var(--primary); padding-left: 10px;">รูปภาพ</h5>
                        <div class="image-preview-container">
                            <?php foreach ($images as $img): ?>
                                <a href="../uploads/fire_extinguishers/<?= $img ?>" target="_blank">
                                    <img src="../uploads/fire_extinguishers/<?= $img ?>" alt="Fire Extinguisher">
                                </a>
                            <?php endforeach; ?>
                        </div>
                    <?php endif; ?>

                    <div class="row mt-4">
                        <div class="col-12 text-center">
                            <a href="add_inspection.php?serial=<?= urlencode($serial) ?>" class="btn btn-primary btn-action-main shadow-sm" style="background: var(--primary); border:none;">
                                <i class="fa fa-clipboard-check mr-2"></i> เพิ่มการตรวจสอบ
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        <?php endif; ?>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>