<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

include('header.php');
include('sidebar.php');

// การตั้งค่า Pagination
$limit = 8;
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

$where = " WHERE 1=1 ";
$search_date = $_GET['search_date'] ?? '';

if ($search_date != "") {
    $where .= " AND visit_date = '$search_date' ";
}

// นับจำนวนทั้งหมด
$total_res = $mysqli->query("SELECT COUNT(*) as total FROM web_counter_ips $where");
$total_records = $total_res->fetch_assoc()['total'];
$total_pages = ceil($total_records / $limit);

// ดึงข้อมูล
$sql = "SELECT ip_address, computer_name, visit_date, first_visit, last_activity,
        TIMESTAMPDIFF(MINUTE, first_visit, last_activity) as duration_minutes
        FROM web_counter_ips 
        $where
        ORDER BY visit_date DESC, last_activity DESC 
        LIMIT $limit OFFSET $offset";
$result = $mysqli->query($sql);
?>

<style>
    .viewer-card {
        border-radius: 15px !important;
        border: none;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
    }

    .table thead th {
        background-color: #f8f9fa !important;
        border: none;
        color: #333;
        font-size: 12px;
        letter-spacing: 0.5px;
    }

    .status-dot {
        height: 10px;
        width: 10px;
        border-radius: 50%;
        display: inline-block;
        margin-right: 5px;
    }

    .dot-online {
        background-color: #28a745;
        box-shadow: 0 0 8px #28a745;
    }
</style>

<div class="content-body bg-light">
    <div class="container-fluid">
        <div class="row mb-4">
            <div class="col-12 text-center">
                <div class="search-box d-inline-block shadow-sm bg-white p-3" style="border-radius: 15px;">
                    <form method="GET" class="form-inline justify-content-center">
                        <h5 class="mr-4 mb-2 mb-md-0 text-dark font-weight-bold">ค้นหาวันที่เข้าชม</h5>
                        <div class="input-group">
                            <div class="input-group-prepend">
                                <span class="input-group-text bg-light border-0" style="border-radius: 10px 0 0 10px;">
                                    <i class="fa fa-calendar text-muted"></i>
                                </span>
                            </div>
                            <input type="date" name="search_date" class="form-control border-0 bg-light"
                                value="<?= $search_date ?>"
                                style="border-radius: 0 10px 10px 0; min-width: 200px; height: 45px;">
                        </div>

                        <button type="submit" class="btn btn-primary ml-3 shadow-sm"
                            style="border-radius: 10px; height: 45px; min-width: 120px; background: #7571f9; border: none; font-weight: 600;">
                            <i class="fa fa-search mr-2"></i> ค้นหา
                        </button>

                        <a href="viewer.php" class="btn btn-danger ml-2 shadow-sm"
                            style="border-radius: 10px; height: 45px; min-width: 100px; line-height: 32px; border: none; font-weight: 600;">
                            <i class="fa fa-refresh mr-1"></i> ล้างค่า
                        </a>
                    </form>
                </div>
            </div>
        </div>

        <div class="card viewer-card">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead class="text-center">
                            <tr>
                                <th>วันที่เข้าชม</th>
                                <th class="text-left">ข้อมูลเครื่อง (IP / Name)</th>
                                <th>เวลาที่ใช้งาน</th>
                                <th>ระยะเวลา</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if ($result && $result->num_rows > 0):
                                while ($row = $result->fetch_assoc()):
                                    $is_online = (strtotime($row['last_activity']) > strtotime("-5 minutes") && $row['visit_date'] == date('Y-m-d'));
                            ?>
                                    <tr class="text-center">
                                        <td class="align-middle font-weight-bold"><?= date('d/m/Y', strtotime($row['visit_date'])) ?></td>
                                        <td class="text-left align-middle">
                                            <div class="d-flex align-items-center">
                                                <div class="mr-3 bg-light text-center" style="width: 35px; height: 35px; line-height: 35px; border-radius: 8px;">
                                                    <i class="fa fa-desktop text-muted small"></i>
                                                </div>
                                                <div>
                                                    <span class="d-block font-weight-bold"><?= $row['ip_address'] ?></span>
                                                    <small class="text-muted"><?= htmlspecialchars($row['computer_name'] ?: 'Unknown') ?></small>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="align-middle small">
                                            <i class="fa fa-clock-o text-success mr-1"></i> <?= date('H:i', strtotime($row['first_visit'])) ?> น.
                                            <i class="fa fa-long-arrow-right mx-1 text-muted"></i>
                                            <?= date('H:i', strtotime($row['last_activity'])) ?> น.
                                        </td>
                                        <td class="align-middle">
                                            <?php if ($is_online): ?>
                                                <span class="status-dot dot-online"></span> <small class="text-success font-weight-bold mr-2">Online</small>
                                            <?php endif; ?>
                                            <span class="badge badge-pill px-3 py-2" style="background: #eef2ff; color: #4e73df; font-size: 11px;">
                                                <?= $row['duration_minutes'] ?> นาที
                                            </span>
                                        </td>
                                    </tr>
                                <?php endwhile;
                            else: ?>
                                <tr>
                                    <td colspan="4" class="text-center py-5 text-muted">ไม่พบข้อมูลผู้เข้าชม</td>
                                </tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="card-footer bg-white border-0 py-4 d-flex justify-content-center" id="pagination-container">
                <?php include('actions/pagination.php'); ?>
            </div>
        </div>
    </div>

    <?php include('footer.php'); ?>