<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

// การตั้งค่า Pagination
$limit = 6;
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
if ($page < 1) $page = 1;
$offset = ($page - 1) * $limit;

$total_res = $mysqli->query("SELECT COUNT(*) as total FROM news_pr");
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

    .card-custom {
        border-radius: 20px !important;
        border: none;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        background: #fff;
        overflow: hidden;
        margin-top: 10px;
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

    .btn-add-main {
        border-radius: 12px;
        padding: 12px 25px;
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

    .news-link,
    .news-title {
        font-weight: 600;
        color: #333;
        text-decoration: none;
        transition: 0.2s;
    }

    .news-link:hover,
    .news-title:hover {
        color: #7571f9;
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row page-titles mb-4 align-items-center">
            <div class="col-md-6">
                <h4 class="text-dark font-weight-bold">รายการข่าวประชาสัมพันธ์</h4>
            </div>
            <div class="col-md-6 text-right">
                <?php if ($can_manage): ?>
                    <button class="btn-add-main" data-toggle="modal" data-target="#addNewsModal">
                        <i class="fa fa-plus mr-2"></i>เพิ่มข่าวสารใหม่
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
                                <th class="text-center" style="width: 80px;">ลำดับ</th>
                                <th class="text-left">หัวข้อข่าวประชาสัมพันธ์</th>
                                <th class="text-center" style="width: 200px;">วันที่ดำเนินการ</th>
                                <th class="text-center" style="width: 200px;">ผู้ประกาศ</th>
                                <?php if ($can_manage): ?>
                                    <th style="width: 150px;">จัดการ</th>
                                <?php endif; ?>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            // ดึงข้อมูลตามหน้า (LIMIT และ OFFSET)
                            $result = $mysqli->query("SELECT * FROM news_pr ORDER BY id DESC LIMIT $limit OFFSET $offset");
                            $i = $offset + 1; // รันลำดับต่อเนื่องจากหน้าที่แล้ว
                            if ($result && $result->num_rows > 0):
                                while ($row = $result->fetch_assoc()):
                            ?>
                                    <tr class="text-center">
                                        <td><span class="text-muted"><?= $i++; ?></span></td>
                                        <td class="text-left">
                                            <?php if (!empty($row['file_path'])):
                                                $ext = pathinfo($row['file_path'], PATHINFO_EXTENSION);
                                                $icon = "fa-file-lines";
                                                if ($ext == 'pdf') $icon = "fa-file-pdf text-danger";
                                                if (in_array($ext, ['doc', 'docx'])) $icon = "fa-file-word text-primary";
                                            ?>
                                                <a href="<?= $row['file_path']; ?>" target="_blank" class="news-title">
                                                    <i class="fa-solid <?= $icon; ?> mr-2"></i><?= htmlspecialchars($row['title']); ?>
                                                </a>
                                            <?php else: ?>
                                                <span class="news-title"><?= htmlspecialchars($row['title']); ?></span>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <div class="small text-dark"><i class="fa fa-calendar-o mr-1"></i> <?= date('d/m/Y', strtotime($row['created_at'])); ?></div>
                                            <div class="small text-muted"><?= date('H:i', strtotime($row['created_at'])); ?> น.</div>
                                        </td>
                                        <td>
                                            <span class="badge badge-light" style="font-weight: 500; padding: 5px 12px; border-radius: 5px;">
                                                <?= htmlspecialchars($row['publisher_name']); ?>
                                            </span>
                                        </td>
                                        <?php if ($can_manage): ?>
                                            <td>
                                                <button class="btn btn-sm btn-info edit-news-btn"
                                                    data-id="<?= $row['id']; ?>"
                                                    data-title="<?= htmlspecialchars($row['title']); ?>"
                                                    style="border-radius: 8px;">
                                                    <i class="fa fa-edit"></i>
                                                </button>
                                                <a href="actions/news_manage_db.php?type=pr&delete=<?= $row['id']; ?>"
                                                    class="btn btn-sm btn-danger" style="border-radius: 8px;"
                                                    onclick="return confirm('ยืนยันการลบข่าวสารนี้?')">
                                                    <i class="fa fa-trash-alt"></i>
                                                </a>
                                            </td>
                                        <?php endif; ?>
                                    </tr>
                                <?php endwhile;
                            else: ?>
                                <tr>
                                    <td colspan="5" class="text-center py-5 text-muted">ยังไม่มีรายการข่าวประชาสัมพันธ์</td>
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
    <div class="modal fade" id="addNewsModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 15px;">
                <div class="modal-header border-0">
                    <h5 class="modal-title font-weight-bold">เพิ่มข่าวประชาสัมพันธ์ใหม่</h5>
                    <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <form action="actions/news_manage_db.php" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="type" value="pr">
                    <input type="hidden" name="action" value="add">
                    <div class="modal-body">
                        <div class="form-group">
                            <label class="small font-weight-bold">หัวข้อข่าว</label>
                            <input type="text" name="title" class="form-control bg-light border-0" required>
                        </div>
                        <div class="form-group">
                            <label class="small font-weight-bold">แนบไฟล์</label>
                            <input type="file" name="news_file" class="form-control-file">
                        </div>
                        <div class="form-group">
                            <label class="small font-weight-bold">ชื่อผู้ประกาศ</label>
                            <input type="text" name="publisher_name" class="form-control bg-light border-0" value="<?= $_SESSION['admin_name']; ?>" readonly>
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="submit" name="add_news" class="btn btn-primary btn-block" style="background: #7571f9; border-radius: 10px;">บันทึกข่าวสาร</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="editNewsModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 15px;">
                <div class="modal-header border-0">
                    <h5 class="modal-title font-weight-bold">แก้ไขข้อมูลข่าว</h5>
                    <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <form action="actions/news_manage_db.php" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="type" value="pr">
                    <input type="hidden" name="action" value="edit">
                    <input type="hidden" name="id" id="edit_id">
                    <div class="modal-body">
                        <div class="form-group">
                            <label class="small font-weight-bold">หัวข้อข่าว</label>
                            <input type="text" name="title" id="edit_title" class="form-control bg-light border-0" required>
                        </div>
                        <div class="form-group">
                            <label class="small font-weight-bold">เปลี่ยนไฟล์ใหม่ (เว้นว่างไว้ถ้าใช้ไฟล์เดิม)</label>
                            <input type="file" name="news_file" class="form-control-file">
                        </div>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="submit" name="edit_news" class="btn btn-warning btn-block text-white" style="border-radius: 10px;">บันทึกการแก้ไข</button>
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
        $('.edit-news-btn').on('click', function() {
            $('#edit_id').val($(this).data('id'));
            $('#edit_title').val($(this).data('title'));
            $('#editNewsModal').modal('show');
        });
    });
</script>