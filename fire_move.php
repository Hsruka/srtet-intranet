<?php
session_start();
ini_set('display_errors', 1);
error_reporting(E_ALL);

require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

// --- 1. ตรวจสอบสิทธิ์ ---
$is_admin = (isset($can_manage) && $can_manage) ? true : false;
include('header.php');
include('sidebar.php');

// --- ระบบ Pagination ---
$limit = 10; // กำหนดจำนวนรายการต่อหน้า
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

// นับจำนวนทั้งหมด
$count_res = $mysqli->query("SELECT COUNT(*) as total FROM fire_locations");
$total_records = $count_res->fetch_assoc()['total'];
$total_pages = ceil($total_records / $limit);

// 1. ดึงรายการถังทั้งหมดเพื่อแสดงในตาราง
$list_query = "SELECT * FROM fire_locations ORDER BY station_name, location_building LIMIT $limit OFFSET $offset";
$list_res = $mysqli->query($list_query);
?>

<div class="content-body">
    <div class="container-fluid">
        
        <?php if ($is_admin): ?>
        <div class="card shadow-sm mb-4" style="border-radius: 20px;">
            <div class="card-header bg-white border-0 pt-4">
                <h4 class="font-weight-bold text-primary"><i class="fa fa-truck-moving mr-2"></i> ย้ายตำแหน่งถังดับเพลิง</h4>
            </div>
            <div class="card-body">
                <form action="actions/fire_move_db.php" method="POST" class="row">
                    <div class="col-md-3 form-group">
                        <label class="font-weight-bold small">เลือกถัง (Serial No.)</label>
                        <select name="serial_no" class="form-control" required style="border-radius:12px;">
                            <option value="">-- เลือกถัง --</option>
                            <?php 
                            $fe_res = $mysqli->query("SELECT serial_no FROM fire_locations");
                            while($row = $fe_res->fetch_assoc()) echo "<option value='".$row['serial_no']."'>".$row['serial_no']."</option>";
                            ?>
                        </select>
                    </div>
                    <div class="col-md-2 form-group">
                        <label class="font-weight-bold small">วันที่ย้าย</label>
                        <input type="date" name="move_date" class="form-control" style="border-radius:12px;" required value="<?= date('Y-m-d') ?>">
                    </div>
                    <div class="col-md-2 form-group">
                        <label class="font-weight-bold small">สถานีปลายทาง</label>
                        <select name="station" class="form-control" style="border-radius:12px;" required>
                            <option value="">-- เลือกสถานี --</option>
                            <?php $stations = ['TLC', 'BMR', 'BSN', 'CTK', 'WSN', 'BKH', 'TSH', 'LAK', 'KHA', 'DMG', 'LHK', 'RST'];
                            foreach ($stations as $s) echo "<option value='$s'>$s</option>"; ?>
                        </select>
                    </div>
                    <div class="col-md-3 form-group">
                        <label class="font-weight-bold small">จุดติดตั้งใหม่</label>
                        <input type="text" name="detail" class="form-control" style="border-radius:12px;" required placeholder="ระบุจุดติดตั้ง...">
                    </div>
                    <div class="col-md-2 form-group pt-4">
                        <button type="submit" class="btn btn-primary btn-block" style="border-radius: 12px;">ย้ายถัง</button>
                    </div>
                </form>
            </div>
        </div>
        <?php endif; ?>

        <div class="card shadow-sm" style="border-radius: 20px;">
            <div class="card-body">
                <h5 class="font-weight-bold mb-3">รายการถังดับเพลิงปัจจุบัน</h5>
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="bg-light">
                            <tr>
                                <th>Serial No.</th>
                                <th>สถานี</th>
                                <th>ชั้น</th>
                                <th>จุดติดตั้ง</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php while($row = $list_res->fetch_assoc()): ?>
                            <tr>
                                <td class="font-weight-bold text-danger"><?= htmlspecialchars($row['serial_no']) ?></td>
                                <td><?= htmlspecialchars($row['station_name']) ?></td>
                                <td><?= htmlspecialchars($row['location_building']) ?></td>
                                <td><?= htmlspecialchars($row['location_detail']) ?></td>
                            </tr>
                            <?php endwhile; ?>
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
<?php include('footer.php'); ?>