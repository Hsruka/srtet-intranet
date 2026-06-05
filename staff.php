<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');


// --- 1. กำหนดเงื่อนไข $where ก่อนสิ่งอื่นใดเพื่อให้ Export นำไปใช้ได้ ---
$where = " WHERE rec_status = 1 AND staff_status = 1 ";
$url_params = "";

if (!empty($_GET['search_name'])) {
    $search = mysqli_real_escape_string($mysqli, $_GET['search_name']);
    $where .= " AND staff_name LIKE '%$search%' ";
    $url_params .= "&search_name=" . urlencode($_GET['search_name']);
}
if (!empty($_GET['id_sec'])) {
    $dept_filter = mysqli_real_escape_string($mysqli, $_GET['id_sec']);
    $where .= " AND id_sec = '$dept_filter' ";
    $url_params .= "&id_sec=" . urlencode($_GET['id_sec']);
}

// --- 2. ส่วนจัดการ Export Excel ---
if (isset($_GET['export']) && $_GET['export'] === '1') {
    if (!$can_manage) {
        header("Location: staff.php");
        exit;
    }

    // ใช้ $where ที่กำหนดไว้ด้านบน
    $res = $mysqli->query("SELECT * FROM staff $where ORDER BY priority ASC, id_no ASC");
    $rows = [];
    if ($res) {
        while ($row = $res->fetch_assoc()) {
            $rows[] = $row;
        }
    }

    if (file_exists('lib_excel_staff.php')) {
        require_once('lib_excel_staff.php');
        export_staff_excel($rows);
    }
    exit;
}

// --- 3. ส่วนจัดการ Export PDF ---
if (isset($_GET['export_pdf']) && $_GET['export_pdf'] === '1') {
    if (!$can_manage) {
        header("Location: staff.php");
        exit;
    }

    // ตอนนี้ $where จะไม่ Undefined แล้ว
    $res = $mysqli->query("SELECT * FROM staff $where ORDER BY priority ASC, id_no ASC");
    $rows = [];
    if ($res) {
        while ($row = $res->fetch_assoc()) {
            $rows[] = $row;
        }
    }

    if (file_exists('lib_pdf_staff.php')) {
        require_once('lib_pdf_staff.php');
        export_staff_pdf($rows);
    }
    exit;
}

include('header.php');
include('sidebar.php');

// --- 1. การตั้งค่า Pagination ---
$limit = 5;
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

$where = " WHERE rec_status = 1 AND staff_status = 1 ";
$url_params = "";
if (!empty($_GET['search_name'])) {
    $search = mysqli_real_escape_string($mysqli, $_GET['search_name']);
    $where .= " AND staff_name LIKE '%$search%' ";
    $url_params .= "&search_name=" . urlencode($_GET['search_name']);
}
if (!empty($_GET['id_sec'])) {
    $dept_filter = mysqli_real_escape_string($mysqli, $_GET['id_sec']);
    $where .= " AND id_sec = '$dept_filter' ";
    $url_params .= "&id_sec=" . urlencode($_GET['id_sec']);
}

$total_res = $mysqli->query("SELECT COUNT(*) as total FROM staff $where");
$total_row = $total_res->fetch_assoc();
$total_records = $total_row['total'];
$total_pages = ceil($total_records / $limit);
?>
<script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>

<style>
    .qr-wrapper {
        padding: 20px;
        background: #fff;
        border-radius: 15px;
        display: inline-block;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
    }

    #qrcode img {
        margin: 0 auto;
        border: 4px solid #fff;
    }

    .custom-file-label::after {
        content: "เลือก";
    }

    .custom-file-label {
        border-radius: 8px;
        overflow: hidden;
        white-space: nowrap;
    }

    .action-buttons {
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 12px;
        /* เว้นระยะห่างระหว่างปุ่ม */
    }

    .btn-action {
        width: 32px;
        height: 32px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 8px;
        transition: all 0.2s;
        text-decoration: none !important;
    }

    .btn-action:hover {
        transform: translateY(-2px);
    }

    .bg-qr {
        background-color: #e8f9f0;
        color: #28a745;
    }

    .bg-edit {
        background-color: #f0f2f8;
        color: #7571f9;
    }

    .bg-delete {
        background-color: #fff5f5;
        color: #ff5e5e;
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row mb-4">
            <div class="col-12 text-center">
                <form method="GET" class="form-inline justify-content-center">
                    <label class="mr-3 text-dark font-weight-bold" style="font-size: 16px;">ชื่อ-สกุล</label>
                    <input type="text" name="search_name" id="staffSearch" class="form-control mr-3"
                        value="<?= @$_GET['search_name']; ?>" style="border-radius: 8px;"
                        placeholder="พิมพ์ชื่อเพื่อค้นหา..." autocomplete="off">
                    <label class="mr-3 text-dark font-weight-bold" style="font-size: 16px;">เลือกแผนก</label>
                    <select name="id_sec" class="form-control mr-3" style="border-radius: 8px;">
                        <option value="">ทั้งหมด</option>
                        <?php
                        $dept_query = $mysqli->query("SELECT DISTINCT id_sec FROM staff WHERE id_sec != '' ORDER BY id_sec ASC");
                        while ($d = $dept_query->fetch_assoc()):
                            $selected = (@$_GET['id_sec'] == $d['id_sec']) ? 'selected' : '';
                        ?>
                            <option value="<?= htmlspecialchars($d['id_sec']); ?>" <?= $selected; ?>><?= htmlspecialchars($d['id_sec']); ?></option>
                        <?php endwhile; ?>
                    </select>
                    <button type="submit" class="btn btn-primary mr-2" style="border-radius: 8px;"><i class="fa fa-search mr-1"></i> ค้นหา</button>
                    <a href="staff.php" class="btn btn-danger" style="border-radius: 8px;"><i class="fa fa-refresh mr-1"></i> ล้างค่า</a>
                </form>
            </div>
        </div>

        <div class="row">
            <div class="col-12">
                <div class="card shadow-sm border-0" style="border-radius: 16px;">
                    <div class="card-body p-0">
                        <div class="p-4 d-flex justify-content-end align-items-center flex-wrap">
                            <div class="d-flex align-items-center mt-2 mt-md-0">
                                <?php if ($can_manage): ?>
                                    <button class="btn btn-primary btn-sm mr-2 shadow-sm" data-toggle="modal" data-target="#importExcelModal" style="border-radius: 8px;">
                                        <i class="fa fa-file-import mr-1"></i> Import Excel
                                    </button>
                                    <a href="?export=1<?= $url_params ?>" class="btn btn-info btn-sm mr-2" style="border-radius: 8px;">
                                        <i class="fa fa-file-excel mr-1"></i> Export Excel
                                    </a>
                                    <a href="?export_pdf=1<?= $url_params ?>" class="btn btn-danger btn-sm mr-2" style="border-radius: 8px;">
                                        <i class="fa fa-file-pdf mr-1"></i> Export PDF
                                    </a>
                                    <button class="btn btn-success btn-sm" data-toggle="modal" data-target="#addStaffModal" style="border-radius: 8px;">
                                        <i class="fa fa-user-plus mr-1"></i> เพิ่มพนักงาน
                                    </button>
                                <?php endif; ?>
                            </div>
                        </div>

                        <div class="table-responsive">
                            <table class="table table-striped mb-0">
                                <thead style="background-color: #bad9ff;">
                                    <tr class="text-dark">
                                        <th class="text-center">รูป</th>
                                        <th>ชื่อ-สกุล</th>
                                        <th>ตำแหน่ง</th>
                                        <th class="text-center">แผนก</th>
                                        <th class="text-center">กลุ่มสิทธิ์</th>
                                        <th>E-Mail</th>
                                        <th>เบอร์โทร</th>
                                        <?php if ($can_manage): ?>
                                            <th class="text-center">จัดการ</th>
                                        <?php endif; ?>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php
                                    $sql_data = "SELECT * FROM staff $where ORDER BY priority ASC, id_no ASC LIMIT $limit OFFSET $offset";
                                    $result = $mysqli->query($sql_data);
                                    if ($result && $result->num_rows > 0):
                                        while ($row = $result->fetch_assoc()):
                                    ?>
                                            <tr>
                                                <td class="text-center">
                                                    <img src="<?= $row['staff_img'] ?: 'images/default_user.png'; ?>" class="rounded shadow-sm" style="width: 60px; height: 75px; object-fit: cover;">
                                                </td>
                                                <td class="align-middle"><?= htmlspecialchars($row['staff_name']); ?></td>
                                                <td class="align-middle"><?= htmlspecialchars($row['position']); ?></td>
                                                <td class="text-center align-middle"><?= htmlspecialchars($row['id_sec']); ?></td>
                                                <td class="text-center align-middle">
                                                    <span class="badge <?= $row['assigned_group'] ? 'badge-primary' : 'badge-light' ?>">
                                                        <?= $row['assigned_group'] ?: 'พนักงานทั่วไป' ?>
                                                    </span>
                                                </td>
                                                <td class="align-middle"><?= htmlspecialchars($row['email']); ?></td>
                                                <td class="align-middle"><?= htmlspecialchars($row['tel']); ?></td>
                                                <?php if ($can_manage): ?>
                                                    <td class="text-center align-middle">
                                                        <div class="action-buttons">
                                                            <a href="javascript:void(0)" class="btn-action bg-qr"
                                                                onclick="showQRCode('<?= $row['id_no']; ?>', '<?= htmlspecialchars($row['staff_name']); ?>')"
                                                                title="ดู QR Code">
                                                                <i class="fa-solid fa-qrcode"></i>
                                                            </a>

                                                            <a href="javascript:void(0)" class="btn-action bg-edit edit-staff-btn"
                                                                data-id="<?= $row['id']; ?>"
                                                                title="แก้ไขข้อมูล">
                                                                <i class="fa-solid fa-pen-to-square"></i>
                                                            </a>

                                                            <a href="actions/staff_db.php?delete=<?= $row['id']; ?>"
                                                                class="btn-action bg-delete"
                                                                onclick="return confirm('ยืนยันการลบรายชื่อพนักงาน?')"
                                                                title="ลบข้อมูล">
                                                                <i class="fa-solid fa-trash"></i>
                                                            </a>
                                                        </div>
                                                    </td>
                                                <?php endif; ?>
                                            </tr>
                                        <?php endwhile;
                                    else: ?>
                                        <tr>
                                            <td colspan="8" class="text-center p-4">ไม่พบข้อมูลพนักงาน</td>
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
        </div>
    </div>
</div>

<?php if ($can_manage): ?>
    <div class="modal fade" id="addStaffModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content" style="border-radius: 20px;">
                <div class="modal-header">
                    <h5 class="modal-title text-dark font-weight-bold">เพิ่มข้อมูลพนักงานใหม่</h5>
                    <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <form action="actions/staff_db.php" method="POST" enctype="multipart/form-data">
                    <div class="modal-body text-dark">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">ลำดับความสำคัญ (Priority)</label>
                                    <select name="priority" class="form-control" style="border-radius: 10px;">
                                        <option value="0">-- เลือก --</option>
                                        <?php
                                        $pri_query = $mysqli->query("SELECT DISTINCT priority FROM staff ORDER BY priority ASC");
                                        while ($p = $pri_query->fetch_assoc()) echo "<option value='" . $p['priority'] . "'>" . $p['priority'] . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">รหัสพนักงาน</label>
                                    <input type="text" name="id_no" class="form-control" required style="border-radius: 10px;" placeholder="ระบุรหัสพนักงาน">
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ชื่อ-นามสกุล</label>
                                    <input type="text" name="staff_name" class="form-control" required style="border-radius: 10px;" placeholder="ระบุชื่อ-นามสกุล">
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ตำแหน่ง</label>
                                    <input type="text" name="position" class="form-control" style="border-radius: 10px;">
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ตัวย่อตำแหน่ง</label>
                                    <input type="text" name="position_th" class="form-control" style="border-radius: 10px;">
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">กลุ่มสายงาน</label>
                                    <select name="work_group" class="form-control" style="border-radius: 10px;">
                                        <option value="">-- เลือก --</option>
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT work_group FROM staff WHERE work_group != '' ORDER BY work_group ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['work_group']) . "'>" . htmlspecialchars($r['work_group']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ฝ่าย</label>
                                    <select name="division" class="form-control" style="border-radius: 10px;">
                                        <option value="">-- เลือก --</option>
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT division FROM staff WHERE division != '' ORDER BY division ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['division']) . "'>" . htmlspecialchars($r['division']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ส่วน</label>
                                    <select name="dept" class="form-control" style="border-radius: 10px;">
                                        <option value="">-- เลือก --</option>
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT dept FROM staff WHERE dept != '' ORDER BY dept ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['dept']) . "'>" . htmlspecialchars($r['dept']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">แผนก (ไทย)</label>
                                    <select name="sec_name" class="form-control" style="border-radius: 10px;">
                                        <option value="">-- เลือก --</option>
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT sec_name FROM staff WHERE sec_name != '' ORDER BY sec_name ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['sec_name']) . "'>" . htmlspecialchars($r['sec_name']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">แผนก (อังกฤษ)</label>
                                    <select name="id_sec" class="form-control" style="border-radius: 10px;">
                                        <option value="">-- เลือก --</option>
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT id_sec FROM staff WHERE id_sec != '' ORDER BY id_sec ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['id_sec']) . "'>" . htmlspecialchars($r['id_sec']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="small font-weight-bold text-primary">กำหนดกลุ่มสิทธิ์</label>
                                    <select name="assigned_group" class="form-control" style="border-radius: 10px;">
                                        <option value="">-- พนักงานทั่วไป --</option>
                                        <?php
                                        $g_query = $mysqli->query("SELECT DISTINCT group_name FROM admin_groups ORDER BY group_name ASC");
                                        while ($g = $g_query->fetch_assoc()) echo "<option value='" . $g['group_name'] . "'>" . $g['group_name'] . "</option>";
                                        ?>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="small font-weight-bold text-primary">สถานะการทำงาน</label>
                                    <select name="rec_status" class="form-control" style="border-radius: 10px;">
                                        <option value="1">กำลังทำงาน (Active)</option>
                                        <option value="0">ลาออก (Resigned)</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="small font-weight-bold text-primary">ประเภทบุคคล</label>
                                    <select name="staff_status" class="form-control" style="border-radius: 10px;">
                                        <option value="1">พนักงาน (Staff)</option>
                                        <option value="0">ไม่ใช่พนักงาน (Outsource)</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">E-mail</label>
                                    <input type="email" name="email" class="form-control" style="border-radius: 10px;" placeholder="example@srtet.co.th">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">เบอร์โทร</label>
                                    <input type="text" name="tel" class="form-control" style="border-radius: 10px;">
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label class="small font-weight-bold text-primary">Password (เริ่มต้น)</label>
                                    <input type="text" name="password" class="form-control" value="1234567890" style="border-radius: 10px;">
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="small font-weight-bold">รูปภาพพนักงาน</label>
                            <input type="file" name="staff_img" class="form-control-file border p-2 w-100" style="border-radius: 10px;">
                        </div>
                    </div>

                    <div class="modal-footer justify-content-between border-0 p-4">
                        <button type="submit" name="add_staff" class="btn btn-success px-5 shadow-sm" style="border-radius: 12px; font-weight: bold;">ยืนยันเพิ่มพนักงาน</button>
                        <button type="button" class="btn btn-light px-4" data-dismiss="modal" style="border-radius: 12px;">ปิด</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="editStaffModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content" style="border-radius: 20px;">
                <div class="modal-header">
                    <h5 class="modal-title text-dark font-weight-bold">แก้ไขข้อมูลพนักงาน</h5>
                    <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <form action="actions/staff_db.php" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="id" id="edit_id">
                    <input type="hidden" name="current_page" value="<?= $page ?>">

                    <div class="modal-body text-dark">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">ลำดับความสำคัญ (Priority)</label>
                                    <select name="priority" id="edit_priority" class="form-control" style="border-radius: 10px;">
                                        <?php
                                        $pri_query = $mysqli->query("SELECT DISTINCT priority FROM staff ORDER BY priority ASC");
                                        while ($p = $pri_query->fetch_assoc()) echo "<option value='" . $p['priority'] . "'>" . $p['priority'] . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">รหัสพนักงาน</label>
                                    <input type="text" name="id_no" id="edit_id_no" class="form-control" style="border-radius: 10px;">
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ชื่อ-นามสกุล</label>
                                    <input type="text" name="staff_name" id="edit_staff_name" class="form-control" required style="border-radius: 10px;">
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ตำแหน่ง</label>
                                    <input type="text" name="position" id="edit_position" class="form-control" style="border-radius: 10px;">
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ตัวย่อตำแหน่ง (TH)</label>
                                    <input type="text" name="position_th" id="edit_position_th" class="form-control" style="border-radius: 10px;">
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">กลุ่มสายงาน</label>
                                    <select name="work_group" id="edit_work_group" class="form-control" style="border-radius: 10px;">
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT work_group FROM staff WHERE work_group != '' ORDER BY work_group ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['work_group']) . "'>" . htmlspecialchars($r['work_group']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ฝ่าย</label>
                                    <select name="division" id="edit_division" class="form-control" style="border-radius: 10px;">
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT division FROM staff WHERE division != '' ORDER BY division ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['division']) . "'>" . htmlspecialchars($r['division']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">ส่วน</label>
                                    <select name="dept" id="edit_dept" class="form-control" style="border-radius: 10px;">
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT dept FROM staff WHERE dept != '' ORDER BY dept ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['dept']) . "'>" . htmlspecialchars($r['dept']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">แผนก (ไทย)</label>
                                    <select name="sec_name" id="edit_sec_name" class="form-control" style="border-radius: 10px;">
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT sec_name FROM staff WHERE sec_name != '' ORDER BY sec_name ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['sec_name']) . "'>" . htmlspecialchars($r['sec_name']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="small font-weight-bold">แผนก (อังกฤษ)</label>
                                    <select name="id_sec" id="edit_id_sec" class="form-control" style="border-radius: 10px;">
                                        <?php
                                        $q = $mysqli->query("SELECT DISTINCT id_sec FROM staff WHERE id_sec != '' ORDER BY id_sec ASC");
                                        while ($r = $q->fetch_assoc()) echo "<option value='" . htmlspecialchars($r['id_sec']) . "'>" . htmlspecialchars($r['id_sec']) . "</option>";
                                        ?>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="small font-weight-bold text-primary">กลุ่มสิทธิ์</label>
                                    <select name="assigned_group" id="edit_assigned_group" class="form-control" style="border-radius: 10px;">
                                        <option value="">-- พนักงานทั่วไป --</option>
                                        <?php
                                        $g_query = $mysqli->query("SELECT DISTINCT group_name FROM admin_groups ORDER BY group_name ASC");
                                        while ($g = $g_query->fetch_assoc()) echo "<option value='" . $g['group_name'] . "'>" . $g['group_name'] . "</option>";
                                        ?>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="small font-weight-bold text-primary">สถานะการทำงาน</label>
                                    <select name="rec_status" id="edit_rec_status" class="form-control" style="border-radius: 10px;">
                                        <option value="1">กำลังทำงาน (Active)</option>
                                        <option value="0">ลาออก (Resigned)</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group">
                                    <label class="small font-weight-bold text-primary">ประเภทบุคคล</label>
                                    <select name="staff_status" id="edit_staff_status" class="form-control" style="border-radius: 10px;">
                                        <option value="1">พนักงาน (Staff)</option>
                                        <option value="0">ไม่ใช่พนักงาน (Outsource)</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <hr>

                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">E-mail</label>
                                    <input type="email" name="email" id="edit_email" class="form-control" style="border-radius: 10px;">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label class="small font-weight-bold">เบอร์โทร</label>
                                    <input type="text" name="tel" id="edit_tel" class="form-control" style="border-radius: 10px;">
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="small font-weight-bold">Password</label>
                            <input type="text" name="password" id="edit_password" class="form-control" style="border-radius: 10px;">
                        </div>

                        <div class="form-group">
                            <label class="small font-weight-bold">รูปภาพพนักงาน</label>
                            <input type="file" name="staff_img" class="form-control-file border p-2 w-100" style="border-radius: 10px;">
                            <small class="text-muted">เว้นว่างไว้หากไม่ต้องการเปลี่ยนรูปภาพเดิม</small>
                        </div>
                    </div>

                    <div class="modal-footer justify-content-between border-0 p-4">
                        <button type="submit" name="edit_staff" class="btn btn-warning text-white px-5 shadow-sm" style="border-radius: 12px; font-weight: bold;">บันทึกการแก้ไข</button>
                        <button type="button" class="btn btn-light px-4" data-dismiss="modal" style="border-radius: 12px;">ยกเลิก</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="importExcelModal" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content" style="border-radius: 20px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.1);">
                <div class="modal-header border-0 p-4">
                    <h5 class="modal-title text-dark font-weight-bold">
                        <i class="fa fa-file-excel text-success mr-2"></i> นำเข้าข้อมูลพนักงาน (Excel)
                    </h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <form action="actions/staff_import_db.php" method="POST" enctype="multipart/form-data">
                    <div class="modal-body px-4 py-2">
                        <div class="form-group">
                            <label class="small font-weight-bold text-muted mb-2">กรุณาเลือกไฟล์นามสกุล .xlsx หรือ .xls</label>
                            <div class="custom-file shadow-sm">
                                <input type="file" name="import_file" class="custom-file-input" id="modalImportFile" accept=".xlsx, .xls" required>
                                <label class="custom-file-label" for="modalImportFile" style="border-radius: 10px;">เลือกไฟล์ excel...</label>
                            </div>
                            <div class="mt-3 p-3 bg-light" style="border-radius: 10px; border: 1px dashed #ddd;">
                                <small class="text-muted d-block">
                                    <i class="fa fa-info-circle mr-1"></i> ข้อมูลจะเริ่มอ่านจาก <b>แถวที่ 5</b> เป็นต้นไป
                                </small>
                                <small class="text-muted d-block">
                                    <i class="fa fa-info-circle mr-1"></i> รหัสพนักงาน (Col C) ห้ามว่าง
                                </small>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0 p-4">
                        <button type="submit" name="import_submit" class="btn btn-success btn-block py-3 shadow-sm" style="border-radius: 12px; font-weight: bold;">
                            <i class="fa fa-upload mr-2"></i> เริ่มนำเข้าข้อมูล
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
<?php endif; ?>

<?php include('footer.php'); ?>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<?php include('ini/alerts.php'); ?>

<script>
    // ฟังก์ชันสำหรับสร้างและแสดงผล QR Code (ไว้นอก ready เพื่อให้เรียกจาก onclick ได้)
    function showQRCode(staffId, staffName) {
        const qrContent = `
            <div class="text-center p-3">
                <div class="qr-wrapper mb-3" style="padding: 20px; background: #fff; border-radius: 15px; display: inline-block; box-shadow: 0 5px 15px rgba(0,0,0,0.08);">
                    <div id="qrcode_area"></div>
                </div>
                <h4 class="font-weight-bold text-dark mb-1">${staffName}</h4>
                <p class="text-muted mb-0">รหัสพนักงาน: <span class="badge badge-light text-dark" style="font-size: 14px;">${staffId}</span></p>
            </div>
        `;

        Swal.fire({
            title: 'รหัสพนักงาน QR Code',
            html: qrContent,
            showConfirmButton: true,
            confirmButtonText: 'ปิดหน้าต่าง',
            confirmButtonColor: '#7571f9',
            width: '450px',
            didOpen: () => {
                new QRCode(document.getElementById("qrcode_area"), {
                    text: staffId,
                    width: 220,
                    height: 220,
                    colorDark: "#000000",
                    colorLight: "#ffffff",
                    correctLevel: QRCode.CorrectLevel.H
                });
            }
        });
    }

    $(document).ready(function() {
        // ระบบค้นหาเรียลไทม์
        $('#staffSearch').on('input', function() {
            let searchValue = $(this).val();
            let deptValue = $('select[name="id_sec"]').val();
            $.ajax({
                url: 'staff.php',
                type: 'GET',
                data: {
                    search_name: searchValue,
                    id_sec: deptValue
                },
                success: function(response) {
                    $('tbody').html($(response).find('tbody').html());
                    $('nav[aria-label="Page navigation"]').html($(response).find('nav[aria-label="Page navigation"]').html());
                }
            });
        });

        $('select[name="id_sec"]').on('change', function() {
            $('#staffSearch').trigger('input');
        });

        $('.custom-file-input').on('change', function() {
            let fileName = $(this).val().split('\\').pop();
            $(this).next('.custom-file-label').addClass("selected").html(fileName);
        });

        // ปุ่มแก้ไข (AJAX ดึงข้อมูล)
        $(document).on('click', '.edit-staff-btn', function() {
            const id = $(this).data('id');
            $.ajax({
                url: 'get_staff_data.php',
                type: 'GET',
                data: {
                    id: id
                },
                success: function(response) {
                    const data = JSON.parse(response);
                    $('#edit_id').val(data.id);
                    $('#edit_priority').val(data.priority);
                    $('#edit_id_no').val(data.id_no);
                    $('#edit_staff_name').val(data.staff_name);
                    $('#edit_position').val(data.position);
                    $('#edit_position_th').val(data.position_th);
                    $('#edit_dept').val(data.dept);
                    $('#edit_id_sec').val(data.id_sec);
                    $('#edit_sec_name').val(data.sec_name);
                    $('#edit_division').val(data.division);
                    $('#edit_work_group').val(data.work_group);
                    $('#edit_email').val(data.email);
                    $('#edit_tel').val(data.tel);
                    $('#edit_password').val(data.password);
                    $('#edit_assigned_group').val(data.assigned_group);
                    $('#edit_rec_status').val(data.rec_status);
                    $('#edit_staff_status').val(data.staff_status);
                    $('#editStaffModal').modal('show');
                }
            });
        });
    });
</script>