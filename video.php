<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

include('header.php');
include('sidebar.php');

// 1. จัดเตรียมเงื่อนไขการค้นหา
$where = " WHERE 1=1 ";
$search_video = isset($_GET['search_video']) ? mysqli_real_escape_string($mysqli, $_GET['search_video']) : '';
$id_sec_filter = isset($_GET['id_sec']) ? mysqli_real_escape_string($mysqli, $_GET['id_sec']) : '';

if ($search_video != "") { $where .= " AND v_title LIKE '%$search_video%' "; }
if ($id_sec_filter != "") { $where .= " AND id_sec = '$id_sec_filter' "; }

$depts_res = $mysqli->query("SELECT DISTINCT id_sec FROM video_gallery WHERE id_sec IS NOT NULL AND id_sec != '' ORDER BY id_sec ASC");
?>

<style>
    .search-wrapper {
        background: transparent;
        border-radius: 0;
        padding: 10px 0 30px 0;
        box-shadow: none;
    }
    .video-card {
        border-radius: 20px !important;
        transition: all 0.3s ease;
        border: none !important;
        background: #fff;
        box-shadow: 0 4px 15px rgba(0,0,0,0.05) !important;
    }
    .video-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 30px rgba(0,0,0,0.1) !important;
    }
    .video-thumb-container {
        position: relative;
        border-radius: 20px 20px 0 0;
        overflow: hidden;
        background: #000;
    }
    .video-badge {
        position: absolute;
        top: 15px;
        right: 15px;
        z-index: 2;
        background: rgba(255, 255, 255, 0.9);
        backdrop-filter: blur(5px);
        color: #7571f9;
        font-weight: 700;
        padding: 5px 12px;
        border-radius: 10px;
        font-size: 11px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }
    .search-wrapper {
        background: #fff;
        border-radius: 20px;
        padding: 25px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.03);
    }
    .btn-custom {
        border-radius: 12px !important;
        padding: 10px 20px !important;
        font-weight: 600 !important;
        transition: 0.2s;
    }
    .btn-custom:hover { opacity: 0.9; transform: scale(1.02); }
    .video-title { color: #333; font-size: 1.1rem; line-height: 1.4; }
    .video-desc { color: #888; font-size: 0.85rem; height: 40px; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="search-wrapper mb-4">
    <div class="row align-items-center">
        <div class="col-lg-3">
            <h3 class="font-weight-bold text-dark mb-1">คลังวิดีโอ</h3>
            <p class="text-muted small mb-0">Video Gallery</p>
        </div>
        <div class="col-lg-9">
            <form method="GET" action="video.php" id="videoFilterForm" class="form-inline justify-content-lg-end">
                <div class="input-group mr-2 shadow-sm" style="border-radius: 12px; overflow: hidden; border: 1px solid #eee;">
                    <div class="input-group-prepend">
                        <span class="input-group-text bg-white border-0"><i class="fa fa-search text-muted"></i></span>
                    </div>
                    <input type="text" name="search_video" id="videoSearch" class="form-control border-0" 
                           placeholder="ค้นหาชื่อวิดีโอ..." value="<?= htmlspecialchars($search_video) ?>"
                           style="min-width: 200px; height: 45px;">
                </div>
                <select name="id_sec" id="deptFilter" class="form-control mr-2 shadow-sm" 
                        style="border-radius: 12px; height: 45px; border: 1px solid #eee; min-width: 150px;">
                    <option value="">ทุกแผนก</option>
                    <?php $depts_res->data_seek(0); while ($d = $depts_res->fetch_assoc()): ?>
                        <option value="<?= htmlspecialchars($d['id_sec']) ?>" <?= $id_sec_filter == $d['id_sec'] ? 'selected' : '' ?>>
                            <?= htmlspecialchars($d['id_sec']) ?>
                        </option>
                    <?php endwhile; ?>
                </select>
                <button type="button" id="btnClearFilter" class="btn btn-white shadow-sm mr-2 text-danger" style="border-radius: 12px; height: 45px;">
                    <i class="fa fa-sync-alt"></i> ล้างค่า
                </button>
                <?php if ($can_manage): ?>
                    <button type="button" class="btn btn-success shadow-sm" data-toggle="modal" data-target="#addVideoModal" 
                            style="border-radius: 12px; height: 45px; font-weight: bold;">
                        <i class="fa fa-plus"></i> เพิ่มวิดีโอ
                    </button>
                <?php endif; ?>
            </form>
        </div>
    </div>
</div>

        <div class="row" id="videoContainer">
            <?php
            $res = $mysqli->query("SELECT * FROM video_gallery $where ORDER BY id DESC");
            if ($res && $res->num_rows > 0):
                while ($row = $res->fetch_assoc()):
            ?>
                <div class="col-md-6 col-lg-4 mb-4">
                    <div class="card video-card shadow-sm h-100">
                        <div class="video-thumb-container">
                            <span class="video-badge">
                                <i class="fa fa-tag mr-1"></i> <?= htmlspecialchars($row['id_sec']); ?>
                            </span>
                            <div class="embed-responsive embed-responsive-16by9">
                                <video controls class="embed-responsive-item" poster="images/video_poster.png">
                                    <source src="<?= $row['v_path']; ?>" type="video/mp4">
                                </video>
                            </div>
                        </div>
                        <div class="card-body p-4">
                            <h5 class="video-title font-weight-bold mb-2"><?= htmlspecialchars($row['v_title']); ?></h5>
                            <p class="video-desc mb-4"><?= htmlspecialchars($row['v_desc']); ?></p>

                            <?php if ($can_manage): ?>
                                <div class="d-flex justify-content-between align-items-center pt-3 border-top">
                                    <small class="text-muted"><i class="fa fa-clock-o mr-1"></i> แก้ไขล่าสุด</small>
                                    <div>
                                        <button class="btn btn-sm btn-outline-warning mr-1 edit-video-btn"
                                            style="border-radius: 8px;"
                                            data-id="<?= $row['id']; ?>"
                                            data-title="<?= htmlspecialchars($row['v_title']); ?>"
                                            data-desc="<?= htmlspecialchars($row['v_desc']); ?>"
                                            data-id-sec="<?= htmlspecialchars($row['id_sec']); ?>">
                                            <i class="fa fa-edit"></i>
                                        </button>
                                        <a href="video_db.php?delete=<?= $row['id']; ?>" class="btn btn-sm btn-outline-danger" 
                                           style="border-radius: 8px;" onclick="return confirm('คุณต้องการลบวิดีโอนี้ใช่หรือไม่?')">
                                            <i class="fa fa-trash"></i>
                                        </a>
                                    </div>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>
                </div>
            <?php endwhile; else: ?>
                <div class="col-12 text-center py-5">
                    <img src="images/no_data.svg" style="width: 200px; opacity: 0.5;" class="mb-4">
                    <h4 class="text-muted">ขออภัย! ไม่พบวิดีโอที่คุณกำลังค้นหา</h4>
                    <button class="btn btn-primary mt-3 btn-custom" onclick="$('#btnClearFilter').click()">กลับไปดูวิดีโอทั้งหมด</button>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<div class="modal fade" id="addVideoModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 20px;">
            <form action="video_db.php" method="POST" enctype="multipart/form-data">
                <div class="modal-body p-4 text-dark">
                    <h5 class="font-weight-bold mb-4">อัปโหลดวิดีโอใหม่</h5>
                    <div class="form-group">
                        <label class="small font-weight-bold">ระบุแผนก (id_sec)</label>
                        <select name="id_sec" class="form-control" required style="border-radius: 10px;">
                            <option value="">-- เลือกแผนก --</option>
                            <?php
                            $staff_depts = $mysqli->query("SELECT DISTINCT id_sec FROM staff WHERE id_sec != '' ORDER BY id_sec ASC");
                            while ($sd = $staff_depts->fetch_assoc()) echo "<option value='" . htmlspecialchars($sd['id_sec']) . "'>" . htmlspecialchars($sd['id_sec']) . "</option>";
                            ?>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">หัวข้อวิดีโอ</label>
                        <input type="text" name="v_title" class="form-control" required style="border-radius: 10px;">
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">คำอธิบาย</label>
                        <textarea name="v_desc" class="form-control" rows="2" style="border-radius: 10px;"></textarea>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">ไฟล์วิดีโอ (MP4)</label>
                        <input type="file" name="video_file" class="form-control-file" accept="video/mp4" required>
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="add_video" class="btn btn-primary btn-block py-3" style="border-radius: 12px; background: #7571f9;">บันทึกข้อมูล</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editVideoModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: 20px;">
            <form action="video_db.php" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="id" id="edit_id">
                <div class="modal-body p-4 text-dark">
                    <h5 class="font-weight-bold mb-4 text-warning">แก้ไขข้อมูลวิดีโอ</h5>
                    <div class="form-group">
                        <label class="small font-weight-bold">แผนกที่เกี่ยวข้อง</label>
                        <select name="id_sec" id="edit_id_sec" class="form-control" required style="border-radius: 10px;">
                            <?php
                            $all_depts = $mysqli->query("SELECT DISTINCT id_sec FROM staff WHERE id_sec != '' ORDER BY id_sec ASC");
                            while ($dept = $all_depts->fetch_assoc()) echo "<option value='" . $dept['id_sec'] . "'>" . $dept['id_sec'] . "</option>";
                            ?>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">หัวข้อวิดีโอ</label>
                        <input type="text" name="v_title" id="edit_title" class="form-control" required style="border-radius: 10px;">
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">คำอธิบาย</label>
                        <textarea name="v_desc" id="edit_desc" class="form-control" rows="2" style="border-radius: 10px;"></textarea>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">เปลี่ยนไฟล์วิดีโอ (ถ้ามี)</label>
                        <input type="file" name="video_file" class="form-control-file" accept="video/mp4">
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="update_video" class="btn btn-warning btn-block py-3 text-white" style="border-radius: 12px; font-weight:bold;">บันทึกการแก้ไข</button>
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
    function fetchVideos() {
        let searchValue = $('#videoSearch').val();
        let deptValue = $('#deptFilter').val();
        $.ajax({
            url: 'video.php',
            type: 'GET',
            data: { search_video: searchValue, id_sec: deptValue },
            success: function(response) {
                const newContent = $(response).find('#videoContainer').html();
                $('#videoContainer').html(newContent);
            }
        });
    }

    $('#videoSearch').on('input', function() { fetchVideos(); });
    $('#deptFilter').on('change', function() { fetchVideos(); });
    
    $('#btnClearFilter').on('click', function() {
        $('#videoSearch').val(''); 
        $('#deptFilter').val('');  
        fetchVideos();              
        window.history.replaceState({}, document.title, "video.php");
    });

    $(document).on('click', '.edit-video-btn', function() {
        $('#edit_id').val($(this).data('id'));
        $('#edit_title').val($(this).data('title'));
        $('#edit_desc').val($(this).data('desc'));
        $('#edit_id_sec').val($(this).data('id-sec'));
        $('#editVideoModal').modal('show');
    });
});
</script>