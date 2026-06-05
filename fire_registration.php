<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');
include('header.php');
include('sidebar.php');

$is_admin = (isset($can_manage) && $can_manage) ? true : false;
$limit = 6;
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

// --- ระบบค้นหา ---
$search = isset($_GET['search']) ? $mysqli->real_escape_string(trim($_GET['search'])) : '';
$where_clause = "";
if (!empty($search)) {
    $where_clause = " WHERE serial_no LIKE '%$search%' ";
}

$total_res = $mysqli->query("SELECT COUNT(*) as total FROM fire_extinguishers" . $where_clause);
$total_records = $total_res ? $total_res->fetch_assoc()['total'] : 0;
$total_pages = ceil($total_records / $limit);

$fire_res = $mysqli->query("SELECT * FROM fire_extinguishers" . $where_clause . " ORDER BY id DESC LIMIT $limit OFFSET $offset");
$fire_list = [];
if ($fire_res) {
    while ($row = $fire_res->fetch_assoc()) {
        $fire_list[] = $row;
    }
}

$status_label = [
    'available' => ['text' => 'พร้อมใช้งาน', 'class' => 'success'],
    'repair' => ['text' => 'ส่งซ่อม', 'class' => 'warning'],
    'damage' => ['text' => 'ชำรุด', 'class' => 'danger']
];

$search_param = !empty($search) ? '&search=' . urlencode($search) : '';
?>

<style>
    .content-body {
        background: #f4f7fd !important;
        padding-top: 25px !important;
    }

    .register-card {
        border-radius: 30px;
        border: none;
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.04);
        background: #fff;
        overflow: hidden;
    }

    .table-header-bg {
        background: linear-gradient(90deg, #7571f9 0%, #908cfd 100%);
        padding: 30px 35px;
        color: #fff;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 15px;
    }

    .table-responsive {
        padding: 15px 25px 25px 25px;
        min-height: 300px;
    }

    .custom-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 10px;
    }

    .custom-table thead th {
        border: none;
        color: #8e94a9;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.75rem;
        padding: 10px 20px;
    }

    .custom-table tbody tr {
        background: #fff;
        transition: all 0.3s ease;
    }

    .custom-table tbody tr:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 25px rgba(117, 113, 249, 0.08);
    }

    .custom-table tbody td {
        padding: 15px 20px;
        border-top: 1px solid #f1f4f9;
        border-bottom: 1px solid #f1f4f9;
        vertical-align: middle;
        font-size: 0.9rem;
    }

    .custom-table tbody td:first-child {
        border-left: 1px solid #f1f4f9;
        border-radius: 15px 0 0 15px;
    }

    .custom-table tbody td:last-child {
        border-right: 1px solid #f1f4f9;
        border-radius: 0 15px 15px 0;
    }

    .badge-type {
        background: #eef2ff;
        color: #7571f9;
        padding: 5px 12px;
        border-radius: 10px;
        font-size: 0.8rem;
        font-weight: 700;
    }

    .btn-add-new {
        background: #fff;
        color: #7571f9;
        border: none;
        border-radius: 50px;
        padding: 10px 25px;
        font-weight: 700;
        box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
        transition: 0.3s;
        height: 38px;
        display: inline-flex;
        align-items: center;
    }

    .btn-action {
        width: 34px;
        height: 34px;
        border-radius: 12px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: none;
        transition: 0.2s;
        font-size: 13px;
        margin: 0 3px;
    }

    .btn-edit-soft {
        background: #f0f3ff;
        color: #4e73df;
    }

    .btn-delete-soft {
        background: #fff1f1;
        color: #e74a3b;
    }

    /* Custom SweetAlert */
    .swal2-popup.rounded-35 {
        border-radius: 20px !important;
        padding: 30px 20px !important;
    }

    .swal2-title {
        font-size: 1.5rem !important;
        color: #2c324f !important;
        font-weight: 800 !important;
        margin-bottom: 25px !important;
    }

    .section-title {
        color: #7571f9;
        font-weight: 800;
        font-size: 0.95rem;
        border-left: 4px solid #7571f9;
        padding-left: 10px;
        margin: 0 0 20px 0;
        text-align: left;
        letter-spacing: 0.5px;
    }

    .swal-form-label {
        font-weight: 700;
        font-size: 0.85rem;
        color: #5c6287;
        margin-bottom: 8px;
        display: block;
        text-align: left;
    }

    .custom-input {
        border-radius: 12px !important;
        border: 2px solid #edf1f9 !important;
        padding: 12px 18px !important;
        font-family: 'Sarabun', sans-serif !important;
        width: 100%;
        transition: 0.3s;
        background: #fcfdfe;
        color: #2c324f;
        font-size: 1rem;
    }

    .custom-input:focus {
        border-color: #7571f9 !important;
        background: #fff !important;
        outline: none;
        box-shadow: 0 0 0 4px rgba(117, 113, 249, 0.1);
    }

    .custom-file {
        position: relative;
        display: flex;
        width: 100%;
        margin-bottom: 0;
    }

    .custom-file-input {
        cursor: pointer;
        position: relative;
        z-index: 2;
        width: 100%;
        height: calc(1.5em + 1.5rem + 4px);
        margin: 0;
        opacity: 0;
    }

    .custom-file-label {
        position: absolute;
        top: 0;
        right: 0;
        left: 0;
        z-index: 1;
        height: 100%;
        padding: 12px 18px;
        font-weight: 400;
        line-height: 1.5;
        color: #8e94a9;
        background-color: #fcfdfe;
        border: 2px solid #edf1f9;
        border-radius: 12px;
        display: flex;
        align-items: center;
    }

    .custom-file-label::after {
        position: absolute;
        top: -2px;
        right: -2px;
        bottom: -2px;
        z-index: 3;
        display: flex;
        align-items: center;
        justify-content: center;
        height: calc(100% + 4px);
        padding: 0 25px;
        font-weight: 700;
        color: #4a5073;
        content: "Browse";
        background-color: #f1f4f9;
        border-left: 2px solid #edf1f9;
        border-radius: 0 12px 12px 0;
    }

    .btn-swal-confirm {
        background: #7571f9 !important;
        border-radius: 8px !important;
        padding: 12px 35px !important;
        font-weight: 700 !important;
        font-size: 1rem !important;
        letter-spacing: 0.5px;
        border: none !important;
        box-shadow: none !important;
        transition: 0.3s;
    }

    .btn-swal-confirm:hover {
        background: #605cce !important;
    }

    .btn-swal-cancel {
        background: #6c757d !important;
        border-radius: 8px !important;
        padding: 12px 35px !important;
        font-weight: 700 !important;
        font-size: 1rem !important;
        letter-spacing: 0.5px;
        border: none !important;
        box-shadow: none !important;
    }

    /* Gallery */
    .image-more-btn {
        cursor: pointer;
        transition: 0.2s;
    }

    .image-more-btn:hover {
        background: #eef2ff !important;
        transform: scale(1.05);
    }

    .gallery-img-wrapper img {
        transition: 0.3s;
    }

    .gallery-img-wrapper img:hover {
        transform: scale(1.03);
        box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row">
            <div class="col-12">
                <div class="card register-card">
                    <div class="table-header-bg">
                        <div>
                            <h4 class="mb-1 font-weight-bold"><i class="fa fa-fire-extinguisher mr-2"></i> ทะเบียนถังดับเพลิง</h4>
                            <p class="mb-0 small text-white-50">Identification, Specs & Warranty</p>
                        </div>
                        <div class="d-flex flex-wrap align-items-center" style="gap: 10px;">

                            <form class="mb-0 d-flex align-items-center" onsubmit="return false;">
                                <input type="text" id="search-input" name="search" class="form-control" style="border-radius: 20px 0 0 20px; border: none; height: 38px; width: 220px; padding-left: 15px; font-size: 0.9rem;" placeholder="🔍 ค้นหารหัสทรัพย์สิน..." value="<?= htmlspecialchars($search) ?>">
                                <button type="button" class="btn btn-light" style="border-radius: 0 20px 20px 0; height: 38px; color: #7571f9; border-left: 1px solid #eee; padding: 0 15px;"><i class="fa fa-search"></i></button>
                                <button type="button" id="clear-search-btn" class="btn btn-danger ml-2 shadow-sm <?= empty($search) ? 'd-none' : '' ?>" style="border-radius: 50%; width: 38px; height: 38px; display: flex; align-items: center; justify-content: center;" title="ล้างการค้นหา" onclick="clearSearch()"><i class="fa fa-times"></i></button>
                            </form>

                            <?php if ($is_admin): ?>
                                <button class="btn btn-add-new ml-md-2" onclick="openAddModal()">
                                    <i class="fa fa-plus-circle mr-2"></i> ลงทะเบียนใหม่
                                </button>
                            <?php endif; ?>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="custom-table" id="fire-table">
                            <thead>
                                <tr class="text-center">
                                    <th class="text-left">ข้อมูลถัง (ID/ชนิด)</th>
                                    <th>รูปภาพ</th>
                                    <th>ขนาด (LBS)</th>
                                    <th>สถานะ</th>
                                    <th>วันหมดประกัน</th>
                                    <?php if ($is_admin): ?><th>จัดการ</th><?php endif; ?>
                                </tr>
                            </thead>
                            <tbody id="fire-tbody">
                                <?php if (empty($fire_list)): ?>
                                    <tr>
                                        <td colspan="<?= $is_admin ? 6 : 5 ?>" class="text-center py-5 text-muted">
                                            <?= !empty($search) ? 'ไม่พบรหัสทรัพย์สินที่ค้นหา' : 'ไม่พบข้อมูลในระบบ' ?>
                                        </td>
                                    </tr>
                                    <?php else: foreach ($fire_list as $fire): ?>
                                        <tr class="text-center">
                                            <td class="text-left">
                                                <div class="font-weight-bold text-dark" style="font-size: 1.1rem;">#<?= htmlspecialchars($fire['serial_no']) ?></div>
                                                <div class="small text-muted mt-1 mb-1">
                                                    ยี่ห้อ: <?= htmlspecialchars($fire['brand']) ?: '-' ?> | รุ่น: <?= htmlspecialchars($fire['model']) ?: '-' ?>
                                                </div>
                                                <span class="badge-type"><?= htmlspecialchars($fire['type']) ?></span>
                                            </td>
                                            <td>
                                                <div class="d-flex justify-content-center flex-wrap align-items-center">
                                                    <?php
                                                    $images = !empty($fire['images']) ? json_decode($fire['images'], true) : [];
                                                    if (!empty($images)):
                                                        $count = 0;
                                                        foreach ($images as $img):
                                                            if ($count < 2):
                                                    ?>
                                                                <a href="uploads/fire_extinguishers/<?= $img ?>" target="_blank">
                                                                    <img src="uploads/fire_extinguishers/<?= $img ?>" class="rounded shadow-sm mr-1 mb-1" style="width: 40px; height: 40px; object-fit: cover; border: 1px solid #eee;">
                                                                </a>
                                                            <?php
                                                            endif;
                                                            $count++;
                                                        endforeach;
                                                        if ($count > 2):
                                                            ?>
                                                            <div class="rounded shadow-sm d-flex align-items-center justify-content-center bg-light text-primary font-weight-bold image-more-btn"
                                                                style="width: 40px; height: 40px; border: 1px solid #eee; font-size:12px;"
                                                                data-images='<?= htmlspecialchars($fire['images'], ENT_QUOTES, 'UTF-8') ?>'
                                                                onclick="viewAllImages(this.getAttribute('data-images'))"
                                                                title="ดูรูปภาพทั้งหมด">
                                                                +<?= $count - 2 ?>
                                                            </div>
                                                        <?php
                                                        endif;
                                                    else:
                                                        ?>
                                                        <span class="text-muted small">-</span>
                                                    <?php endif; ?>
                                                </div>
                                            </td>
                                            <td><?= htmlspecialchars($fire['size']) ?></td>
                                            <td>
                                                <?php
                                                $st = !empty($fire['status']) ? $fire['status'] : 'available';
                                                $txt = $status_label[$st]['text'];
                                                $cls = $status_label[$st]['class'];
                                                ?>
                                                <span class="badge badge-<?= $cls ?> px-3 py-2 font-weight-bold" style="border-radius: 8px;"><?= $txt ?></span>
                                            </td>
                                            <td class="text-muted small font-weight-bold <?= (strtotime($fire['warranty_end']) < time() && !empty($fire['warranty_end'])) ? 'text-danger' : '' ?>">
                                                <?= !empty($fire['warranty_end']) ? date('d/m/Y', strtotime($fire['warranty_end'])) : '-' ?>
                                            </td>
                                            <?php if ($is_admin): ?>
                                                <td>
                                                    <button class="btn-action btn-edit-soft" onclick='openEditModal(<?= json_encode($fire) ?>)' title="แก้ไข"><i class="fa fa-pen"></i></button>
                                                    <button class="btn-action btn-delete-soft" onclick="deleteFire(<?= $fire['id'] ?>)" title="ลบ"><i class="fa fa-trash"></i></button>
                                                </td>
                                            <?php endif; ?>
                                        </tr>
                                <?php endforeach;
                                endif; ?>
                            </tbody>
                        </table>
                    </div>

                    <div class="card-footer bg-white border-0 py-4 d-flex justify-content-center" id="pagination-container">
                        <?php include('actions/pagination.php'); ?>
                    </div>
                    
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    const userCanManage = <?= json_encode($is_admin); ?>;
    const colSpanCount = <?= $is_admin ? 6 : 5 ?>;

    // --- ระบบ Real-time Search ---
    let searchTimer;
    const searchInput = document.getElementById('search-input');
    const tbody = document.getElementById('fire-tbody');
    const paginationContainer = document.getElementById('pagination-container');
    const clearBtn = document.getElementById('clear-search-btn');

    if (searchInput) {
        searchInput.addEventListener('input', function() {
            clearTimeout(searchTimer);
            const keyword = this.value;

            if (keyword.trim() !== '') {
                clearBtn.classList.remove('d-none');
            } else {
                clearBtn.classList.add('d-none');
            }

            // แสดงสถานะหมุนรอโหลด
            tbody.innerHTML = `<tr><td colspan="${colSpanCount}" class="text-center py-5 text-muted"><i class="fa fa-spinner fa-spin fa-2x mb-3 text-primary"></i><br>กำลังค้นหา...</td></tr>`;

            // หน่วงเวลา 0.4 วิหลังหยุดพิมพ์ ค่อยดึงข้อมูล (Debounce)
            searchTimer = setTimeout(() => {
                fetch('fire_registration.php?search=' + encodeURIComponent(keyword))
                    .then(response => response.text())
                    .then(html => {
                        const parser = new DOMParser();
                        const doc = parser.parseFromString(html, 'text/html');

                        // เปลี่ยนตารางและหน้า Pagination แบบไม่รีเฟรชหน้า
                        tbody.innerHTML = doc.getElementById('fire-tbody').innerHTML;

                        const newPagination = doc.getElementById('pagination-container');
                        if (newPagination && paginationContainer) {
                            paginationContainer.innerHTML = newPagination.innerHTML;
                        }
                    })
                    .catch(err => {
                        tbody.innerHTML = `<tr><td colspan="${colSpanCount}" class="text-center py-5 text-danger">เกิดข้อผิดพลาดในการค้นหา</td></tr>`;
                    });
            }, 400);
        });
    }

    function clearSearch() {
        if (searchInput) {
            searchInput.value = '';
            searchInput.dispatchEvent(new Event('input')); // ทริกเกอร์ให้ดึงข้อมูลทั้งหมดใหม่
        }
    }


    // --- ระบบ Popup และฟอร์มเดิม ---
    let currentOldImages = [];
    let selectedFilesTransfer = new DataTransfer();

    function viewAllImages(imagesStr) {
        try {
            const images = JSON.parse(imagesStr);
            if (!images || images.length === 0) return;

            let html = '<div class="d-flex flex-wrap justify-content-center gallery-img-wrapper" style="gap: 15px;">';
            images.forEach(img => {
                html += `<a href="uploads/fire_extinguishers/${img}" target="_blank">
                            <img src="uploads/fire_extinguishers/${img}" style="width: 140px; height: 140px; object-fit: cover; border-radius: 15px; border: 2px solid #edf1f9; box-shadow: 0 4px 8px rgba(0,0,0,0.05);">
                         </a>`;
            });
            html += '</div>';

            Swal.fire({
                title: '<h4 style="font-weight: 800; color: #7571f9;"><i class="fa fa-images mr-2"></i> รูปภาพทั้งหมด</h4>',
                html: html,
                width: '600px',
                showCloseButton: true,
                showConfirmButton: false,
                customClass: {
                    popup: 'rounded-35'
                }
            });
        } catch (e) {
            console.error("Error parsing images: ", e);
        }
    }

    function generateOldImagePreview(imagesStr) {
        try {
            const images = JSON.parse(imagesStr);
            let html = '';
            images.forEach(img => {
                html += `<img src="uploads/fire_extinguishers/${img}" style="width: 65px; height: 65px; object-fit: cover; border-radius: 10px; margin: 0 8px 8px 0; border: 2px solid #edf1f9;">`;
            });
            return html;
        } catch (e) {
            return '';
        }
    }

    function generateFireForm(data = {}, isEdit = false) {
        return `
        <div class="swal-custom-container" style="padding: 0; margin-top: 10px;">
            <div class="section-title">ข้อมูลพื้นฐาน</div>
            <div class="row">
                <div class="col-md-12 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-barcode mr-1" style="color: #8e94a9;"></i> รหัสทรัพย์สิน / Serial Number <span class="text-danger">*</span></label>
                    <input id="swal-serial" class="custom-input" placeholder="เช่น FE-001" value="${data.serial_no || ''}">
                </div>
                <div class="col-md-4 mb-3 text-left">
                    <label class="swal-form-label">ชนิดถังดับเพลิง</label>
                    <select id="swal-type" class="custom-input">
                        <option value="ผงเคมีแห้ง" ${data.type == 'ผงเคมีแห้ง' ? 'selected' : ''}>ผงเคมีแห้ง</option>
                        <option value="CO2" ${data.type == 'CO2' ? 'selected' : ''}>CO2</option>
                        <option value="สารสะอาด" ${data.type == 'สารสะอาด' ? 'selected' : ''}>สารสะอาด</option>
                        <option value="โฟม" ${data.type == 'โฟม' ? 'selected' : ''}>โฟม</option>
                    </select>
                </div>
                <div class="col-md-4 mb-3 text-left">
                    <label class="swal-form-label">ขนาด (ปอนด์)</label>
                    <input type="number" id="swal-size" class="custom-input" value="${data.size || '10'}">
                </div>
                <div class="col-md-4 mb-3 text-left">
                    <label class="swal-form-label text-primary">สถานะ (Status)</label>
                    <select id="swal-status" class="custom-input font-weight-bold">
                        <option value="available" ${data.status == 'available' || !data.status ? 'selected' : ''}>พร้อมใช้งาน</option>
                        <option value="repair" ${data.status == 'repair' ? 'selected' : ''}>ส่งซ่อม</option>
                        <option value="damage" ${data.status == 'damage' ? 'selected' : ''}>ชำรุด</option>
                    </select>
                </div>
            </div>

            <div class="section-title mt-2">ข้อมูลสเปค & ผู้ผลิต</div>
            <div class="row">
                <div class="col-md-6 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-tag mr-1 text-info"></i> ยี่ห้อ (Brand)</label>
                    <input id="swal-brand" class="custom-input" placeholder="เช่น Fire Rating" value="${data.brand || ''}">
                </div>
                <div class="col-md-6 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-tags mr-1 text-info"></i> รุ่น (Model)</label>
                    <input id="swal-model" class="custom-input" placeholder="เช่น 10LBS-PRO" value="${data.model || ''}">
                </div>
                <div class="col-md-12 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-industry mr-1 text-warning"></i> ผู้ผลิต / ตัวแทนจำหน่าย</label>
                    <input id="swal-manufacturer" class="custom-input" placeholder="ชื่อบริษัท..." value="${data.manufacturer || ''}">
                </div>
            </div>

            <div class="section-title mt-2">ข้อมูลการผลิตและการรับประกัน</div>
            <div class="row">
                <div class="col-md-4 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-calendar-alt mr-1 text-secondary"></i> วันที่ผลิต</label>
                    <input type="date" id="swal-mfg" class="custom-input" value="${data.mfg_date || ''}">
                </div>
                <div class="col-md-4 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-shield-alt mr-1 text-success"></i> เริ่มประกัน</label>
                    <input type="date" id="swal-war-start" class="custom-input" value="${data.warranty_start || ''}">
                </div>
                <div class="col-md-4 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-calendar-times mr-1 text-danger"></i> หมดประกัน</label>
                    <input type="date" id="swal-war-end" class="custom-input" value="${data.warranty_end || ''}">
                </div>
            </div>

            <div class="row mt-3">
                <div class="col-12 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-images mr-1 text-primary"></i> รูปภาพถัง (เลือกเพิ่มได้หลายรูป)</label>
                    <div class="custom-file">
                        <input type="file" id="swal-images" class="custom-file-input" accept="image/*" multiple onchange="previewMultipleImages(this)">
                        <label class="custom-file-label" for="swal-images">เลือกรูปภาพเพิ่ม...</label>
                    </div>
                    
                    ${isEdit ? `
                    <div class="mt-3">
                        <label class="swal-form-label text-muted small mb-1">รูปภาพเดิมที่อยู่ในระบบ:</label>
                        <div id="old-image-preview" class="d-flex flex-wrap"></div>
                    </div>
                    ` : ''}

                    <div class="mt-2">
                        <div id="multiple-image-preview" class="d-flex flex-wrap"></div>
                    </div>
                </div>
            </div>
        </div>`;
    }

    function renderOldImages() {
        const container = document.getElementById('old-image-preview');
        if (!container) return;
        container.innerHTML = '';
        if (currentOldImages.length === 0) {
            container.innerHTML = '<span class="text-muted small">- ไม่มีรูปภาพเดิม -</span>';
            return;
        }
        currentOldImages.forEach((img, index) => {
            container.innerHTML += `
                <div class="position-relative d-inline-block" style="margin: 0 8px 8px 0; transition: 0.3s;">
                    <img src="uploads/fire_extinguishers/${img}" style="width: 65px; height: 65px; object-fit: cover; border-radius: 10px; border: 2px solid #edf1f9; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
                    <span class="badge badge-danger position-absolute shadow-sm" 
                          style="top: -6px; right: -6px; cursor: pointer; border-radius: 50%; padding: 5px 8px; font-size: 11px; z-index: 10;" 
                          onclick="removeOldImage(${index})" title="ลบรูปเดิม">
                        <i class="fa fa-times"></i>
                    </span>
                </div>
            `;
        });
    }

    window.removeOldImage = function(index) {
        currentOldImages.splice(index, 1);
        renderOldImages();
    }

    window.previewMultipleImages = function(input) {
        selectedFilesTransfer = new DataTransfer();
        if (input.files && input.files.length > 0) {
            Array.from(input.files).forEach(file => {
                selectedFilesTransfer.items.add(file);
            });
        }
        renderNewImagesPreview('swal-images');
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
                    <div class="position-relative d-inline-block" style="margin: 0 8px 8px 0; transition: 0.3s;">
                        <img src="${e.target.result}" style="width: 65px; height: 65px; object-fit: cover; border-radius: 10px; border: 2px solid #28a745; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
                        <span class="badge badge-danger position-absolute shadow-sm" 
                              style="top: -6px; right: -6px; cursor: pointer; border-radius: 50%; padding: 5px 8px; font-size: 11px; z-index: 10;" 
                              onclick="removeNewImage(${index}, '${inputId}')" title="ยกเลิกรูปนี้">
                            <i class="fa fa-times"></i>
                        </span>
                    </div>
                `;
            }
            reader.readAsDataURL(file);
        });

        if (fileNames.length > 0) {
            $(input).next('.custom-file-label').html(fileNames.length > 1 ? `เลือกแล้ว ${fileNames.length} ไฟล์` : fileNames[0]);
        } else {
            $(input).next('.custom-file-label').html('เลือกรูปภาพเพิ่ม...');
        }
    }

    async function openAddModal() {
        if (!userCanManage) return;
        selectedFilesTransfer = new DataTransfer();
        currentOldImages = [];

        const {
            value: v
        } = await Swal.fire({
            title: 'ขึ้นทะเบียนใหม่',
            html: generateFireForm({}, false),
            width: '700px',
            showCancelButton: true,
            confirmButtonText: 'บันทึกข้อมูล',
            cancelButtonText: 'Cancel',
            customClass: {
                popup: 'rounded-35',
                confirmButton: 'btn-swal-confirm',
                cancelButton: 'btn-swal-cancel'
            },
            buttonsStyling: false,
            preConfirm: () => getFormValues()
        });
        if (v) sendData(v, 'add');
    }

    async function openEditModal(data) {
        if (!userCanManage) return;

        try {
            currentOldImages = data.images ? JSON.parse(data.images) : [];
        } catch (e) {
            currentOldImages = [];
        }
        selectedFilesTransfer = new DataTransfer();

        const {
            value: v
        } = await Swal.fire({
            title: 'แก้ไขข้อมูลทะเบียน',
            html: generateFireForm(data, true),
            width: '700px',
            showCancelButton: true,
            confirmButtonText: 'อัปเดตข้อมูล',
            cancelButtonText: 'Cancel',
            customClass: {
                popup: 'rounded-35',
                confirmButton: 'btn-swal-confirm',
                cancelButton: 'btn-swal-cancel'
            },
            buttonsStyling: false,
            didOpen: () => {
                renderOldImages();
            },
            preConfirm: () => {
                let values = getFormValues();
                if (values) values.id = data.id;
                return values;
            }
        });
        if (v) sendData(v, 'update');
    }

    function deleteFire(id) {
        if (!userCanManage) return;
        Swal.fire({
            title: 'ลบข้อมูลถัง?',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'ยืนยันการลบ',
            cancelButtonText: 'Cancel',
            customClass: {
                popup: 'rounded-35',
                confirmButton: 'btn-swal-confirm bg-danger',
                cancelButton: 'btn-swal-cancel'
            },
            buttonsStyling: false
        }).then((result) => {
            if (result.isConfirmed) sendData({
                id: id
            }, 'delete');
        });
    }

    function getFormValues() {
        const serial = document.getElementById('swal-serial').value;
        if (!serial) {
            Swal.showValidationMessage('กรุณากรอกรหัสทรัพย์สิน');
            return false;
        }
        return {
            serial_no: serial,
            type: document.getElementById('swal-type').value,
            size: document.getElementById('swal-size').value,
            status: document.getElementById('swal-status').value,
            brand: document.getElementById('swal-brand').value,
            model: document.getElementById('swal-model').value,
            manufacturer: document.getElementById('swal-manufacturer').value,
            mfg_date: document.getElementById('swal-mfg').value,
            warranty_start: document.getElementById('swal-war-start').value,
            warranty_end: document.getElementById('swal-war-end').value
        };
    }

    function sendData(data, action) {
        const fd = new FormData();
        Object.keys(data).forEach(k => fd.append(k, data[k]));
        fd.append('action', action);

        fd.append('existing_images', JSON.stringify(currentOldImages));

        const fileInput = document.getElementById('swal-images');
        if (fileInput && fileInput.files.length > 0) {
            for (let i = 0; i < fileInput.files.length; i++) {
                fd.append('images[]', fileInput.files[i]);
            }
        }

        fetch('actions/fire_db.php', {
            method: 'POST',
            body: fd
        }).then(() => location.reload());
    }
</script>

<?php include('footer.php'); ?>