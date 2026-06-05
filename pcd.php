<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

include('header.php'); 
include('sidebar.php'); 

$tabs = [
    'notice' => 'ประกาศ/คำสั่ง',
    'form'   => 'แบบฟอร์ม',
    'report' => 'รายงาน'
];

// ========================================
// 1. ตั้งค่า Pagination & Active Tab
// ========================================
$limit = 10;
$active_tab = $_GET['tab'] ?? 'notice'; 
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;
?>

<div class="content-body">
    <div class="container-fluid">
        <div class="row page-titles mb-4">
            <div class="col p-md-0">
                <h4 class="text-dark">ฝ่ายวางแผนและกลยุทธ์องค์กร</h4>
            </div>
        </div>

        <div class="row">
            <div class="col-12">
                <div class="custom-tab-1">
                    <ul class="nav nav-tabs mb-3">
                        <?php foreach($tabs as $key => $name): ?>
                        <li class="nav-item">
                            <a class="nav-link <?= ($key == $active_tab) ? 'active show' : ''; ?>" href="?tab=<?= $key; ?>">
                                <i class="fa-solid fa-folder-open mr-2"></i><?= $name; ?>
                            </a>
                        </li>
                        <?php endforeach; ?>
                    </ul>

                    <div class="tab-content">
                        <?php foreach($tabs as $key => $name): ?>
                        <div class="tab-pane fade <?= ($key == $active_tab) ? 'active show' : ''; ?>" id="<?= $key; ?>">
                            <div class="card shadow-sm border-0" style="border-radius: 16px;">
                                <div class="card-body p-0">
                                    <div class="p-4 d-flex justify-content-between align-items-center">
                                        <h5 class="card-title mb-0">หน้า<?= $name; ?></h5>
                                        <?php if ($can_manage): ?>
                                            <button class="btn btn-primary btn-sm" data-toggle="modal" data-target="#addPCDModal" 
                                                    onclick="setDocType('<?= $name; ?>')" style="background: #7571f9; border-radius: 8px;">
                                                <i class="fa fa-plus mr-1"></i> เพิ่ม<?= $name; ?>
                                            </button>
                                        <?php endif; ?>
                                    </div>

                                    <div class="table-responsive">
                                        <table class="table table-striped mb-0">
                                            <thead style="background-color: #bad9ff;"> 
                                                <tr class="text-dark">
                                                    <th class="text-center" style="width: 80px;">ลำดับ</th>
                                                    <th>เรื่อง</th>
                                                    <th class="text-center" style="width: 200px;">วันที่ประกาศ</th>
                                                    <th class="text-center" style="width: 250px;">ผู้ประกาศ</th>
                                                    <?php if ($can_manage): ?>
                                                        <th class="text-center" style="width: 100px;">จัดการ</th>
                                                    <?php endif; ?>
                                                </tr>
                                            </thead>
                                            <tbody>
                                            <?php
                                            // 💡 คิวรีข้อมูลเฉพาะ Tab ที่กำลังเปิดอยู่เท่านั้น
                                            if ($key == $active_tab) {
                                                $count_query = $mysqli->query("SELECT COUNT(*) as total FROM pcd_documents WHERE doc_type = '$name'");
                                                $total_records = $count_query->fetch_assoc()['total'];
                                                $total_pages = ceil($total_records / $limit);

                                                $result = $mysqli->query("SELECT * FROM pcd_documents WHERE doc_type = '$name' ORDER BY id DESC LIMIT $limit OFFSET $offset");
                                                $i = $offset + 1;
                                                
                                                if ($result->num_rows > 0) {
                                                    while ($row = $result->fetch_assoc()):
                                            ?>
                                            <tr>
                                                <td class="text-center"><?= $i++; ?></td>
                                                <td>
                                                    <?php if (!empty($row['file_path'])): 
                                                        $ext = pathinfo($row['file_path'], PATHINFO_EXTENSION);
                                                        $icon = "fa-file-lines"; 
                                                        if ($ext == 'pdf') $icon = "fa-file-pdf text-danger";
                                                        if (in_array($ext, ['doc', 'docx'])) $icon = "fa-file-word text-primary";
                                                        if (in_array($ext, ['xls', 'xlsx'])) $icon = "fa-file-excel text-success";
                                                    ?>
                                                        <a href="<?= $row['file_path']; ?>" target="_blank" class="text-dark">
                                                            <i class="fa-solid <?= $icon; ?> mr-2"></i><?= htmlspecialchars($row['subject']); ?>
                                                        </a>
                                                    <?php else: ?>
                                                        <?= htmlspecialchars($row['subject']); ?>
                                                    <?php endif; ?>
                                                </td>
                                                <td class="text-center"><?= date('d/m/Y', strtotime($row['publish_date'])); ?></td>
                                                <td class="text-center small"><?= htmlspecialchars($row['publisher_name']); ?></td>
                                                <?php if ($can_manage): ?>
                                                    <td class="text-center">
                                                        <a href="javascript:void(0)" class="text-primary mr-2 edit-btn" 
                                                            data-id="<?= $row['id']; ?>" 
                                                            data-subject="<?= htmlspecialchars($row['subject']); ?>"
                                                            data-type="<?= $row['doc_type']; ?>">
                                                            <i class="fa-solid fa-pen-to-square"></i>
                                                        </a>
                                                        <a href="actions/doc_manage_db.php?dept=pcd&delete=<?= $row['id']; ?>" class="text-danger" onclick="return confirm('ยืนยันการลบ?')">
                                                            <i class="fa fa-trash"></i>
                                                        </a>
                                                    </td>
                                                <?php endif; ?>
                                            </tr>
                                            <?php 
                                                    endwhile; 
                                                } else {
                                            ?>
                                                <tr><td colspan="5" class="text-center py-4 text-muted">ไม่มีข้อมูลในหมวดหมู่นี้</td></tr>
                                            <?php 
                                                }
                                            } 
                                            ?>
                                            </tbody>
                                        </table>
                                    </div>
                                    
                                    <?php if ($key == $active_tab && isset($total_pages) && $total_pages > 1): ?>
                                        <div class="card-footer bg-white border-0 py-4 d-flex justify-content-center">
                                            <?php 
                                                // ส่ง Parameter เพื่อให้รู้ว่ากดจาก Tab ไหน
                                                $search_param = "&tab=$key";
                                                include('actions/pagination.php'); 
                                            ?>
                                        </div>
                                    <?php endif; ?>
                                    
                                </div>
                            </div>
                        </div>
                        <?php endforeach; ?>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="addPCDModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 15px;">
            <div class="modal-header border-0">
                <h5 class="modal-title font-weight-bold">เพิ่มข้อมูลใหม่</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="actions/doc_manage_db.php" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="dept" value="pcd">
                <input type="hidden" name="action" value="add">
                <div class="modal-body">
                    <div class="form-group">
                        <label class="small font-weight-bold">หมวดหมู่เอกสาร</label>
                        <select name="doc_type" id="add_doc_type" class="form-control border-primary" required>
                            <?php foreach($tabs as $key => $name): ?>
                                <option value="<?= $name; ?>"><?= $name; ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="small font-weight-bold">หัวข้อเรื่อง</label>
                        <input type="text" name="subject" class="form-control border-primary" required>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">แนบไฟล์</label>
                        <input type="file" name="pdf_file" class="form-control-file">
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">ผู้ประกาศ</label>
                        <input type="text" name="publisher_name" class="form-control bg-light border-0" value="<?= $_SESSION['admin_name']; ?>" readonly>
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="add_pcd" class="btn btn-primary btn-block py-2" style="background: #7571f9; border-radius: 10px;">บันทึกข้อมูล</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editPCDModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 15px;">
            <div class="modal-header border-0">
                <h5 class="modal-title font-weight-bold text-primary">แก้ไขข้อมูลเอกสาร</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="actions/doc_manage_db.php" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="dept" value="pcd">
                <input type="hidden" name="action" value="edit">
                <div class="modal-body text-dark">
                    <input type="hidden" name="id" id="edit_id">
                    
                    <div class="form-group">
                        <label class="small font-weight-bold">หมวดหมู่เอกสาร</label>
                        <select name="doc_type" id="edit_doc_type" class="form-control border-primary" required>
                            <?php foreach($tabs as $val => $name): ?>
                                <option value="<?= $name; ?>"><?= $name; ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="small font-weight-bold">หัวข้อเรื่อง</label>
                        <input type="text" name="subject" id="edit_subject" class="form-control border-primary" required>
                    </div>

                    <div class="form-group">
                        <label class="small font-weight-bold">เปลี่ยนไฟล์เอกสาร (เว้นว่างไว้หากไม่ต้องการเปลี่ยน)</label>
                        <input type="file" name="pdf_file" class="form-control-file">
                    </div>

                    <div class="form-group">
                        <label class="small font-weight-bold italic text-muted">* การแก้ไขจะใช้ชื่อผู้ประกาศเดิมในระบบ</label>
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="edit_pcd" class="btn btn-warning btn-block py-2 text-white" style="border-radius: 10px; font-weight: bold;">
                        <i class="fa fa-save mr-1"></i> อัปเดตข้อมูลเอกสาร
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php include('footer.php'); ?>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<?php include('ini/alerts.php'); ?>

<script>
function setDocType(type) {
    $('#add_doc_type').val(type);
    $('#display_type').val(type);
}

$(document).ready(function() {
    $('.edit-btn').on('click', function() {
        $('#edit_id').val($(this).data('id'));
        $('#edit_subject').val($(this).data('subject'));
        $('#edit_doc_type').val($(this).data('type'));
        $('#editPCDModal').modal('show');
    });
});
</script>