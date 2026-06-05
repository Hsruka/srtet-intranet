<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

$is_admin = (isset($can_manage) && $can_manage) ? true : false;

// 2. ดึงค่าค้นหาและสร้างเงื่อนไข
$search_station = $mysqli->real_escape_string($_GET['station'] ?? '');
$search_serial = $mysqli->real_escape_string($_GET['serial'] ?? '');

$where = " WHERE (fe.status NOT IN ('repair', 'damage') OR fl.serial_no IS NULL OR fl.serial_no = '') ";
if (!empty($search_station)) $where .= " AND fl.station_name = '$search_station' ";
if (!empty($search_serial)) {
    // ให้ค้นหาจากคอลัมน์ serial_no หรือ fhc_num อย่างใดอย่างหนึ่ง
    $where .= " AND (fl.serial_no LIKE '%$search_serial%' OR fl.fhc_num LIKE '%$search_serial%') ";
}

$query_params = $_GET;
unset($query_params['page']);
$search_param = !empty($query_params) ? "&" . http_build_query($query_params) : "";

// 3. ย้ายบล็อก Export PDF มาไว้ตรงนี้ ก่อนที่จะส่ง Output ใดๆ ออกไปที่หน้าเว็บ
if (isset($_GET['export_pdf']) && $_GET['export_pdf'] === '1') {
    if (!$is_admin) {
        header("Location: fire_location.php");
        exit;
    }

    $sql_export = "SELECT fl.*, fe.status FROM fire_locations fl 
                   LEFT JOIN fire_extinguishers fe ON fl.serial_no = fe.serial_no 
                   $where ORDER BY fl.id DESC";

    $res = $mysqli->query($sql_export);
    $rows = [];
    if ($res) {
        while ($row = $res->fetch_assoc()) {
            $rows[] = $row;
        }
    }

    require_once(__DIR__ . '/lib_pdf_loc.php');
    export_location_pdf_custom($rows);
    exit;
}

// 4. หลังจากเช็คเรื่องดาวน์โหลด PDF เสร็จแล้ว ค่อยเรียกส่วนประกอบหน้าเว็บ
include('header.php');
include('sidebar.php');

$limit = 6;
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

$count_query = "SELECT COUNT(*) as total FROM fire_locations fl LEFT JOIN fire_extinguishers fe ON fl.serial_no = fe.serial_no " . $where;
$total_res = $mysqli->query($count_query);
$total_records = $total_res ? $total_res->fetch_assoc()['total'] : 0;
$total_pages = ceil($total_records / $limit);

$loc_query = "SELECT fl.* FROM fire_locations fl LEFT JOIN fire_extinguishers fe ON fl.serial_no = fe.serial_no " . $where . " LIMIT $limit OFFSET $offset";
$loc_res = $mysqli->query($loc_query);
$location_list = [];
if ($loc_res) {
    while ($row = $loc_res->fetch_assoc()) {
        $location_list[] = $row;
    }
}

$fe_res = $mysqli->query("SELECT serial_no FROM fire_extinguishers WHERE status = 'available' OR status IS NULL OR status = '' ORDER BY serial_no ASC");
$fe_list = [];
if ($fe_res) {
    while ($row = $fe_res->fetch_assoc()) {
        $fe_list[] = $row['serial_no'];
    }
}

// สร้าง URL ควบคุม Pagination เพื่อไม่ให้ค่า Search หายเวลาเปลี่ยนหน้า
$params = $_GET;
unset($params['page']);
$query_string = http_build_query($params);
$page_url = "?" . (!empty($query_string) ? $query_string . "&" : "");
?>

<style>
    /* Modern UI Variables */
    :root {
        --primary: #ff758c;
        --bg: #f4f7fd;
    }

    .content-body {
        background: var(--bg) !important;
        padding-top: 25px !important;
    }

    .card-modern {
        border-radius: 25px;
        border: none;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
        background: #fff;
        overflow: hidden;
    }

    .header-gradient {
        background: var(--bg-gradient);
        padding: 30px;
        color: #fff;
    }

    .form-control {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 12px;
    }

    /* Card Styling */
    .register-card {
        border-radius: 25px;
        border: none;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
        background: #fff;
        overflow: hidden;
    }

    .table thead {
        background: #f8fafc;
    }

    .table th {
        border: none !important;
        font-size: 0.8rem;
        text-transform: uppercase;
        color: #64748b;
        padding: 18px !important;
    }

    .table td {
        padding: 18px !important;
        vertical-align: middle !important;
        color: #334155;
    }

    .table-hover tbody tr:hover {
        background: #fdf2f4;
        cursor: pointer;
    }

    /* Header Gradient */
    .table-header-bg {
        background: linear-gradient(135deg, var(--primary) 0%, #ff9a9e 100%);
        padding: 30px;
        color: #fff;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .table-responsive {
        padding: 15px 25px 0px 25px;
    }

    /* Table Styling */
    .custom-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 12px;
    }

    .custom-table thead th {
        border: none;
        color: #8e94a9;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.75rem;
        padding: 15px 20px;
    }

    .custom-table tbody tr {
        background: #fff;
        transition: 0.3s;
    }

    .custom-table tbody tr:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.05);
    }

    .custom-table tbody td {
        padding: 18px 20px;
        border-top: 1px solid #f1f4f9;
        border-bottom: 1px solid #f1f4f9;
        vertical-align: middle;
    }

    .custom-table tbody td:first-child {
        border-left: 1px solid #f1f4f9;
        border-radius: 15px 0 0 15px;
    }

    .custom-table tbody td:last-child {
        border-right: 1px solid #f1f4f9;
        border-radius: 0 15px 15px 0;
    }

    /* ขยายขนาด Switch ให้เลื่อนง่ายและสวยงาม */
    .custom-switch.custom-switch-lg .custom-control-label {
        padding-left: 2.5rem;
        padding-bottom: 1.5rem;
    }

    .custom-switch.custom-switch-lg .custom-control-label::before {
        height: 1.5rem;
        width: 3rem;
        border-radius: 3rem;
    }

    .custom-switch.custom-switch-lg .custom-control-label::after {
        height: calc(1.5rem - 4px);
        width: calc(1.5rem - 4px);
        border-radius: 3rem;
    }

    .custom-switch.custom-switch-lg .custom-control-input:checked~.custom-control-label::after {
        transform: translateX(1.5rem);
    }

    .btn-add-new {
        background: #fff;
        color: #ff758c;
        border: none;
        border-radius: 50px;
        padding: 10px 25px;
        font-weight: 700;
        box-shadow: 0 8px 15px rgba(0, 0, 0, 0.1);
        transition: 0.3s;
    }

    .btn-add-new:hover {
        background: #fff;
        transform: translateY(-2px);
        box-shadow: 0 12px 20px rgba(0, 0, 0, 0.15);
    }

    /* Buttons */
    .btn-action {
        width: 38px;
        height: 38px;
        border-radius: 12px;
        border: none;
        transition: 0.3s;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        margin: 0 2px;
    }

    .btn-edit-soft {
        background: #f0f3ff;
        color: #4e73df;
    }

    .btn-delete-soft {
        background: #fff1f1;
        color: #e74a3b;
    }

    .btn-qr-soft {
        background: #f0fdf4;
        color: #16a34a;
    }

    .btn-edit {
        background: #eff6ff;
        color: #2563eb;
    }

    .btn-delete {
        background: #fef2f2;
        color: #dc2626;
    }

    .btn-qr {
        background: #f0fdf4;
        color: #16a34a;
    }

    .btn-action:hover {
        transform: scale(1.1);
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
        border-radius: 14px !important;
        border: 2px solid #edf1f9 !important;
        padding: 12px 15px !important;
        font-family: 'Sarabun', sans-serif !important;
        width: 100%;
        transition: 0.3s;
        background: #f8fafc;
    }

    .custom-input:focus {
        border-color: #ff9a9e !important;
        background: #fff !important;
        outline: none;
    }

    /* Toggle Switch สำหรับตู้ FHC */
    .switch {
        position: relative;
        display: inline-block;
        width: 50px;
        height: 26px;
    }

    .switch input {
        opacity: 0;
        width: 0;
        height: 0;
    }

    .slider {
        position: absolute;
        cursor: pointer;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background-color: #ccc;
        transition: .4s;
        border-radius: 34px;
    }

    .slider:before {
        position: absolute;
        content: "";
        height: 18px;
        width: 18px;
        left: 4px;
        bottom: 4px;
        background-color: white;
        transition: .4s;
        border-radius: 50%;
    }

    input:checked+.slider {
        background-color: #ff758c;
    }

    input:checked+.slider:before {
        transform: translateX(24px);
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="card register-card">
            <div class="table-header-bg">
                <div>
                    <h4 class="mb-1 font-weight-bold"><i class="fa fa-map-marked-alt mr-2"></i> จัดการสถานที่ติดตั้ง</h4>
                    <p class="mb-0 opacity-75">Location & QR Management</p>
                </div>
                <?php if ($is_admin): ?>
                    <button class="btn btn-light rounded-pill px-4" onclick="openAddModal()">
                        <i class="fa fa-plus-circle text-danger mr-2"></i><b>เพิ่มสถานที่</b>
                    </button>
                <?php endif; ?>
            </div>

            <div class="p-4 bg-light border-bottom">
                <form method="GET" action="" class="row align-items-end">
                    <div class="col-md-4">
                        <label class="small text-muted font-weight-bold">สถานี:</label>
                        <select name="station" class="form-control rounded-lg">
                            <option value="">-- เลือกสถานีทั้งหมด --</option>
                            <?php $stations = ['TLC', 'BMR', 'BSN', 'CTK', 'WSN', 'BKH', 'TSH', 'LAK', 'KHA', 'DMG', 'LHK', 'RST'];
                            foreach ($stations as $s) echo "<option value='$s' " . (($_GET['station'] ?? '') == $s ? 'selected' : '') . ">$s</option>"; ?>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label class="font-weight-bold small text-muted">รหัสถัง / ตู้ FHC:</label>
                        <input type="text" name="serial" class="form-control rounded-lg" placeholder="เช่น FE-01 หรือ FHC-01..." value="<?= htmlspecialchars($_GET['serial'] ?? '') ?>">
                    </div>
                    <div class="col-md-5 text-right">
                        <button type="submit" class="btn btn-primary rounded-lg px-4"><i class="fa fa-search mr-2"></i> ค้นหา</button>
                        <a href="fire_location.php" class="btn btn-secondary rounded-lg"><i class="fa fa-sync-alt"></i> ล้างค่า</a>

                        <?php if ($is_admin): ?>
                            <button type="button" class="btn btn-danger rounded-lg text-white ml-2" data-toggle="modal" data-target="#exportPdfModal">
                                <i class="fa fa-file-pdf mr-2"></i> Export PDF
                            </button>
                        <?php endif; ?>
                    </div>
                </form>
            </div>

            <div class="table-responsive">
                <table class="custom-table">
                    <thead>
                        <tr class="text-center">
                            <th class="text-left">รหัสถัง</th>
                            <th class="text-left">สถานี</th>
                            <th>ชั้น</th>
                            <th class="text-left">จุดติดตั้ง</th>
                            <th>ตู้ FHC</th>
                            <th>QR Code</th>
                            <th>วันที่ติดตั้ง</th>
                            <?php if ($is_admin): ?><th>จัดการ</th><?php endif; ?>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (empty($location_list)): ?>
                            <tr>
                                <td colspan="7" class="text-center py-5 text-muted">ไม่พบข้อมูลในระบบ</td>
                            </tr>
                            <?php else: foreach ($location_list as $loc): ?>
                                <tr class="text-center">
                                    <td class="text-left font-weight-bold text-danger"><?= htmlspecialchars($loc['serial_no'] ?: '-') ?></td>
                                    <td class="text-left font-weight-bold text-dark"><?= htmlspecialchars($loc['station_name']) ?></td>
                                    <td><?= htmlspecialchars($loc['location_building']) ?: '-' ?></td>
                                    <td class="text-left text-muted small"><?= htmlspecialchars($loc['location_detail']) ?: '-' ?></td>
                                    <td><?= $loc['is_fhc'] ? '<span class="badge badge-info rounded-pill px-3">' . htmlspecialchars($loc['fhc_num']) . '</span>' : '-' ?></td>
                                    <td>
                                        <?php $qr = $loc['is_fhc'] ? $loc['fhc_num'] : $loc['serial_no']; ?>
                                        <button class="btn-action btn-qr-soft" onclick="showQR('<?= htmlspecialchars($qr) ?>')"><i class="fa fa-qrcode"></i></button>
                                    </td>
                                    <td><?= htmlspecialchars($loc['install_date'] ?: '-') ?></td>
                                    <?php if ($is_admin): ?>
                                        <td>
                                            <button class="btn-action btn-edit-soft" onclick='openEditModal(<?= json_encode($loc) ?>)'><i class="fa fa-pen"></i></button>
                                            <button class="btn-action btn-delete-soft" onclick="deleteLocation(<?= $loc['id'] ?>)"><i class="fa fa-trash"></i></button>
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

<div class="modal fade" id="exportPdfModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content" style="border-radius: 20px;">
            <div class="modal-header">
                <h5 class="font-weight-bold">เลือกเงื่อนไข Export PDF</h5>
            </div>
            <div class="modal-body">
                <form action="fire_location.php" method="GET">
                    <input type="hidden" name="export_pdf" value="1">
                    <div class="form-group">
                        <label>เลือกสถานี</label>
                        <select name="station" class="form-control">
                            <option value="">ทุกสถานี</option>
                            <?php $stations = ['TLC', 'BMR', 'BSN', 'CTK', 'WSN', 'BKH', 'TSH', 'LAK', 'KHA', 'DMG', 'LHK', 'RST'];
                            foreach ($stations as $s) echo "<option value='$s'>$s</option>"; ?>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>หรือระบุรหัส (ถัง/ตู้)</label>
                        <input type="text" name="serial" class="form-control" placeholder="เช่น FE-001">
                    </div>
                    <button type="submit" class="btn btn-danger btn-block">ดาวน์โหลด PDF</button>
                </form>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="qrModal" tabindex="-1">
    <div class="modal-dialog modal-sm modal-dialog-centered">
        <div class="modal-content text-center shadow" style="border-radius: 25px; border:none;">
            <div class="modal-body p-4">
                <h5 class="font-weight-bold mb-3 text-dark">QR Code</h5>
                <div class="bg-light p-3 rounded-lg d-inline-block mb-3">
                    <img id="qrImage" src="" style="width: 180px; height: 180px;">
                </div>
                <p id="qrText" class="font-weight-bold mb-4" style="color: #7571f9; font-size: 1.1rem; letter-spacing: 1px;"></p>
                <button class="btn btn-secondary btn-block rounded-pill font-weight-bold" data-dismiss="modal">ปิดหน้าต่าง</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script>
    const userCanManage = <?= json_encode($is_admin); ?>;
    const paginationContainer = document.getElementById('pagination-container');
    const feList = <?= json_encode($fe_list); ?>;

    function generateLocationForm(data = {}) {
        let feOptions = '<option value="">-- เลือกหมายเลขถัง --</option>';
        feList.forEach(fe => {
            let selected = (data.serial_no === fe) ? 'selected' : '';
            feOptions += `<option value="${fe}" ${selected}>${fe}</option>`;
        });

        const stations = ['TLC', 'BMR', 'BSN', 'CTK', 'WSN', 'BKH', 'TSH', 'LAK', 'KHA', 'DMG', 'LHK', 'RST'];
        let stationOptions = '<option value="">-- เลือกสถานี --</option>';
        stations.forEach(st => {
            let selected = (data.station_name === st) ? 'selected' : '';
            stationOptions += `<option value="${st}" ${selected}>${st}</option>`;
        });

        const floors = ['ชั้น G', 'ชั้น CC', 'ชั้น PF', 'ชั้น LD', 'ชั้น CT'];
        let floorOptions = '<option value="">-- เลือกชั้น --</option>';
        floors.forEach(f => {
            let selected = (data.location_building === f) ? 'selected' : '';
            floorOptions += `<option value="${f}" ${selected}>${f}</option>`;
        });

        const fhcDisplay = (data.is_fhc == 1) ? '' : 'd-none';

        return `
        <div class="swal-custom-container" style="padding: 0 5px;">
            <div class="row">
                <div class="col-12 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-fire-extinguisher mr-1 text-danger"></i> หมายเลขถังที่ติดตั้ง</label>
                    <select id="swal-serial" class="form-control" style="border-radius:12px;">
                        ${feOptions}
                    </select>
                </div>
                <div class="col-6 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-university mr-1 text-primary"></i> ชื่อสถานี </label>
                    <select id="swal-station" class="form-control" style="border-radius:12px;">
                        ${stationOptions}
                    </select>
                </div>
                <div class="col-6 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-building mr-1 text-info"></i> ชั้นที่ติดตั้ง</label>
                    <select id="swal-loc-building" class="form-control" style="border-radius:12px;">
                        ${floorOptions}
                    </select>
                </div>
                <div class="col-12 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-calendar-alt mr-1 text-primary"></i> วันที่ติดตั้ง</label>
                    <input type="date" id="swal-install-date" class="form-control" style="border-radius:12px;" value="${data.install_date || '<?= date('Y-m-d') ?>'}">
                </div>
                <div class="col-12 mb-3 text-left">
                    <label class="swal-form-label"><i class="fa fa-map-marker-alt mr-1 text-danger"></i> จุดติดตั้งระบุเจาะจง</label>
                    <input id="swal-loc-detail" class="form-control" style="border-radius:12px;" placeholder="เช่น เสาต้นที่ 4, ข้างประตูทางหนีไฟ" value="${data.location_detail || ''}">
                </div>

                <div class="col-12 mb-3 mt-1 d-flex align-items-center">
                    <label class="swal-form-label mb-0 mr-3">ติดตั้งในตู้ FHC หรือไม่?</label>
                    <div class="custom-control custom-switch custom-switch-lg">
                        <input type="checkbox" class="custom-control-input" id="swal-is-fhc" ${data.is_fhc == 1 ? 'checked' : ''} onchange="document.getElementById('fhc-num-container').classList.toggle('d-none', !this.checked)">
                        <label class="custom-control-label" for="swal-is-fhc" style="cursor:pointer;"></label>
                    </div>
                </div>

                <div class="col-12 mb-3 text-left ${fhcDisplay}" id="fhc-num-container">
                    <label class="swal-form-label"><i class="fa fa-hashtag mr-1 text-primary"></i> หมายเลขตู้ FHC</label>
                    <input id="swal-fhc-num" class="form-control" style="border-radius:12px;" placeholder="เช่น FHC-G-01" value="${data.fhc_num || ''}">
                </div>
            </div>
        </div>`;
    }

    async function openAddModal() {
        if (!userCanManage) return;
        const {
            value: v
        } = await Swal.fire({
            title: '<h3 style="font-weight:800; margin-top:10px;">เพิ่มสถานที่ใหม่</h3>',
            html: generateLocationForm(),
            showCancelButton: true,
            confirmButtonText: 'บันทึกข้อมูล',
            confirmButtonColor: '#ff758c',
            preConfirm: () => getFormValues()
        });
        if (v) sendData(v, 'add');
    }

    async function openEditModal(data) {
        if (!userCanManage) return;
        const {
            value: v
        } = await Swal.fire({
            title: '<h3 style="font-weight:800; margin-top:10px;">แก้ไขสถานที่</h3>',
            html: generateLocationForm(data),
            showCancelButton: true,
            confirmButtonText: 'อัปเดตข้อมูล',
            confirmButtonColor: '#ff758c',
            cancelButtonText: 'ยกเลิก',
            customClass: {
                popup: 'rounded-35'
            },
            preConfirm: () => {
                let values = getFormValues();
                if (values) values.id = data.id;
                return values;
            }
        });
        if (v) sendData(v, 'update');
    }

    function deleteLocation(id) {
        if (!userCanManage) return;
        Swal.fire({
            title: 'ยืนยันการลบสถานที่?',
            text: "หากลบแล้วจะไม่สามารถกู้คืนได้",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#ff5e5e',
            confirmButtonText: 'ยืนยันการลบ'
        }).then((result) => {
            if (result.isConfirmed) sendData({
                id: id
            }, 'delete');
        });
    }

    function getFormValues() {
        const station = document.getElementById('swal-station').value;
        const building = document.getElementById('swal-loc-building').value;
        if (!station) {
            Swal.showValidationMessage('กรุณาระบุชื่อสถานี');
            return false;
        }
        if (!building) {
            Swal.showValidationMessage('กรุณาเลือกชั้น');
            return false;
        }

        const isFhc = document.getElementById('swal-is-fhc').checked ? 1 : 0;
        const fhcNum = isFhc ? document.getElementById('swal-fhc-num').value : '';

        return {
            serial_no: document.getElementById('swal-serial').value,
            station_name: station,
            location_building: building,
            location_detail: document.getElementById('swal-loc-detail').value,
            install_date: document.getElementById('swal-install-date').value,
            is_fhc: isFhc,
            fhc_num: fhcNum
        };
    }

    function sendData(data, action) {
        const fd = new FormData();
        Object.keys(data).forEach(k => fd.append(k, data[k]));
        fd.append('action', action);
        fetch('actions/fire_location_db.php', {
                method: 'POST',
                body: fd
            })
            .then(() => location.reload());
    }

    function showQR(data) {
        document.getElementById('qrImage').src = "https://api.qrserver.com/v1/create-qr-code/?size=300x300&data=" + encodeURIComponent(data);
        document.getElementById('qrText').innerText = data;
        $('#qrModal').modal('show');
    }
</script>

<?php include('footer.php'); ?>