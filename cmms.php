<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

include('header.php'); 
include('sidebar.php'); 
?>

<style>
    /* คง CSS รูปแบบเดิมของคุณไว้ทั้งหมด */
    .manual-header { border-left: 5px solid #7571f9; padding-left: 20px; margin-bottom: 30px; }
    .download-card { background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%); border-radius: 15px; padding: 25px; margin-bottom: 40px; border: 1px solid #dee2e6; }
    .btn-download-custom { display: inline-flex; align-items: center; background-color: #fff; color: #333; padding: 12px 20px; border-radius: 10px; margin-right: 15px; margin-bottom: 10px; font-weight: 500; box-shadow: 0 4px 6px rgba(0,0,0,0.05); transition: all 0.3s ease; border: 1px solid #eee; text-decoration: none; }
    .btn-download-custom:hover { transform: translateY(-3px); box-shadow: 0 6px 12px rgba(0,0,0,0.1); color: #7571f9; }
    .video-card-custom { background: #fff; border-radius: 15px; overflow: hidden; box-shadow: 0 10px 20px rgba(0,0,0,0.05); transition: all 0.3s ease; height: 100%; border: 1px solid #eee; }
    .video-card-custom:hover { transform: translateY(-10px); box-shadow: 0 15px 30px rgba(0,0,0,0.1); }
    .video-info { padding: 20px; }
    .video-title-text { font-size: 18px; font-weight: 600; color: #333; margin-bottom: 5px; }
    .edit-controls { position: absolute; top: -10px; right: 5px; display: flex; gap: 5px; }
    .btn-edit-small { background: #ffc107; color: #fff; border-radius: 50%; width: 25px; height: 25px; display: flex; align-items: center; justify-content: center; font-size: 12px; border: none; box-shadow: 0 2px 4px rgba(0,0,0,0.2); }
    .btn-delete-small { background: #dc3545; color: #fff; border-radius: 50%; width: 25px; height: 25px; display: flex; align-items: center; justify-content: center; font-size: 12px; border: none; box-shadow: 0 2px 4px rgba(0,0,0,0.2); }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row page-titles mb-4">
            <div class="col p-md-0">
                <div class="manual-header">
                    <h2 class="text-dark font-weight-bold">CMMS(CIMCO) Manual</h2>
                    <p class="text-muted">แหล่งรวมข้อมูลและวิดีโอแนะนำการใช้งานสำหรับพนักงาน</p>
                </div>
            </div>
            <?php if ($can_manage): ?>
                <div class="col text-right">
                    <button class="btn btn-primary" data-toggle="modal" data-target="#addManualModal" style="border-radius: 10px;">
                        <i class="fa fa-plus mr-1"></i> เพิ่มคู่มือ/วิดีโอ
                    </button>
                </div>
            <?php endif; ?>
        </div>

        <div class="row">
            <div class="col-12">
                <div class="download-card">
                    <h4 class="mb-4 text-dark"><i class="fa-solid fa-file-arrow-down mr-2 text-primary"></i> ดาวน์โหลดคู่มือ (PDF)</h4>
                    <div class="d-flex flex-wrap">
                        <?php
                        $files = $mysqli->query("SELECT * FROM cmms_manual WHERE content_type='file' ORDER BY id ASC");
                        while($f = $files->fetch_assoc()):
                        ?>
                            <div class="position-relative">
                                <a href="<?= $f['file_path']; ?>" class="btn-download-custom" target="_blank">
                                    <i class="fa-solid fa-file-pdf mr-2 text-danger" style="font-size: 24px;"></i>
                                    <?= htmlspecialchars($f['title']); ?>
                                </a>
                                <?php if ($can_manage): ?>
                                    <div class="edit-controls">
                                        <button class="btn-edit-small edit-manual-btn" 
                                                data-id="<?= $f['id']; ?>" 
                                                data-title="<?= htmlspecialchars($f['title']); ?>" 
                                                data-type="<?= $f['content_type']; ?>">
                                            <i class="fa fa-pen"></i>
                                        </button>
                                        <a href="actions/manual_manage_db.php?sys=cmms&delete=<?= $f['id']; ?>" class="btn-delete-small" onclick="return confirm('ลบไฟล์นี้?')">
                                            <i class="fa fa-times"></i>
                                        </a>
                                    </div>
                                <?php endif; ?>
                            </div>
                        <?php endwhile; ?>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-12 mb-4">
                <h4 class="text-dark"><i class="fa-solid fa-video mr-2 text-primary"></i> วิดีโอแนะนำการใช้งาน</h4>
            </div>
            <?php
            $videos = $mysqli->query("SELECT * FROM cmms_manual WHERE content_type='video' ORDER BY id ASC");
            while ($v = $videos->fetch_assoc()):
            ?>
                <div class="col-md-6 col-xl-4 mb-4">
                    <div class="video-card-custom">
                        <div class="video-wrapper">
                            <div class="embed-responsive embed-responsive-16by9">
                                <video controls class="embed-responsive-item">
                                    <source src="<?= $v['file_path']; ?>" type="video/mp4">
                                </video>
                            </div>
                        </div>
                        <div class="video-info d-flex justify-content-between align-items-center">
                            <h3 class="video-title-text mb-0"><?= htmlspecialchars($v['title']); ?></h3>
                            <?php if ($can_manage): ?>
                                <div class="btn-group">
                                    <button class="btn btn-sm btn-outline-warning border-0 edit-manual-btn" 
                                            data-id="<?= $v['id']; ?>" 
                                            data-title="<?= htmlspecialchars($v['title']); ?>" 
                                            data-type="<?= $v['content_type']; ?>">
                                        <i class="fa fa-pen"></i>
                                    </button>
                                    <a href="actions/manual_manage_db.php?sys=cmms&delete=<?= $v['id']; ?>" class="btn btn-sm btn-outline-danger border-0" onclick="return confirm('ลบวิดีโอนี้?')">
                                        <i class="fa fa-trash"></i>
                                    </a>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>
                </div>
            <?php endwhile; ?>
        </div>
    </div>
</div>

<div class="modal fade" id="addManualModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 20px;">
            <div class="modal-header border-0">
                <h5 class="modal-title font-weight-bold">เพิ่มข้อมูลคู่มือ/วิดีโอ</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="actions/manual_manage_db.php?sys=cmms" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="sys" value="cmms">
                <input type="hidden" name="action" value="add">
                <div class="modal-body">
                    <div class="form-group">
                        <label class="small font-weight-bold">ประเภทข้อมูล</label>
                        <select name="content_type" class="form-control" required>
                            <option value="file">ไฟล์เอกสาร (PDF)</option>
                            <option value="video">วิดีโอ (MP4)</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">ชื่อหัวข้อ</label>
                        <input type="text" name="title" class="form-control" placeholder="เช่น คู่มือการลางาน" required>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">เลือกไฟล์</label>
                        <input type="file" name="cmms_file" class="form-control-file" required>
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="add_cmms" class="btn btn-primary btn-block py-3" style="border-radius: 12px; background: #7571f9;">อัปโหลดข้อมูล</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editManualModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 20px;">
            <div class="modal-header border-0">
                <h5 class="modal-title font-weight-bold text-warning">แก้ไขข้อมูลคู่มือ/วิดีโอ</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="actions/manual_manage_db.php?sys=cmms" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="sys" value="cmms">
                <input type="hidden" name="id" id="edit_id">
                <div class="modal-body">
                    <div class="form-group">
                        <label class="small font-weight-bold">ประเภทข้อมูล</label>
                        <select name="content_type" id="edit_type" class="form-control" required>
                            <option value="file">ไฟล์เอกสาร (PDF)</option>
                            <option value="video">วิดีโอ (MP4)</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">ชื่อหัวข้อ</label>
                        <input type="text" name="title" id="edit_title" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">เปลี่ยนไฟล์ (เว้นว่างหากไม่ต้องการเปลี่ยน)</label>
                        <input type="file" name="cmms_file" class="form-control-file">
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="update_cmms" class="btn btn-warning btn-block py-3 text-white" style="border-radius: 12px; font-weight: bold;">บันทึกการแก้ไข</button>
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
        const id = $(this).data('id');
        const title = $(this).data('title');
        const type = $(this).data('type'); // รับค่า content_type จาก data-type

        $('#edit_id').val(id);
        $('#edit_title').val(title);
        $('#edit_type').val(type); // กำหนดค่าให้ Select เลือกประเภทเดิมอัตโนมัติ
        
        $('#editManualModal').modal('show');
    });
});
</script>