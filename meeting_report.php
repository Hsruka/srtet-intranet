<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

// --- 1. ส่วนการคำนวณ Pagination (ไม่มี Search) ---
$limit = 10; // แสดงหน้าละ 10 รายการ
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
if ($page < 1) $page = 1;
$offset = ($page - 1) * $limit;

// นับจำนวนรายการทั้งหมด
$total_res = $mysqli->query("SELECT COUNT(*) as total FROM meeting_reports");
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
        padding: 5px 20px 0 20px !important;
    }

    .card-custom {
        border-radius: 20px !important;
        border: none;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        background: #fff;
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

    .table tbody td {
        vertical-align: middle;
        padding: 15px;
        border-bottom: 1px solid #f8f9fa;
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row pt-4 pb-4 no-gutters align-items-center">
            <div class="col-md-6">
                <h4 class="text-dark font-weight-bold mb-0">รายงานการประชุม</h4>
            </div>
            <div class="col-md-6 text-right">
                <?php if ($can_manage): ?>
                    <button class="btn-add-main" data-toggle="modal" data-target="#addMeetingModal">
                        <i class="fa fa-plus mr-2"></i>เพิ่มรายงานใหม่
                    </button>
                <?php endif; ?>
            </div>
        </div>

        <div class="card card-custom">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-striped mb-0">
                        <thead>
                            <tr class="text-center">
                                <th style="width: 80px;">ลำดับ</th>
                                <th class="text-left">เรื่อง</th>
                                <th style="width: 200px;">วันที่ประกาศ</th>
                                <th style="width: 200px;">ผู้ประกาศ</th>
                                <?php if ($can_manage): ?><th style="width: 150px;">จัดการ</th><?php endif; ?>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            // 2. ดึงข้อมูลแบบแบ่งหน้า
                            $result = $mysqli->query("SELECT * FROM meeting_reports ORDER BY id DESC LIMIT $limit OFFSET $offset");
                            $i = $offset + 1;
                            if ($result && $result->num_rows > 0):
                                while ($row = $result->fetch_assoc()):
                            ?>
                                    <tr class="text-center">
                                        <td><span class="text-muted"><?= $i++; ?></span></td>
                                        <td class="text-left">
                                            <?php if (!empty($row['file_path'])):
                                                $ext = pathinfo($row['file_path'], PATHINFO_EXTENSION);
                                                $icon = ($ext == 'pdf') ? "fa-file-pdf text-danger" : "fa-file-lines text-muted";
                                            ?>
                                                <a href="<?= $row['file_path']; ?>" target="_blank" class="text-dark font-weight-bold" style="text-decoration:none;">
                                                    <i class="fa-solid <?= $icon; ?> mr-2"></i><?= htmlspecialchars($row['detail']); ?>
                                                </a>
                                            <?php else: ?>
                                                <span class="font-weight-bold text-dark"><?= htmlspecialchars($row['detail']); ?></span>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <div class="small text-dark"><?= date('d/m/Y', strtotime($row['publish_date'])); ?></div>
                                            <div class="small text-muted"><?= date('H:i', strtotime($row['publish_date'])); ?> น.</div>
                                        </td>
                                        <td><span class="badge badge-light" style="padding: 6px 12px;"><?= htmlspecialchars($row['publisher_name']); ?></span></td>
                                        <?php if ($can_manage): ?>
                                            <td>
                                                <button class="btn btn-sm btn-info edit-meeting-btn mr-1"
                                                    data-id="<?= $row['id']; ?>" data-detail="<?= htmlspecialchars($row['detail']); ?>"
                                                    style="border-radius: 8px;"><i class="fa fa-edit"></i></button>
                                                <a href="meeting_report_db.php?delete=<?= $row['id']; ?>" class="btn btn-sm btn-danger"
                                                    onclick="return confirm('ยืนยันการลบ?')" style="border-radius: 8px;"><i class="fa fa-trash-alt"></i></a>
                                            </td>
                                        <?php endif; ?>
                                    </tr>
                                <?php endwhile;
                            else: ?>
                                <tr>
                                    <td colspan="5" class="text-center py-5 text-muted">ไม่พบข้อมูลรายงานการประชุม</td>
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

<?php if ($can_manage): ?>
    <div class="modal fade" id="addMeetingModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 15px;">
                <div class="modal-header border-0">
                    <h5 class="modal-title font-weight-bold">เพิ่มรายงานการประชุมใหม่</h5>
                    <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <form action="meeting_report_db.php" method="POST" enctype="multipart/form-data">
                    <div class="modal-body">
                        <div class="form-group">
                            <label class="small font-weight-bold">หัวข้อเรื่อง</label>
                            <input type="text" name="detail" class="form-control bg-light border-0" required>
                        </div>
                        <div class="form-group">
                            <label class="small font-weight-bold">แนบไฟล์</label>
                            <input type="file" name="meeting_file" class="form-control-file">
                        </div>
                        <div class="form-group">
                            <label class="small font-weight-bold">ชื่อผู้ประกาศ</label>
                            <input type="text" name="publisher_name" class="form-control bg-light border-0" value="<?= $_SESSION['admin_name']; ?>" readonly>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="submit" name="add_meeting" class="btn btn-primary btn-block" style="background: #7571f9; border-radius: 10px;">บันทึกข้อมูล</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="editMeetingModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 15px;">
                <div class="modal-header border-0 text-dark">
                    <h5 class="modal-title font-weight-bold">แก้ไขรายงานการประชุม</h5>
                    <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <form action="meeting_report_db.php" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="id" id="edit_id">
                    <div class="modal-body">
                        <div class="form-group">
                            <label class="small font-weight-bold">รายละเอียดการประชุม</label>
                            <input type="text" name="detail" id="edit_detail" class="form-control bg-light border-0" required>
                        </div>
                        <div class="form-group">
                            <label class="small font-weight-bold">เปลี่ยนไฟล์ใหม่ (เว้นว่างไว้ถ้าใช้ไฟล์เดิม)</label>
                            <input type="file" name="meeting_file" class="form-control-file">
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="submit" name="edit_meeting" class="btn btn-warning btn-block text-white" style="border-radius: 10px;">บันทึกการแก้ไข</button>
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
    $(document).ready(function() {
        $('.edit-meeting-btn').on('click', function() {
            $('#edit_id').val($(this).data('id'));
            $('#edit_detail').val($(this).data('detail'));
            $('#editMeetingModal').modal('show');
        });
    });
</script>