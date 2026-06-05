<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

if (isset($_GET['export_pdf']) && $_GET['export_pdf'] === '1') {
    if (!$can_manage) {
        header("Location: log.php");
        exit;
    }

    // ดึงข้อมูลทั้งหมดตามเงื่อนไขการค้นหา (แต่ไม่จำกัด Limit)
    $sql_export = "SELECT * FROM logs $where ORDER BY id DESC";
    $res = $mysqli->query($sql_export);
    $rows = [];
    if ($res) {
        while ($row = $res->fetch_assoc()) {
            $rows[] = $row;
        }
    }

    if (file_exists('lib_pdf_log.php')) {
        require_once('lib_pdf_log.php');
        export_log_pdf($rows);
    }
    exit;
}

include('header.php');
include('sidebar.php');

// 1. รับค่าการค้นหาและเตรียม Pagination
$search = isset($_GET['search']) ? mysqli_real_escape_string($mysqli, $_GET['search']) : '';
$limit = 6; // จำนวนรายการต่อหน้า
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

// สร้าง WHERE clause สำหรับการค้นหา (ถ้ามี)
$where = " WHERE 1=1 ";
if ($search != "") {
    $where .= " AND (version LIKE '%$search%' OR content LIKE '%$search%' OR created_at LIKE '%$search%') ";
}

// 2. คำนวณจำนวนหน้าทั้งหมด
$total_res = $mysqli->query("SELECT COUNT(*) as total FROM logs $where");
$total_records = $total_res->fetch_assoc()['total'];
$total_pages = ceil($total_records / $limit);

// เก็บค่า search ไว้ใน URL สำหรับ Pagination
$url_params = ($search != "") ? "&search=" . urlencode($search) : "";
?>

<style>
    body {
        background-color: #f4f7fd !important;
    }

    .content-body {
        padding-left: 20px !important;
        padding-top: 5px !important;
        padding-right: 20px !important;
    }

    .log-table-wrapper {
        background: #fff;
        border-radius: 20px !important;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
        overflow: hidden;
        margin-top: -10px;
        border: none;
    }

    .table {
        border-collapse: separate;
        border-spacing: 0;
    }

    .table thead th {
        background-color: #bad9ff !important;
        color: #333;
        font-weight: 600;
        border: none;
        padding: 18px !important;
    }

    .btn-reset-custom {
        background-color: #ff5e5e !important;
        color: white !important;
        border-radius: 12px !important;
        padding: 10px 25px !important;
        font-weight: 600;
        border: none;
        height: 50px;
        display: inline-flex;
        align-items: center;
        transition: 0.3s;
    }

    .btn-reset-custom:hover {
        background-color: #ff4545 !important;
        transform: translateY(-1px);
    }

    .search-box-custom {
        border-radius: 12px;
        border: 1px solid #ced4da;
        padding: 12px 25px;
        min-width: 350px;
        height: 50px;
        background-color: #fff;
    }

    .btn-action-main {
        border-radius: 10px;
        padding: 10px 25px;
        font-weight: 600;
        border: none;
        height: 50px;
    }

    .btn-search {
        background-color: #7571f9;
        color: white;
    }

    .version-badge {
        background: linear-gradient(135deg, #7571f9 0%, #ac66ff 100%);
        color: white;
        padding: 6px 16px;
        border-radius: 50px;
        font-size: 12px;
        font-weight: 600;
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row search-section-compact no-gutters pt-4 pb-4">
            <div class="col-12 text-center">
                <form method="GET" action="log.php" class="form-inline justify-content-center">
                    <h5 class="mr-4 mb-0 text-dark font-weight-bold">ค้นหาประวัติอัปเดต</h5>
                    <input type="text" name="search" id="searchInput" class="form-control search-box-custom mr-3 shadow-sm"
                        placeholder="เวอร์ชัน หรือ รายละเอียด..." value="<?= htmlspecialchars($search); ?>" autocomplete="off">
                    <button type="submit" class="btn btn-action-main btn-search shadow-sm mr-2"><i class="fa fa-search mr-2"></i>ค้นหา</button>
                    <a href="log.php" class="btn btn-action-main btn-reset-custom shadow-sm">
                        <i class="fa fa-refresh mr-1"></i> ล้างค่า
                    </a>
                </form>
            </div>
        </div>

        <div class="log-table-wrapper">
            <div class="card border-0 shadow-none mb-0" style="background: transparent;">
                <div class="card-body p-0">
                    <?php if ($can_manage): ?>
                        <div class="p-3 d-flex justify-content-end align-items-center flex-wrap bg-white border-bottom">
                            <a href="actions/log_db.php?export=txt" class="btn btn-info btn-sm mr-2 shadow-sm" style="border-radius: 8px; padding: 8px 15px;">
                                <i class="fa fa-file-export mr-1"></i> Export TXT
                            </a>
                            <a href="?export_pdf=1&search=<?= urlencode($search) ?>" class="btn btn-danger btn-sm mr-2 shadow-sm" style="border-radius: 8px; padding: 8px 15px;">
                                <i class="fa fa-file-pdf mr-1"></i> Export PDF
                            </a>
                            <button class="btn btn-primary btn-sm mr-2 shadow-sm" data-toggle="modal" data-target="#importModal" style="border-radius: 8px; padding: 8px 15px;">
                                <i class="fa fa-upload mr-1"></i> Import
                            </button>
                            <button class="btn btn-success btn-sm shadow-sm" data-toggle="modal" data-target="#addLogModal" style="border-radius: 8px; padding: 8px 15px;">
                                <i class="fa fa-plus-circle mr-1"></i> เพิ่ม Log ใหม่
                            </button>
                        </div>
                    <?php endif; ?>

                    <div class="table-responsive">
                        <table class="table table-striped mb-0">
                            <thead>
                                <tr class="text-center">
                                    <th style="width: 160px;">Web Version</th>
                                    <th class="text-left">รายละเอียดการอัปเดตระบบ</th>
                                    <th style="width: 220px;">วันที่ดำเนินการ</th>
                                    <?php if ($can_manage): ?><th style="width: 140px;">จัดการ</th><?php endif; ?>
                                </tr>
                            </thead>
                            <tbody>
                                <?php
                                $sql_data = "SELECT * FROM logs $where ORDER BY id DESC LIMIT $limit OFFSET $offset";
                                $res = $mysqli->query($sql_data);
                                if ($res && $res->num_rows > 0):
                                    while ($row = $res->fetch_assoc()):
                                ?>
                                        <tr class="text-center">
                                            <td class="align-middle"><span class="version-badge">v<?= htmlspecialchars($row['log_version']); ?></span></td>
                                            <td class="text-left align-middle">
                                                <div class="content-preview text-muted small">
                                                    <i class="fa fa-caret-right text-primary mr-2"></i>
                                                    <?= htmlspecialchars(mb_strimwidth($row['log_content'], 0, 250, "...")); ?>
                                                    <a href="javascript:void(0)" class="show-full-content text-primary font-weight-bold ml-1"
                                                        data-version="<?= htmlspecialchars($row['log_version']); ?>"
                                                        data-content="<?= htmlspecialchars($row['log_content']); ?>">อ่านเพิ่มเติม</a>
                                                </div>
                                            </td>
                                            <td class="align-middle text-muted small"><?= date('d/m/Y H:i', strtotime($row['log_date'])); ?> น.</td>
                                            <?php if ($can_manage): ?>
                                                <td class="align-middle">
                                                    <button class="btn btn-sm btn-outline-warning border-0 edit-log-btn mr-2"
                                                        data-id="<?= $row['id']; ?>" data-version="<?= htmlspecialchars($row['log_version']); ?>"
                                                        data-content="<?= htmlspecialchars($row['log_content']); ?>"><i class="fa fa-edit"></i></button>
                                                    <a href="actions/log_db.php?delete=<?= $row['id']; ?>" class="btn btn-sm btn-outline-danger border-0"
                                                        onclick="return confirm('ยืนยันการลบ?')"><i class="fa fa-trash"></i></a>
                                                </td>
                                            <?php endif; ?>
                                        </tr>
                                    <?php endwhile;
                                else: ?>
                                    <tr>
                                        <td colspan="4" class="text-center p-5 text-muted">ไม่พบข้อมูลประวัติการอัปเดต</td>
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

<div class="modal fade" id="viewLogModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content" style="border-radius: 15px;">
            <div class="modal-header border-0 pb-0">
                <div><span class="badge badge-primary mb-2" id="v_badge"></span>
                    <h5 class="modal-title font-weight-bold">รายละเอียดการปรับปรุงระบบ</h5>
                </div><button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <div class="modal-body">
                <div class="bg-light p-4 modal-scroll" style="border-radius: 10px; border: 1px solid #eee;">
                    <div id="v_content" style="line-height: 1.8; color: #333; white-space: pre-wrap; font-size: 15px;"></div>
                </div>
            </div>
            <div class="modal-footer border-0"><button type="button" class="btn btn-secondary shadow-sm" data-dismiss="modal" style="border-radius: 10px;">ปิดหน้าต่าง</button></div>
        </div>
    </div>
</div>
<div class="modal fade" id="importModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0" style="border-radius: 20px;">
            <form action="actions/log_db.php" method="POST" enctype="multipart/form-data">
                <div class="modal-header border-0">
                    <h5 class="modal-title font-weight-bold">Import Data (.txt)</h5><button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <div class="modal-body pt-0">
                    <div class="p-4 text-center mb-3" style="border: 2px dashed #eee; border-radius: 15px;"><i class="fa fa-cloud-upload text-primary mb-2" style="font-size: 40px;"></i>
                        <p class="small text-muted mb-0">เลือกไฟล์ .txt ที่ต้องการนำเข้าระบบ</p><input type="file" name="log_file" class="form-control-file mt-3" accept=".txt" required style="display: inline-block;">
                    </div>
                </div>
                <div class="modal-footer border-0"><button type="submit" name="import_txt" class="btn btn-info btn-block py-3 text-white" style="border-radius: 12px; font-weight: bold;">Upload & Process</button></div>
            </form>
        </div>
    </div>
</div>
<div class="modal fade" id="addLogModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0" style="border-radius: 20px;">
            <form action="actions/log_db.php" method="POST">
                <div class="modal-header border-0">
                    <h5 class="modal-title font-weight-bold">บันทึกข้อมูล System Log</h5><button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group"><label class="small font-weight-bold">Web Version</label><input type="text" name="log_version" class="form-control bg-light border-0" style="border-radius: 10px;" placeholder="2026.x.x.x"></div>
                        </div>
                        <div class="col-12">
                            <div class="form-group"><label class="small font-weight-bold">Description</label><textarea name="log_content" class="form-control bg-light border-0" style="border-radius: 10px;" rows="10" required placeholder="ระบุรายละเอียดการเปลี่ยนแปลง..."></textarea></div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-0"><button type="submit" name="add_log" class="btn btn-primary btn-block py-3" style="border-radius: 12px; background: #7571f9; font-weight: bold;">SAVE LOG DATA</button></div>
            </form>
        </div>
    </div>
</div>
<div class="modal fade" id="editLogModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0" style="border-radius: 20px;">
            <form action="actions/log_db.php" method="POST">
                <input type="hidden" name="id" id="edit_id">
                <div class="modal-header border-0">
                    <h5 class="modal-title font-weight-bold text-warning">แก้ไขข้อมูล System Log</h5>
                    <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label class="small font-weight-bold">Web Version</label>
                                <input type="text" name="log_version" id="edit_version" class="form-control bg-light border-0" style="border-radius: 10px;">
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="form-group">
                                <label class="small font-weight-bold">Description</label>
                                <textarea name="log_content" id="edit_content" class="form-control bg-light border-0" style="border-radius: 10px;" rows="10" required></textarea>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="update_log" class="btn btn-warning btn-block py-3 text-white" style="border-radius: 12px; font-weight: bold;">UPDATE LOG DATA</button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php include('footer.php'); ?>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<?php include('ini/alerts.php'); ?>

<script>
    $(document).ready(function() {
        $('#searchInput').on('input', function() {
            let searchValue = $(this).val();
            $.ajax({
                url: 'log.php',
                type: 'GET',
                data: {
                    search: searchValue
                },
                success: function(response) {
                    let newTableBody = $(response).find('tbody').html();
                    $('tbody').html(newTableBody);
                    let newPagination = $(response).find('nav[aria-label="Page navigation"]').html();
                    $('nav[aria-label="Page navigation"]').html(newPagination);
                }
            });
        });

        $(document).on('click', '.show-full-content', function() {
            $('#v_badge').text('v' + $(this).data('version'));
            $('#v_content').text($(this).data('content'));
            $('#viewLogModal').modal('show');
        });

        $(document).on('click', '.edit-log-btn', function() {
            $('#edit_id').val($(this).data('id'));
            $('#edit_version').val($(this).data('version'));
            $('#edit_content').val($(this).data('content'));
            $('#editLogModal').modal('show');
        });
    });
</script>