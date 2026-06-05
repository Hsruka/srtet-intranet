<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');
include('header.php');
include('sidebar.php');

$is_admin = (isset($can_manage) && $can_manage) ? true : false;
$limit = 10;
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

$total_res = $mysqli->query("SELECT COUNT(*) as total FROM fire_equipment_logs");
$total_records = $total_res ? $total_res->fetch_assoc()['total'] : 0;
$total_pages = ceil($total_records / $limit);

$logged_in_name = 'ผู้ตรวจสอบ';
$session_user_id = $_SESSION['staff_id'] ?? $_SESSION['user_id'] ?? $_SESSION['id'] ?? '';

if (!empty($session_user_id)) {
    $safe_id = $mysqli->real_escape_string($session_user_id);
    $staff_query = "SELECT staff_name FROM staff WHERE id_no = '$safe_id' OR id = '$safe_id' LIMIT 1";
    $staff_res = $mysqli->query($staff_query);

    if ($staff_res && $staff_res->num_rows > 0) {
        $logged_in_name = $staff_res->fetch_assoc()['staff_name'];
    } else {
        $logged_in_name = $_SESSION['staff_name'] ?? $_SESSION['fullname'] ?? $_SESSION['name'] ?? $_SESSION['username'] ?? $session_user_id;
    }
}

$registered_fire = [];
try {
    $query = "SELECT fe.id, fe.serial_no, fe.type, fl.location_detail, fl.station_name, fl.is_fhc 
              FROM fire_extinguishers fe 
              LEFT JOIN fire_locations fl ON fe.serial_no = fl.serial_no 
              ORDER BY fe.serial_no ASC";
    $reg_res = $mysqli->query($query);
    if ($reg_res) {
        while ($row = $reg_res->fetch_assoc()) {
            $registered_fire[] = $row;
        }
    }
} catch (Exception $e) {
    error_log($e->getMessage());
}

$registered_fhc = [];
try {
    $query_fhc = "SELECT fhc_num, station_name, location_detail, serial_no 
                  FROM fire_locations 
                  WHERE is_fhc = 1 AND fhc_num IS NOT NULL AND fhc_num != '' 
                  ORDER BY fhc_num ASC";
    $fhc_res = $mysqli->query($query_fhc);
    if ($fhc_res) {
        while ($row = $fhc_res->fetch_assoc()) {
            $registered_fhc[] = $row;
        }
    }
} catch (Exception $e) {
    error_log($e->getMessage());
}
?>

<style>
    @import url('https://fonts.googleapis.com/css2?family=Kanit:wght@300;400;500;600;700&display=swap');

    body,
    .content-body {
        font-family: 'Kanit', sans-serif !important;
        background: #f4f7fc !important;
    }

    .custom-card {
        border-radius: 20px;
        border: none;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.03);
        background: #fff;
        overflow: hidden;
        margin-top: 20px;
    }

    .header-gradient {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 25px 35px;
        color: #fff;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .header-title {
        font-weight: 600;
        font-size: 1.3rem;
        letter-spacing: 0.5px;
    }

    .btn-action-top {
        border-radius: 50px;
        font-weight: 600;
        padding: 10px 22px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        transition: all 0.3s ease;
        border: none;
        font-size: 0.95rem;
    }

    .btn-action-top:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
    }

    .btn-fire {
        background: #fff;
        color: #ff4757;
    }

    .btn-fire:hover {
        background: #fff0f2;
        color: #ff4757;
    }

    .btn-fhc {
        background: #fff;
        color: #5f27cd;
    }

    .btn-fhc:hover {
        background: #f3f0ff;
        color: #5f27cd;
    }

    .btn-export {
        background: #2ed573;
        color: #fff;
    }

    .btn-export:hover {
        background: #26de81;
        color: #fff;
    }

    /* =======================================================
       ตาราง - ปรับขนาด, ระยะห่าง, และบังคับบรรทัดเดียว (nowrap)
       ======================================================= */
    .table-responsive {
        padding: 15px 20px;
    }

    .custom-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 8px;
    }

    .custom-table thead th {
        border: none;
        color: #8392a5;
        font-weight: 600;
        text-transform: uppercase;
        font-size: 0.8rem;
        padding: 10px 15px;
        letter-spacing: 0.5px;
        white-space: nowrap;
    }

    .custom-table tbody tr {
        background: #ffffff;
        transition: 0.3s;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.02);
        border-radius: 10px;
    }

    .custom-table tbody tr:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(118, 75, 162, 0.08);
    }

    .custom-table tbody td {
        padding: 12px 15px;
        border-top: 1px solid #f8f9fa;
        border-bottom: 1px solid #f8f9fa;
        vertical-align: middle;
        font-size: 0.9rem;
        color: #495057;
        white-space: nowrap;
        /* บังคับให้เป็นบรรทัดเดียว ไม่ถูกบีบตัดคำ */
    }

    .custom-table tbody td:first-child {
        border-left: 1px solid #f8f9fa;
        border-radius: 10px 0 0 10px;
    }

    .custom-table tbody td:last-child {
        border-right: 1px solid #f8f9fa;
        border-radius: 0 10px 10px 0;
    }

    .badge-id {
        background: #f1f2f6;
        color: #2f3542;
        border-radius: 6px;
        padding: 5px 10px;
        font-weight: 600;
        font-size: 0.8rem;
        border: 1px solid #dfe4ea;
    }

    .badge-status {
        padding: 6px 12px;
        border-radius: 20px;
        font-weight: 600;
        font-size: 0.8rem;
    }

    .status-ok {
        background: #e0f8e9;
        color: #2ed573;
    }

    .status-warning {
        background: #ffe4e4;
        color: #ff4757;
    }

    .btn-icon {
        width: 32px;
        height: 32px;
        border-radius: 8px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: none;
        transition: 0.2s;
        margin: 0 2px;
        font-size: 0.85rem;
    }

    .btn-edit-light {
        background: #f1f2f6;
        color: #3742fa;
    }

    .btn-edit-light:hover {
        background: #3742fa;
        color: #fff;
        box-shadow: 0 4px 10px rgba(55, 66, 250, 0.3);
    }

    .btn-delete-light {
        background: #ffe4e4;
        color: #ff4757;
    }

    .btn-delete-light:hover {
        background: #ff4757;
        color: #fff;
        box-shadow: 0 4px 10px rgba(255, 71, 87, 0.3);
    }

    /* Modal Form Customization */
    .modal-content {
        border-radius: 24px;
        border: none;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
    }

    .modal-header {
        padding: 25px 30px;
        border-bottom: 1px solid #f1f2f6;
    }

    .modal-title {
        font-weight: 700;
        color: #2f3542;
    }

    .modal-body {
        padding: 30px;
        background: #f8f9fa;
    }

    .form-section-bg {
        background: #fff;
        border-radius: 16px;
        padding: 25px;
        margin-bottom: 25px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
    }

    .swal-form-label {
        font-weight: 600;
        font-size: 0.9rem;
        color: #57606f;
        margin-bottom: 8px;
        display: block;
    }

    .form-control-custom {
        border-radius: 12px !important;
        border: 1px solid #dfe4ea !important;
        padding: 12px 16px !important;
        transition: 0.3s;
        background: #fff;
        height: auto !important;
        font-size: 0.95rem;
    }

    .form-control-custom:focus {
        border-color: #764ba2 !important;
        box-shadow: 0 0 0 4px rgba(118, 75, 162, 0.15);
    }

    .form-control-custom[readonly] {
        background: #f1f2f6 !important;
        color: #747d8c;
        opacity: 1;
    }

    .custom-file {
        margin-bottom: 0;
    }

    .custom-file-label {
        border-radius: 12px;
        border: 1px dashed #dfe4ea;
        padding: 12px 16px;
        height: auto;
        color: #747d8c;
    }

    .custom-file-label::after {
        border-radius: 0 12px 12px 0;
        height: 100%;
        padding: 12px 20px;
        background: #f1f2f6;
        color: #2f3542;
        font-weight: 600;
        content: "เลือกรูปภาพ";
    }

    .checklist-wrapper {
        background: #fff;
        border-radius: 16px;
        padding: 20px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        border: 1px solid #f1f2f6;
    }

    .gallery-img-wrapper img {
        transition: 0.3s;
        border-radius: 8px;
    }

    .gallery-img-wrapper img:hover {
        transform: scale(1.05);
        box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
    }

    .image-more-btn {
        transition: 0.2s;
        background: #f1f2f6;
        color: #3742fa;
    }

    .image-more-btn:hover {
        background: #3742fa;
        color: #fff;
        transform: scale(1.05);
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="card custom-card">
            <div class="header-gradient">
                <div>
                    <h4 class="mb-1 header-title"><i class="fa fa-clipboard-check mr-2"></i> บันทึกการตรวจสอบ</h4>
                    <p class="mb-0 small" style="opacity: 0.85;">Fire Equipment Daily Inspection Logs</p>
                </div>
                <div class="d-flex flex-wrap align-items-center" style="gap: 10px;">
                    <?php if ($is_admin): ?>
                        <button class="btn btn-action-top btn-fire open-add-modal" data-type="Fire Extinguisher">
                            <i class="fa fa-fire mr-1"></i> ตรวจถังดับเพลิง
                        </button>
                        <button class="btn btn-action-top btn-fhc open-add-modal" data-type="FHC">
                            <i class="fa fa-columns mr-1"></i> ตรวจตู้ FHC
                        </button>

                        <button class="btn btn-action-top btn-export" onclick="openExportModal()">
                            <i class="fa fa-file-excel mr-1"></i> Export Excel
                        </button>
                    <?php endif; ?>
                </div>
            </div>

        <div class="table-responsive">
            <table class="custom-table">
                <thead>
                    <tr class="text-center">
                        <th>วันที่ตรวจ</th>
                        <th>รูปภาพ</th>
                        <th>ID อุปกรณ์</th>
                        <th class="text-left">สถานที่ / สถานี</th>
                        <th class="text-left">ผู้ตรวจสอบ</th>
                        <th>สถานะรวม</th>
                        <?php if ($is_admin): ?><th>จัดการ</th><?php endif; ?>
                    </tr>
                </thead>
                <tbody>
                    <?php
                    $sql = "SELECT * FROM fire_equipment_logs ORDER BY check_date DESC, id DESC LIMIT $limit OFFSET $offset";
                    $res = $mysqli->query($sql);
                    if ($res && $res->num_rows > 0):
                        while ($row = $res->fetch_assoc()):
                            $is_ok = true;
                            $fields = ['pressure_gauge', 'safety_pin', 'hose_condition', 'body_condition', 'door_status', 'valve_status', 'clean_status', 'dispenser_equip', 'hose_stored', 'sticker_extinguisher', 'sticker_hose', 'sticker_nozzle'];
                            foreach ($fields as $f) {
                                if (isset($row[$f]) && $row[$f] === "0") {
                                    $is_ok = false;
                                    break;
                                }
                            }
                    ?>
                            <tr class="text-center">
                                <td class="font-weight-bold text-muted"><?= date('d/m/Y', strtotime($row['check_date'])); ?></td>
                                <td>
                                    <div class="d-flex justify-content-center flex-nowrap align-items-center gallery-img-wrapper">
                                        <?php
                                        $img_data = $row['check_image'];
                                        $images = [];
                                        if (!empty($img_data)) {
                                            $decoded = json_decode($img_data, true);
                                            if (json_last_error() === JSON_ERROR_NONE && is_array($decoded)) {
                                                $images = $decoded;
                                            } else {
                                                $images = [$img_data];
                                            }
                                        }

                                        if (!empty($images)):
                                            $count = 0;
                                            foreach ($images as $img):
                                                if ($count < 2):
                                        ?>
                                                    <a href="uploads/fire_checks/<?= $img ?>" target="_blank">
                                                        <img src="uploads/fire_checks/<?= $img ?>" class="shadow-sm mr-1 mb-1" style="width: 36px; height: 36px; object-fit: cover; border: 2px solid #fff;">
                                                    </a>
                                                <?php
                                                endif;
                                                $count++;
                                            endforeach;
                                            if ($count > 2):
                                                ?>
                                                <div class="shadow-sm d-flex align-items-center justify-content-center font-weight-bold image-more-btn"
                                                    style="width: 36px; height: 36px; border-radius: 8px; font-size:11px; margin-bottom: 4px; border: 2px solid #fff;"
                                                    data-images='<?= htmlspecialchars(json_encode($images), ENT_QUOTES, 'UTF-8') ?>'
                                                    onclick="viewAllImages(this.getAttribute('data-images'))"
                                                    title="ดูรูปภาพทั้งหมด">
                                                    +<?= $count - 2 ?>
                                                </div>
                                            <?php
                                            endif;
                                        else:
                                            ?>
                                            <i class="fa fa-image text-black-50" style="font-size: 1.5rem;"></i>
                                        <?php endif; ?>
                                    </div>
                                </td>
                                <td><span class="badge-id">#<?= htmlspecialchars($row['equipment_id']); ?></span></td>
                                <td class="text-left">
                                    <div class="font-weight-bold text-dark" style="font-size: 0.9rem;"><?= htmlspecialchars($row['location_detail']) ?: 'ไม่ได้ระบุ'; ?></div>
                                    <small class="text-muted"><i class="fa fa-map-marker-alt text-danger mr-1"></i> <?= htmlspecialchars($row['station_name']); ?></small>
                                </td>

                                <td class="text-left">
                                    <div class="text-dark font-weight-bold" style="font-size: 0.85rem;">
                                        <i class="fa fa-user-circle text-primary mr-1"></i> <?= htmlspecialchars($row['checker_name']) ?: 'ไม่ระบุ'; ?>
                                    </div>
                                    <div class="text-muted" style="font-size: 0.8rem; margin-top: 3px;">
                                        <i class="fa fa-pencil-alt text-warning mr-1"></i> ผู้บันทึก: <?= htmlspecialchars($row['recorder_name'] ?? '-'); ?>
                                    </div>
                                </td>

                                <td>
                                    <span class="badge-status <?= $is_ok ? 'status-ok' : 'status-warning' ?>">
                                        <i class="fa <?= $is_ok ? 'fa-check-circle' : 'fa-exclamation-circle' ?> mr-1"></i>
                                        <?= $is_ok ? 'ปกติ' : 'ผิดปกติ' ?>
                                    </span>
                                </td>
                                <?php if ($is_admin): ?>
                                    <td>
                                        <button class="btn-icon btn-edit-light edit-fire-btn" data-json='<?= json_encode($row); ?>' title="แก้ไข"><i class="fa fa-pen"></i></button>
                                        <a href="actions/fire_check_db.php?delete=<?= $row['id']; ?>" class="btn-icon btn-delete-light" onclick="return confirm('ยืนยันการลบประวัตินี้?')" title="ลบ"><i class="fa fa-trash"></i></a>
                                    </td>
                                <?php endif; ?>
                            </tr>
                        <?php endwhile;
                    else: ?>
                        <tr>
                            <td colspan="<?= $is_admin ? 7 : 6 ?>" class="text-center py-5 text-muted">ยังไม่มีประวัติการตรวจสอบ</td>
                        </tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>

        <div class="card-footer bg-white border-0 py-4 d-flex justify-content-center" id="pagination-container">
            <?php include('actions/pagination.php'); ?>
        </div>
    </div>
</div>
</div>

<div class="modal fade" id="fireCheckModal" tabindex="-1" role="dialog" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="form-title">แบบบันทึกการตรวจสอบ</h4>
                <button type="button" class="close" data-dismiss="modal" style="font-size: 1.8rem; outline: none;"><span>&times;</span></button>
            </div>

            <form action="actions/fire_check_db.php" method="POST" id="fireCheckForm" enctype="multipart/form-data">
                <div class="modal-body">
                    <input type="hidden" name="id" id="edit_id">
                    <input type="hidden" name="existing_images" id="existing_images" value="[]">

                    <div class="form-section-bg">
                        <div class="row">
                            <div class="col-12 col-lg-6 form-group">
                                <label class="swal-form-label" id="label-eq-id"><i class="fa fa-barcode mr-1 text-primary"></i> หมายเลขเครื่อง (ID)</label>
                                <div id="id_container"><input type="text" name="equipment_id" id="equipment_id" class="form-control form-control-custom" required></div>
                            </div>

                            <div class="col-12 col-lg-6 form-group d-none" id="fhc_fe_group">
                                <label class="swal-form-label"><i class="fa fa-fire-extinguisher mr-1 text-danger"></i> หมายเลขถังในตู้ (ถ้ามี)</label>
                                <div id="fhc_fe_container"></div>
                            </div>

                            <div class="col-12 col-lg-6 form-group">
                                <label class="swal-form-label"><i class="fa fa-tag mr-1 text-primary"></i> ประเภทอุปกรณ์</label>
                                <input type="text" name="display_type" id="display_type" class="form-control form-control-custom text-dark font-weight-bold" readonly>
                            </div>
                            <div class="col-12 col-lg-6 form-group">
                                <label class="swal-form-label"><i class="fa fa-university mr-1 text-primary"></i> สถานี</label>
                                <input type="text" name="station_name" id="station_name" class="form-control form-control-custom" readonly>
                            </div>
                            <div class="col-12 col-lg-6 form-group">
                                <label class="swal-form-label"><i class="fa fa-map-marked-alt mr-1 text-primary"></i> สถานที่ติดตั้ง</label>
                                <input type="text" name="location_detail" id="location_detail" class="form-control form-control-custom" readonly>
                            </div>
                            <div class="col-12 col-lg-6 form-group mb-0">
                                <label class="swal-form-label"><i class="fa fa-user-edit mr-1 text-primary"></i> ผู้ตรวจสอบ</label>
                                <input type="text" name="checker_name" id="checker_name" class="form-control form-control-custom font-weight-bold text-success" value="<?= htmlspecialchars($logged_in_name); ?>" readonly required>
                            </div>

                            <div class="col-12 col-lg-6 form-group mb-0 mt-3 mt-lg-0">
                                <label class="swal-form-label"><i class="fa fa-pencil-alt mr-1 text-warning"></i> ผู้บันทึก (พิมพ์ชื่อ)</label>
                                <input type="text" name="recorder_name" id="recorder_name" class="form-control form-control-custom" placeholder="ระบุชื่อผู้กรอกฟอร์ม..." required>
                            </div>
                            <div class="col-12 col-lg-6 form-group mb-0 mt-3 mt-lg-0">
                                <label class="swal-form-label"><i class="fa fa-calendar-check mr-1 text-primary"></i> วันที่ตรวจสอบ</label>
                                <input type="date" name="check_date" id="check_date" class="form-control form-control-custom" value="<?= date('Y-m-d'); ?>" required>
                            </div>
                        </div>
                    </div>

                    <div id="checklist-area">
                        <label class="swal-form-label mb-2"><i class="fa fa-tasks mr-1 text-primary"></i> รายการตรวจสอบมาตรฐาน</label>
                        <div class="checklist-wrapper">
                            <div class="row" id="checklist-items"></div>
                        </div>
                    </div>

                    <div class="row mt-4">
                        <div class="col-12 col-lg-6 form-group">
                            <label class="swal-form-label"><i class="fa fa-comment-dots mr-1 text-primary"></i> หมายเหตุ</label>
                            <textarea name="remark" id="remark" class="form-control form-control-custom" rows="2" placeholder="ระบุเพิ่มเติม (ถ้ามี)..."></textarea>
                        </div>

                        <div class="col-12 col-lg-6 form-group">
                            <label class="swal-form-label"><i class="fa fa-camera mr-1 text-primary"></i> แนบรูปหลักฐาน (หลายรูปได้)</label>
                            <div class="custom-file">
                                <input type="file" name="check_images[]" id="check_images" class="custom-file-input" accept="image/*" multiple onchange="previewMultipleImages(this)">
                                <label class="custom-file-label" for="check_images">อัปโหลดรูปภาพ...</label>
                            </div>
                        </div>

                        <div class="col-12 mt-2">
                            <div id="old-image-section" class="d-none">
                                <label class="swal-form-label text-muted small mb-1">รูปหลักฐานเดิม (กดกากบาทเพื่อลบออก):</label>
                                <div id="old-image-preview" class="d-flex flex-wrap"></div>
                            </div>
                            <div id="multiple-image-preview" class="d-flex flex-wrap mt-2"></div>
                        </div>
                    </div>
                </div>

                <div class="modal-footer border-0 p-4 pt-0 bg-light rounded-bottom">
                    <button type="button" class="btn btn-action-top btn-light text-dark" data-dismiss="modal">ยกเลิก</button>
                    <button type="submit" name="save_check" id="btn-submit" class="btn btn-action-top text-white shadow-sm" style="background: #764ba2;">บันทึกข้อมูล</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    const registeredFireData = <?= json_encode($registered_fire); ?>;
    const registeredFhcData = <?= json_encode($registered_fhc); ?>;
    const loggedInName = <?= json_encode($logged_in_name); ?>;

    let currentOldImages = [];
    let selectedFilesTransfer = new DataTransfer();

    const labelTH = {
        'pressure_gauge': 'มาตรวัด',
        'safety_pin': 'สลักนิรภัย',
        'body_condition': 'ตัวถัง',
        'hose_condition': 'สายและหัวฉีด',
        'door_status': 'ประตูอยู่ในสภาพปกติ',
        'clean_status': 'ความสะอาดของตู้',
        'dispenser_equip': 'อุปกรณ์ของหัวจ่าย',
        'hose_stored': 'สายดับเพลิงเก็บได้ถูกต้อง',
        'valve_status': 'วาล์วอยู่ในสภาพปิด',
        'sticker_extinguisher': 'สติ๊กเกอร์ถังดับเพลิง',
        'sticker_hose': 'สติ๊กเกอร์สายฉีด',
        'sticker_nozzle': 'สติ๊กเกอร์หัวฉีด'
    };

    async function openExportModal() {
        const currentYear = new Date().getFullYear();
        const stations = ['ALL', 'TLC', 'BMR', 'BSN', 'CTK', 'WSN', 'BKH', 'TSH', 'LAK', 'KHA', 'DMG', 'LHK', 'RST'];

        let stationOptions = '';
        stations.forEach(st => {
            if (st === 'ALL') {
                stationOptions += `<option value="ALL">-- ทุกสถานี (All Stations) --</option>`;
            } else {
                stationOptions += `<option value="${st}">${st}</option>`;
            }
        });

        const {
            value: formValues
        } = await Swal.fire({
            title: '<h3 style="font-weight:700; color:#28a745;"><i class="fa fa-file-excel mr-2"></i>Export Excel</h3>',
            html: `
            <div class="text-left mt-3">
                <label class="swal-form-label">ประเภท:</label>
                <select id="export-type" class="form-control mb-2">
                    <option value="ALL">ทั้งหมด</option>
                    <option value="FE">ถังดับเพลิง</option>
                    <option value="FHC">ตู้ FHC</option>
                </select>

                <label class="swal-form-label">สถานี:</label>
                <select id="export-station" class="form-control mb-2">${stationOptions}</select>
                
                <div class="row">
                    <div class="col-6">
                        <label class="swal-form-label">ตั้งแต่วันที่:</label>
                        <input type="date" id="start-date" class="form-control" value="<?= date('Y-m-01') ?>">
                    </div>
                    <div class="col-6">
                        <label class="swal-form-label">ถึงวันที่:</label>
                        <input type="date" id="end-date" class="form-control" value="<?= date('Y-m-d') ?>">
                    </div>
                </div>
            </div>
        `,
            preConfirm: () => {
                return {
                    type: document.getElementById('export-type').value,
                    station: document.getElementById('export-station').value,
                    start: document.getElementById('start-date').value,
                    end: document.getElementById('end-date').value
                };
            }
        });

        if (formValues) {
            const url = `actions/export_excel_all.php?type=${formValues.type}&station=${formValues.station}&start=${formValues.start}&end=${formValues.end}`;
            window.open(url, '_blank');
        }
    }

    function viewAllImages(imagesStr) {
        try {
            const images = JSON.parse(imagesStr);
            if (!images || images.length === 0) return;

            let html = '<div class="d-flex flex-wrap justify-content-center gallery-img-wrapper" style="gap: 15px;">';
            images.forEach(img => {
                html += `<a href="uploads/fire_checks/${img}" target="_blank">
                            <img src="uploads/fire_checks/${img}" style="width: 140px; height: 140px; object-fit: cover; border-radius: 15px; border: 2px solid #edf1f9; box-shadow: 0 4px 15px rgba(0,0,0,0.08);">
                         </a>`;
            });
            html += '</div>';

            Swal.fire({
                title: '<h4 style="font-family: \'Kanit\', sans-serif; font-weight: 700; color: #764ba2;"><i class="fa fa-images mr-2"></i> รูปหลักฐาน</h4>',
                html: html,
                width: '600px',
                showCloseButton: true,
                showConfirmButton: false,
                customClass: {
                    popup: 'rounded-lg'
                }
            });
        } catch (e) {
            console.error("Error parsing images: ", e);
        }
    }

    function renderOldImages() {
        const container = document.getElementById('old-image-preview');
        container.innerHTML = '';
        if (currentOldImages.length === 0) {
            $('#old-image-section').addClass('d-none');
        } else {
            currentOldImages.forEach((img, index) => {
                container.innerHTML += `
                    <div class="position-relative d-inline-block" style="margin: 0 10px 10px 0; transition: 0.3s;">
                        <img src="uploads/fire_checks/${img}" style="width: 70px; height: 70px; object-fit: cover; border-radius: 12px; border: 2px solid #dfe4ea; box-shadow: 0 4px 10px rgba(0,0,0,0.05);">
                        <span class="badge badge-danger position-absolute shadow-sm" 
                              style="top: -8px; right: -8px; cursor: pointer; border-radius: 50%; padding: 6px 8px; font-size: 11px; z-index: 10;" 
                              onclick="removeOldImage(${index})" title="ลบรูปเดิม">
                            <i class="fa fa-times"></i>
                        </span>
                    </div>
                `;
            });
        }
    }

    window.removeOldImage = function(index) {
        currentOldImages.splice(index, 1);
        $('#existing_images').val(JSON.stringify(currentOldImages));
        renderOldImages();
    }

    window.previewMultipleImages = function(input) {
        selectedFilesTransfer = new DataTransfer();
        if (input.files && input.files.length > 0) {
            Array.from(input.files).forEach(file => {
                selectedFilesTransfer.items.add(file);
            });
        }
        renderNewImagesPreview('check_images');
    }

    window.removeNewImage = function(index, inputId) {
        const input = document.getElementById(inputId);
        const newTransfer = new DataTransfer();

        Array.from(selectedFilesTransfer.files).forEach((file, i) => {
            if (i !== index) newTransfer.items.add(file);
        });

        selectedFilesTransfer = newTransfer;
        input.files = selectedFilesTransfer.files;
        renderNewImagesPreview(inputId);
    }

    function renderNewImagesPreview(inputId) {
        const input = document.getElementById(inputId);
        const container = document.getElementById('multiple-image-preview');
        container.innerHTML = '';

        let fileNames = [];
        Array.from(selectedFilesTransfer.files).forEach((file, index) => {
            fileNames.push(file.name);
            const reader = new FileReader();
            reader.onload = e => {
                container.innerHTML += `
                    <div class="position-relative d-inline-block" style="margin: 0 10px 10px 0; transition: 0.3s;">
                        <img src="${e.target.result}" style="width: 70px; height: 70px; object-fit: cover; border-radius: 12px; border: 2px solid #2ed573; box-shadow: 0 4px 10px rgba(46, 213, 115, 0.2);">
                        <span class="badge badge-danger position-absolute shadow-sm" 
                              style="top: -8px; right: -8px; cursor: pointer; border-radius: 50%; padding: 6px 8px; font-size: 11px; z-index: 10;" 
                              onclick="removeNewImage(${index}, '${inputId}')" title="ยกเลิกรูปนี้">
                            <i class="fa fa-times"></i>
                        </span>
                    </div>
                `;
            }
            reader.readAsDataURL(file);
        });

        if (fileNames.length > 0) {
            $(input).next('.custom-file-label').html(fileNames.length > 1 ? `อัปโหลด ${fileNames.length} ไฟล์` : fileNames[0]);
        } else {
            $(input).next('.custom-file-label').html('อัปโหลดรูปภาพ...');
        }
    }

    document.addEventListener('DOMContentLoaded', function() {
        $('.open-add-modal').on('click', function() {
            setupForm($(this).data('type'), 'add');
            $('#fireCheckModal').modal('show');
        });

        // 💡 ลบการยัดข้อความรวมกันตอน Submit ออก เพื่อให้ส่ง serial_no เพียวๆ เข้าฐานข้อมูล
        $('#fireCheckForm').on('submit', function(e) {
            // ปล่อยให้ฟอร์มส่งข้อมูลตามปกติ
        });

        $(document).on('click', '.edit-fire-btn', function() {
            const data = $(this).data('json');
            const isFHC = data.door_status !== null;
            setupForm(isFHC ? 'FHC' : 'Fire Extinguisher', 'edit');

            $('#edit_id').val(data.id);
            $('#display_type').val(data.equipment_type);
            $('#station_name').val(data.station_name);
            $('#location_detail').val(data.location_detail);
            $('#check_date').val(data.check_date);

            $('#checker_name').val(data.checker_name || loggedInName);
            $('#recorder_name').val(data.recorder_name || '');
            $('#remark').val(data.remark);

            // จัดการรูปภาพเดิม
            try {
                let imgStr = data.check_image;
                if (imgStr && imgStr.startsWith('[')) {
                    currentOldImages = JSON.parse(imgStr);
                } else if (imgStr && imgStr.trim() !== '') {
                    currentOldImages = [imgStr];
                } else {
                    currentOldImages = [];
                }
            } catch (e) {
                currentOldImages = [];
            }

            $('#existing_images').val(JSON.stringify(currentOldImages));
            if (currentOldImages.length > 0) {
                $('#old-image-section').removeClass('d-none');
                renderOldImages();
            }

            // 💡 จัดการการแสดงผลตอนกดแก้ไข
            if (isFHC) {
                let eqId = data.equipment_id;
                let fhcNum = '';

                // 🚀 1. ดักจับข้อมูลเก่า: ถ้า eqId ดันเป็น "เลขตู้" (เช่น FHC-PF-01)
                // ให้ไปหาเลขถังในตู้นั้นมาสลับกัน เพื่อให้ Dropdown ทำงานได้
                const isCabinetId = registeredFhcData.find(item => item.fhc_num === eqId);
                if (isCabinetId) {
                    fhcNum = isCabinetId.fhc_num;
                    eqId = isCabinetId.serial_no; // สลับเอาเลขถังมาใช้เป็น eqId แทน
                }

                // 2. ดักจับข้อมูลเก่าที่เคยบันทึกแบบรวมวงเล็บ
                if (eqId && eqId.includes('(')) {
                    const parts = eqId.split('(');
                    eqId = parts[0].trim();
                    fhcNum = parts[1].replace(')', '').trim();
                }

                // 3. ดึงเลขตู้ FHC ขึ้นมาแสดง (ถ้ายังว่างอยู่)
                if (!fhcNum || fhcNum === '') {
                    const fhcData = registeredFhcData.find(item => item.serial_no === eqId);
                    if (fhcData) {
                        fhcNum = fhcData.fhc_num;
                    }
                }

                // สั่งเลือกค่าใน Dropdown
                if ($(`#equipment_id option[value="${eqId}"]`).length === 0) {
                    $('#equipment_id').append(`<option value="${eqId}">${eqId}</option>`);
                }
                $('#equipment_id').val(eqId);

                // นำเลขตู้ไปแสดงในช่องอ่านอย่างเดียว
                $('#fhc_num').val(fhcNum || '- ไม่มีข้อมูลตู้ -');

            } else {
                const eqId = data.equipment_id;
                if ($(`#equipment_id option[value="${eqId}"]`).length === 0) {
                    $('#equipment_id').append(`<option value="${eqId}">${eqId}</option>`);
                }
                $('#equipment_id').val(eqId);
            }

            const fields = ['pressure_gauge', 'safety_pin', 'hose_condition', 'body_condition', 'door_status', 'valve_status', 'clean_status', 'dispenser_equip', 'hose_stored', 'sticker_extinguisher', 'sticker_hose', 'sticker_nozzle'];
            setTimeout(() => {
                fields.forEach(f => {
                    if (data[f] !== null) $(`#${f}`).val(data[f] == 1 ? 'ปกติ' : 'ผิดปกติ');
                });
            }, 200);

            $('#btn-submit').attr('name', 'update_check').text('อัปเดตข้อมูล');
            $('#form-title').text('แก้ไขแบบบันทึกการตรวจสอบ');
            $('#fireCheckModal').modal('show');
        });

        // 💡 จัดการเมื่อเลือก Dropdown ให้แสดงข้อมูลสถานีและหมายเลขตู้
        $(document).on('change', 'select#equipment_id', function() {
            const isFhc = $('#form-title').text().includes('FHC');
            const selectedVal = $(this).val();

            if (isFhc) {
                // ค้นหาข้อมูลจากหมายเลขถัง (serial_no) แทน fhc_num
                const data = registeredFhcData.find(item => item.serial_no === selectedVal);

                if (data) {
                    $('#location_detail').val(data.location_detail);
                    $('#station_name').val(data.station_name);

                    // แสดงหมายเลขตู้ FHC
                    $('#fhc_num').val(data.fhc_num);

                    // ดึงประเภทถังดับเพลิงมาโชว์
                    const feData = registeredFireData.find(item => item.serial_no === data.serial_no);
                    if (feData) {
                        $('#display_type').val('FHC (' + feData.type + ')');
                    } else {
                        $('#display_type').val('FHC');
                    }
                } else {
                    $('#location_detail, #station_name, #fhc_num').val('');
                    $('#display_type').val('FHC');
                }
            } else {
                const data = registeredFireData.find(item => item.serial_no === selectedVal);
                if (data) {
                    $('#display_type').val(data.type);
                    $('#location_detail').val(data.location_detail);
                    $('#station_name').val(data.station_name);
                } else {
                    $('#display_type, #location_detail, #station_name').val('');
                }
            }
        });
    });

    // สร้างรายการตรวจสอบ
    function createRow(name, label) {
        return `
        <div class="col-12 col-sm-6 col-lg-4 mb-3">
            <div class="p-2 h-100 d-flex flex-column justify-content-between" style="background: #fdfdfe; border: 1px solid #e2e8f0; border-radius: 12px; min-width: 0;">
                <div class="mb-2 text-center" style="font-size: 0.9rem; font-weight: 600; color: #2f3542; word-break: break-word; white-space: normal; line-height: 1.3;">
                    ${label}
                </div>
                <select name="${name}" id="${name}" class="form-control shadow-sm" style="border-radius: 8px; border: 1px solid #cbd5e1; font-weight: 600; cursor: pointer; background-color: #fff; width: 100%; text-align: center;">
                    <option value="ปกติ">✔️ ปกติ</option>
                    <option value="ผิดปกติ">❌ ผิดปกติ</option>
                </select>
            </div>
        </div>`;
    }

    // ตั้งค่าหน้าตาฟอร์มตอนเปิด Modal
    function setupForm(type, mode) {
        $('#fireCheckForm')[0].reset();

        selectedFilesTransfer = new DataTransfer();
        document.getElementById('check_images').files = selectedFilesTransfer.files;
        $('#multiple-image-preview').empty();
        $('#old-image-section').addClass('d-none');
        $('#existing_images').val('[]');
        currentOldImages = [];
        $('.custom-file-label').html('อัปโหลดรูปภาพ...');

        $('#checklist-items').empty();
        const items = $('#checklist-items');

        $('#checker_name').val(loggedInName);
        $('#recorder_name').val('');

        if (type === 'Fire Extinguisher') {
            $('#form-title').html('<i class="fa fa-fire text-danger mr-2"></i> ตรวจถังดับเพลิง');
            $('#label-eq-id').html('<i class="fa fa-barcode mr-1 text-primary"></i> หมายเลขเครื่อง (ID)');

            $('#fhc_fe_group').addClass('d-none');
            $('#station_name, #location_detail').prop('readonly', true);

            let options = '<option value="">-- เลือกหมายเลขถัง --</option>';
            if (typeof registeredFireData !== 'undefined' && Array.isArray(registeredFireData)) {
                registeredFireData.forEach(item => {
                    if (item.is_fhc != 1) {
                        options += `<option value="${item.serial_no}">${item.serial_no}</option>`;
                    }
                });
            }
            $('#id_container').html(`<select name="equipment_id" id="equipment_id" class="form-control form-control-custom" required>${options}</select>`);

            ['pressure_gauge', 'safety_pin', 'body_condition', 'hose_condition'].forEach(f => items.append(createRow(f, labelTH[f])));

        } else {
            $('#form-title').html('<i class="fa fa-columns text-info mr-2"></i> ตรวจตู้ FHC');

            // 💡 เปลี่ยนคำอธิบายให้สอดคล้อง
            $('#label-eq-id').html('<i class="fa fa-fire-extinguisher mr-1 text-primary"></i> เลือกหมายเลขถังในตู้');

            $('#fhc_fe_group').removeClass('d-none');
            $('#fhc_fe_group label').html('<i class="fa fa-hashtag mr-1 text-danger"></i> หมายเลขตู้ FHC'); // เปลี่ยน label ช่องรอง
            $('#station_name, #location_detail').prop('readonly', true);

            // 💡 สร้าง Dropdown ตู้ FHC โดยใช้ serial_no เป็นหลัก
            let optionsFHC = '<option value="">-- เลือกหมายเลขถัง --</option>';
            if (typeof registeredFhcData !== 'undefined' && Array.isArray(registeredFhcData)) {
                registeredFhcData.forEach(item => {
                    if (item.serial_no && item.serial_no.trim() !== '') {
                        optionsFHC += `<option value="${item.serial_no}">${item.serial_no} (ตู้: ${item.fhc_num})</option>`;
                    }
                });
            }
            $('#id_container').html(`<select name="equipment_id" id="equipment_id" class="form-control form-control-custom" required>${optionsFHC}</select>`);

            $('#display_type').val('FHC');

            // 💡 ปรับช่องรองให้เก็บค่าหมายเลขตู้ (fhc_num) แทน
            $('#fhc_fe_container').html(`<input type="text" name="fhc_num" id="fhc_num" class="form-control form-control-custom font-weight-bold text-danger" readonly placeholder="ระบบดึงให้อัตโนมัติ">`);

            items.append('<div class="col-12 mt-1 mb-2"><div class="small font-weight-bold text-muted text-uppercase border-bottom pb-1" style="letter-spacing: 0.5px;">สภาพตู้และอุปกรณ์</div></div>');
            ['door_status', 'clean_status', 'dispenser_equip', 'hose_stored', 'valve_status'].forEach(f => items.append(createRow(f, labelTH[f])));

            items.append('<div class="col-12 mt-3 mb-2"><div class="small font-weight-bold text-muted text-uppercase border-bottom pb-1" style="letter-spacing: 0.5px;">ถังดับเพลิง</div></div>');
            ['pressure_gauge', 'safety_pin', 'body_condition', 'hose_condition'].forEach(f => items.append(createRow(f, labelTH[f])));

            items.append('<div class="col-12 mt-3 mb-2"><div class="small font-weight-bold text-muted text-uppercase border-bottom pb-1" style="letter-spacing: 0.5px;">สติ๊กเกอร์</div></div>');
            ['sticker_extinguisher', 'sticker_hose', 'sticker_nozzle'].forEach(f => items.append(createRow(f, labelTH[f])));
        }

        if (mode === 'add') $('#btn-submit').attr('name', 'save_check').text('บันทึกข้อมูล').removeClass('btn-warning').addClass('btn-primary');
    }
</script>

<?php include('footer.php'); ?>