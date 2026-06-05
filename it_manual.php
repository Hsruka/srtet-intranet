<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

// --- 1. การตั้งค่า Pagination ---
$limit = 6;
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

// นับจำนวนรายการทั้งหมด
$total_res = $mysqli->query("SELECT COUNT(*) as total FROM it_manual");
$total_row = $total_res->fetch_assoc();
$total_records = $total_row['total'];
$total_pages = ceil($total_records / $limit);

include('header.php');
include('sidebar.php');
?>

<style>
    body {
        background-color: #f0f2f8 !important;
    }

    .content-body {
        padding-left: 20px !important;
        padding-top: 5px !important;
        padding-right: 20px !important;
    }

    .table-wrapper-custom {
        background: #fff;
        border-radius: 20px;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.02);
        overflow: hidden;
        margin-top: 10px;
    }

    .table thead th {
        background-color: #bad9ff !important;
        color: #333;
        font-weight: 600;
        border: none;
        padding: 18px !important;
    }

    .btn-add-main {
        border-radius: 12px;
        padding: 10px 25px;
        font-weight: 600;
        background: #7571f9;
        color: #fff;
        border: none;
        transition: 0.3s;
        box-shadow: 0 4px 15px rgba(117, 113, 249, 0.3);
    }

    .btn-add-main:hover {
        transform: translateY(-2px);
        background: #5d59e0;
        color: #fff;
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row pt-4 pb-4 no-gutters align-items-center">
            <div class="col-md-6">
                <h4 class="text-dark font-weight-bold mb-0">คู่มือระบบสารสนเทศ</h4>
            </div>
            <div class="col-md-6 text-right">
                <?php if ($can_manage): ?>
                    <button class="btn-add-main" data-toggle="modal" data-target="#addManualModal">
                        <i class="fa fa-plus mr-2"></i>เพิ่มคู่มือใหม่
                    </button>
                <?php endif; ?>
            </div>
        </div>

        <div class="table-wrapper-custom">
            <div class="table-responsive">
                <table class="table table-striped mb-0">
                    <thead>
                        <tr class="text-center">
                            <th style="width: 80px;">ลำดับ</th>
                            <th class="text-left">ชื่อหัวข้อคู่มือการใช้งาน</th>
                            <th style="width: 200px;">วันที่ดำเนินการ</th>
                            <th style="width: 200px;">ผู้ประกาศ</th>
                            <?php if ($can_manage): ?><th style="width: 120px;">จัดการ</th><?php endif; ?>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        // เพิ่ม LIMIT และ OFFSET ใน Query
                        $result = $mysqli->query("SELECT * FROM it_manual ORDER BY id DESC LIMIT $limit OFFSET $offset");
                        $i = $offset + 1; // นับลำดับต่อจากหน้าที่แล้ว
                        if ($result && $result->num_rows > 0):
                            while ($row = $result->fetch_assoc()):
                        ?>
                                <tr class="text-center">
                                    <td class="align-middle"><span class="text-muted"><?= $i++; ?></span></td>
                                    <td class="text-left align-middle">
                                        <a href="<?= $row['file_path']; ?>" target="_blank" class="text-dark font-weight-bold" style="text-decoration:none;">
                                            <i class="fa-solid fa-book text-warning mr-2"></i><?= htmlspecialchars($row['subject']); ?>
                                        </a>
                                    </td>
                                    <td class="align-middle">
                                        <div class="small text-dark"><?= date('d/m/Y', strtotime($row['created_at'])); ?></div>
                                        <div class="small text-muted"><?= date('H:i', strtotime($row['created_at'])); ?> น.</div>
                                    </td>
                                    <td class="align-middle">
                                        <span class="badge badge-light" style="padding: 6px 12px; font-weight: 500;"><?= htmlspecialchars($row['publisher_name']); ?></span>
                                    </td>
                                    <?php if ($can_manage): ?>
                                        <td class="align-middle">
                                            <button class="btn btn-sm btn-info edit-manual-btn mr-2"
                                                data-id="<?= $row['id']; ?>" data-subject="<?= htmlspecialchars($row['subject']); ?>"
                                                style="border-radius: 8px;"><i class="fa fa-edit"></i></button>
                                            <a href="actions/it_manual_db.php?delete=<?= $row['id']; ?>" class="btn btn-sm btn-danger"
                                                onclick="return confirm('ยืนยันการลบ?')" style="border-radius: 8px;"><i class="fa fa-trash-alt"></i></a>
                                        </td>
                                    <?php endif; ?>
                                </tr>
                            <?php endwhile;
                        else: ?>
                            <tr>
                                <td colspan="5" class="text-center py-5 text-muted">ยังไม่มีข้อมูลในระบบ</td>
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

<div class="modal fade" id="addManualModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 15px;">
            <div class="modal-header border-0">
                <h5 class="modal-title font-weight-bold text-dark">เพิ่มคู่มือใหม่</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="actions/it_manual_db.php" method="POST" enctype="multipart/form-data">
                <div class="modal-body">
                    <div class="form-group">
                        <label class="small font-weight-bold">หัวข้อเรื่อง</label>
                        <input type="text" name="subject" class="form-control bg-light border-0" placeholder="ระบุชื่อคู่มือ" required>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">แนบไฟล์</label>
                        <input type="file" name="manual_file" class="form-control-file" required>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">ชื่อผู้ประกาศ</label>
                        <input type="text" name="publisher_name" class="form-control bg-light border-0" value="<?= $_SESSION['admin_name']; ?>" readonly>
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="add_manual" class="btn btn-primary btn-block" style="background: #7571f9; border-radius: 10px;">บันทึกคู่มือ</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editManualModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 15px;">
            <div class="modal-header border-0 text-dark">
                <h5 class="modal-title font-weight-bold">แก้ไขข้อมูลคู่มือ</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="actions/it_manual_db.php" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="id" id="edit_manual_id">
                <div class="modal-body">
                    <div class="form-group">
                        <label class="small font-weight-bold">หัวข้อเรื่อง</label>
                        <input type="text" name="subject" id="edit_manual_subject" class="form-control bg-light border-0" required>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">เปลี่ยนไฟล์ใหม่ (เว้นว่างไว้ถ้าใช้ไฟล์เดิม)</label>
                        <input type="file" name="manual_file" class="form-control-file">
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="edit_manual" class="btn btn-warning btn-block text-white" style="border-radius: 10px;">บันทึกการแก้ไข</button>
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
        $('.edit-manual-btn').on('click', function() {
            $('#edit_manual_id').val($(this).data('id'));
            $('#edit_manual_subject').val($(this).data('subject'));
            $('#editManualModal').modal('show');
        });
    });
</script>