<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

include('header.php'); 
include('sidebar.php'); 
?>

<style>
    /* 1. สไตล์พื้นหลังและช่องว่างเพื่อให้ดูมีมิติเหมือนหน้า staff */
    body { background-color: #f4f7fd !important; }
    
    .content-body { 
        padding-left: 20px !important; 
        padding-top: 5px !important; 
        padding-right: 20px !important;
    }

    /* 2. กรอบสีขาวหุ้มตารางพร้อมขอบมนสวยงาม */
    .table-wrapper-custom {
        background: #fff;
        border-radius: 20px; 
        box-shadow: 0 5px 20px rgba(0,0,0,0.02);
        overflow: hidden;
        margin-top: 10px;
    }

    /* 3. สไตล์หัวตารางสีฟ้ากว้างเต็มพื้นที่ */
    .table thead th { 
        background-color: #bad9ff !important; 
        color: #333; 
        font-weight: 600; 
        border: none; 
        padding: 18px !important; 
    }
    
    .btn-add-main { 
        border-radius: 12px; padding: 10px 25px; font-weight: 600; 
        background: #7571f9; color: #fff; border: none; transition: 0.3s; 
        box-shadow: 0 4px 15px rgba(117, 113, 249, 0.3); 
    }
    .btn-add-main:hover { transform: translateY(-2px); background: #5d59e0; color: #fff; }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row pt-4 pb-4 no-gutters align-items-center">
            <div class="col-md-6">
                <h4 class="text-dark font-weight-bold mb-0">รายการวันหยุดประจำปี</h4>
            </div>
            <div class="col-md-6 text-right">
                <?php if ($can_manage): ?>
                    <button type="submit" form="bulkDeleteForm" name="bulk_delete" class="btn btn-danger mr-2" 
                            style="border-radius: 10px; display: none;" id="btnDeleteAll" 
                            onclick="return confirm('ยืนยันการลบรายการที่เลือกทั้งหมด?')">
                        <i class="fa-solid fa-trash-can mr-1"></i> ลบที่เลือก
                    </button>
                    <button class="btn btn-add-main" data-toggle="modal" data-target="#addHolidayModal">
                        <i class="fa-solid fa-calendar-plus mr-2"></i>เพิ่มวันหยุด
                    </button>
                <?php endif; ?>
            </div>
        </div>

        <div class="table-wrapper-custom">
            <form id="bulkDeleteForm" action="holiday_db.php" method="POST">
                <div class="table-responsive">
                    <table class="table table-striped mb-0">
                        <thead>
                            <tr class="text-center">
                                <?php if ($can_manage): ?>
                                    <th style="width: 50px;"><input type="checkbox" id="checkAll"></th>
                                <?php endif; ?>
                                <th style="width: 80px;">ลำดับ</th>
                                <th class="text-left">ชื่อวันหยุด</th>
                                <th style="width: 250px;">ตรงกับวันที่</th>
                                <th style="width: 250px;">วันหยุดชดเชย</th>
                                <?php if ($can_manage): ?><th style="width: 120px;">จัดการ</th><?php endif; ?>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            $result = $mysqli->query("SELECT * FROM holidays ORDER BY start_date ASC");
                            $i = 1;
                            if ($result && $result->num_rows > 0):
                                while ($row = $result->fetch_assoc()):
                            ?>
                            <tr class="text-center">
                                <?php if ($can_manage): ?>
                                    <td class="align-middle"><input type="checkbox" name="ids[]" value="<?= $row['id']; ?>" class="itemCheckbox"></td>
                                <?php endif; ?>
                                <td class="align-middle"><?= $i++; ?></td>
                                <td class="text-left align-middle font-weight-bold"><?= htmlspecialchars($row['holiday_name']); ?></td>
                                <td class="align-middle"><?= htmlspecialchars($row['holiday_date_text']); ?></td>
                                <td class="align-middle text-muted"><?= htmlspecialchars($row['compensation_text']) ?: '-'; ?></td>
                                <?php if ($can_manage): ?>
                                    <td class="align-middle">
                                        <button type="button" class="btn btn-sm btn-outline-warning border-0 edit-holiday-btn mr-2" 
                                                data-toggle="modal" data-target="#editHolidayModal"
                                                data-id="<?= $row['id']; ?>" data-name="<?= htmlspecialchars($row['holiday_name']); ?>"
                                                data-start="<?= $row['start_date']; ?>" data-end="<?= $row['end_date']; ?>"
                                                data-compdate="<?= $row['comp_date']; ?>">
                                            <i class="fa-solid fa-pen-to-square"></i>
                                        </button>
                                        <a href="actions/holiday_db.php?delete=<?= $row['id']; ?>" class="btn btn-sm btn-outline-danger border-0" onclick="return confirm('ยืนยันการลบ?')">
                                            <i class="fa-solid fa-trash"></i>
                                        </a>
                                    </td>
                                <?php endif; ?>
                            </tr>
                            <?php endwhile; else: ?>
                                <tr><td colspan="6" class="text-center py-5 text-muted">ยังไม่มีข้อมูลวันหยุดในระบบ</td></tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="addHolidayModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0" style="border-radius: 20px;">
            <div class="modal-header border-0">
                <h5 class="modal-title font-weight-bold">เพิ่มรายการวันหยุดใหม่</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="actions/holiday_db.php" method="POST">
                <div class="modal-body">
                    <div class="form-group">
                        <label class="small font-weight-bold">ชื่อวันหยุด</label>
                        <input type="text" name="holiday_name" class="form-control bg-light border-0" style="border-radius: 10px;" required>
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="small font-weight-bold">ตั้งแต่วันที่</label>
                                <input type="date" name="start_date" class="form-control bg-light border-0" style="border-radius: 10px;" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="small font-weight-bold">ถึงวันที่ (ถ้าหยุดวันเดียวไม่ต้องใส่)</label>
                                <input type="date" name="end_date" class="form-control bg-light border-0" style="border-radius: 10px;">
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">วันที่หยุดชดเชย (ถ้ามี)</label>
                        <input type="date" name="comp_date" class="form-control bg-light border-0" style="border-radius: 10px;">
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="add_holiday" class="btn btn-primary btn-block py-3" style="border-radius: 12px; background: #7571f9;">บันทึกข้อมูล</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="editHolidayModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0" style="border-radius: 20px;">
            <div class="modal-header border-0">
                <h5 class="modal-title font-weight-bold">แก้ไขรายการวันหยุด</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="actions/holiday_db.php" method="POST">
                <input type="hidden" name="holiday_id" id="edit_id">
                <div class="modal-body">
                    <div class="form-group">
                        <label class="small font-weight-bold">ชื่อวันหยุด</label>
                        <input type="text" name="holiday_name" id="edit_name" class="form-control bg-light border-0" style="border-radius: 10px;" required>
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="small font-weight-bold">ตั้งแต่วันที่</label>
                                <input type="date" name="start_date" id="edit_start" class="form-control bg-light border-0" style="border-radius: 10px;" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="small font-weight-bold">ถึงวันที่</label>
                                <input type="date" name="end_date" id="edit_end" class="form-control bg-light border-0" style="border-radius: 10px;">
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="small font-weight-bold">วันที่หยุดชดเชย (ถ้ามี)</label>
                        <input type="date" name="comp_date" id="edit_comp_date" class="form-control bg-light border-0" style="border-radius: 10px;">
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="submit" name="update_holiday" class="btn btn-success btn-block py-3" style="border-radius: 12px;">อัปเดตข้อมูล</button>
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
    // ระบบเลือกทั้งหมด
    $('#checkAll').click(function() {
        $('.itemCheckbox').prop('checked', this.checked);
        toggleDeleteButton();
    });

    $('.itemCheckbox').click(function() {
        if (!$(this).is(':checked')) {
            $('#checkAll').prop('checked', false);
        }
        toggleDeleteButton();
    });

    // แสดง/ซ่อนปุ่มลบ
    function toggleDeleteButton() {
        if ($('.itemCheckbox:checked').length > 0) {
            $('#btnDeleteAll').fadeIn();
        } else {
            $('#btnDeleteAll').fadeOut();
            $('#checkAll').prop('checked', false);
        }
    }

    // แก้ไขข้อมูล (ดึงค่าใส่ Modal)
    $('.edit-holiday-btn').on('click', function() {
        $('#edit_id').val($(this).data('id'));
        $('#edit_name').val($(this).data('name'));
        $('#edit_start').val($(this).data('start'));
        $('#edit_end').val($(this).data('end'));
        $('#edit_comp_date').val($(this).data('compdate'));
    });
});
</script>