<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');

// 1. ตรวจสอบสิทธิ์ก่อนแสดงผล (ย้ายมาไว้บนสุดเพื่อความปลอดภัย)
if (!isset($_SESSION['admin_role']) || $_SESSION['admin_role'] !== 'super_admin') {
    header("Location: index.php");
    exit();
}

include('header.php');
include('sidebar.php');

// 1. รับค่าการค้นหาและเตรียม Pagination
$search = isset($_GET['search']) ? mysqli_real_escape_string($mysqli, $_GET['search']) : '';
$limit = 6;
$page = (isset($_GET['page']) && is_numeric($_GET['page'])) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

$where_clause = "";
$url_params = "";
if ($search != "") {
    $where_clause = " HAVING group_name LIKE '%$search%' 
                      OR dept_code LIKE '%$search%' 
                      OR all_pages LIKE '%$search%'
                      OR all_members LIKE '%$search%' ";
    $url_params = "&search=" . urlencode($search);
}

// 2. คำนวณจำนวนหน้าทั้งหมด
$total_res = $mysqli->query("SELECT COUNT(DISTINCT group_name) as total FROM admin_groups");
$total_records = $total_res->fetch_assoc()['total'];
$total_pages = ceil($total_records / $limit);

// 3. ดึงข้อมูลระบบ
$pages = [];
$page_query = $mysqli->query("SELECT file_name, page_label FROM system_pages ORDER BY id ASC");
while ($p = $page_query->fetch_assoc()) {
    $pages[$p['file_name']] = $p['page_label'];
}

$departments = [];
$dept_query = $mysqli->query("SELECT DISTINCT id_sec FROM staff WHERE id_sec != '' ORDER BY id_sec ASC");
while ($d = $dept_query->fetch_assoc()) {
    $departments[] = $d['id_sec'];
}
?>

<style>
    .card-custom {
        border-radius: 20px !important;
        border: none;
        box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
        background: #fff;
        overflow: hidden;
    }

    .table thead th {
        background-color: #bad9ff !important;
        border: none;
        padding: 18px !important;
        color: #333;
        font-weight: 600;
    }

    .view-pages-popover {
        cursor: pointer;
        border-bottom: 1px dashed #7571f9;
        color: #7571f9;
    }

    /* ปรับแต่ง Scrollbar สำหรับรายชื่อพนักงาน */
    .member-scroll-box::-webkit-scrollbar {
        width: 6px;
    }

    .member-scroll-box::-webkit-scrollbar-thumb {
        background: #eee;
        border-radius: 10px;
    }

    .member-card {
        min-width: 220px;
        flex: 0 0 calc(33.333% - 10px);
        transition: 0.2s;
    }

    .member-card:hover {
        background: #fff !important;
        transform: translateY(-2px);
    }
</style>

<div class="content-body">
    <div class="container-fluid">
        <div class="row search-section-compact no-gutters pt-2 pb-4">
            <div class="col-12 text-center">
                <form method="GET" action="admin.php" class="form-inline justify-content-center flex-wrap">
                    <h5 class="mr-4 mb-2 mb-md-0 text-dark font-weight-bold">ค้นหากลุ่มสิทธิ์</h5>
                    <input type="text" name="search" id="adminSearch" class="form-control mr-3 shadow-sm mb-2 mb-md-0"
                        style="border-radius: 12px; min-width: 350px; height: 50px;"
                        placeholder="ชื่อกลุ่ม, แผนก หรือชื่อพนักงาน..." value="<?= htmlspecialchars($search); ?>">
                    <button type="submit" class="btn btn-primary shadow-sm mr-2" style="border-radius: 10px; height: 50px; padding: 0 25px; background: #7571f9;"><i class="fa fa-search mr-2"></i>ค้นหา</button>
                    <a href="admin.php" class="btn btn-danger shadow-sm mr-3" style="border-radius: 10px; height: 50px; padding: 0 25px; display: inline-flex; align-items: center;"><i class="fa fa-refresh mr-2"></i>ล้างค่า</a>
                    <button type="button" class="btn btn-success shadow-sm" style="border-radius: 10px; height: 50px; padding: 0 25px;" data-toggle="modal" data-target="#addGroupModal">+ สร้างกลุ่มใหม่</button>
                </form>
            </div>
        </div>

        <div class="card card-custom">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table mb-0">
                        <thead>
                            <tr>
                                <th class="text-left" style="padding-left: 25px;">ชื่อกลุ่มสิทธิ์</th>
                                <th class="text-left">แผนกหลัก</th>
                                <th class="text-left">หน้าจอที่อนุญาต</th>
                                <th style="width: 150px;">จัดการ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            $group_res = $mysqli->query("
                            SELECT g.group_name, g.dept_code, 
                            GROUP_CONCAT(DISTINCT g.page_name SEPARATOR ', ') as all_pages,
                            COUNT(DISTINCT CASE WHEN s.rec_status = 1 THEN s.id END) as total_members
                        FROM admin_groups g 
                        LEFT JOIN staff s ON g.group_name = s.assigned_group
                        GROUP BY g.group_name $where_clause 
                        ORDER BY g.dept_code ASC LIMIT $limit OFFSET $offset
                        ");

                            if ($group_res && $group_res->num_rows > 0):
                                while ($g = $group_res->fetch_assoc()):
                                    $group_id_safe = str_replace(['.', ' '], '_', $g['group_name']);
                            ?>
                                    <tr class="bg-white border-bottom">
                                        <td class="text-left" style="padding-left: 25px;">
                                            <button class="btn btn-sm btn-light mr-2 toggle-members" data-target="#members_<?= $group_id_safe ?>">
                                                <i class="fa fa-users text-primary"></i>
                                            </button>
                                            <strong><?= htmlspecialchars($g['group_name']) ?></strong>
                                            <span class="badge badge-pill badge-primary ml-2" style="font-size: 10px;"><?= $g['total_members'] ?> คน</span>
                                        </td>
                                        <td class="text-left"><span class="badge badge-info"><?= htmlspecialchars($g['dept_code']) ?></span></td>
                                        <td class="text-left small text-muted">
                                            <span class="view-pages-popover" data-toggle="popover" data-trigger="hover" data-content="<?= htmlspecialchars($g['all_pages']) ?>">
                                                <i class="fa fa-eye mr-1"></i> ดูสิทธิ์เข้าถึง
                                            </span>
                                        </td>
                                        <td>
                                            <button class="btn btn-sm btn-info edit-group-btn"
                                                data-name="<?= htmlspecialchars($g['group_name']) ?>"
                                                data-dept="<?= htmlspecialchars($g['dept_code']) ?>"
                                                data-pages="<?= htmlspecialchars($g['all_pages']) ?>"> <i class="fa fa-edit"></i>
                                            </button>
                                            <a href="actions/admin_db.php?delete_group=<?= urlencode($g['group_name']) ?>"
                                                class="btn btn-sm btn-danger"
                                                onclick="return confirm('ลบกลุ่มนี้?')">
                                                <i class="fa fa-trash-alt"></i>
                                            </a>
                                        </td>
                                    </tr>

                                    <tr id="members_<?= $group_id_safe ?>" class="member-row" style="display: none; background-color: #fcfdff;">
                                        <td colspan="4" class="p-0 border-0">
                                            <div class="p-4 border-left border-primary ml-5 mb-3 shadow-sm bg-white" style="border-width: 4px !important; border-radius: 0 15px 15px 0;">
                                                <h6 class="font-weight-bold text-primary mb-3"><i class="fa fa-users-cog mr-2"></i>รายชื่อพนักงานในกลุ่มนี้ (<?= $g['total_members'] ?> คน)</h6>
                                                <div class="d-flex flex-wrap member-scroll-box" style="max-height: 110px; overflow-y: auto; gap: 10px; padding-right: 10px;">
                                                    <?php
                                                    $m_res = $mysqli->query("SELECT staff_name, id_sec FROM staff WHERE assigned_group = '" . $mysqli->real_escape_string($g['group_name']) . "'AND rec_status = 1");
                                                    if ($m_res && $m_res->num_rows > 0):
                                                        while ($m = $m_res->fetch_assoc()):
                                                    ?>
                                                            <div class="p-2 border rounded bg-light d-flex align-items-center member-card shadow-sm">
                                                                <div class="mr-2 text-center" style="width: 30px; height: 30px; background: #fff; border-radius: 50%; line-height: 30px;"><i class="fa fa-user text-muted" style="font-size: 12px;"></i></div>
                                                                <div>
                                                                    <div class="font-weight-bold text-dark" style="font-size: 12px;"><?= htmlspecialchars($m['staff_name']) ?></div>
                                                                    <small class="text-muted" style="font-size: 10px;"><?= htmlspecialchars($m['id_sec']) ?></small>
                                                                </div>
                                                            </div>
                                                        <?php endwhile;
                                                    else: ?>
                                                        <div class="text-center w-100 py-3 text-muted small"><i>ยังไม่มีพนักงานในกลุ่มนี้</i></div>
                                                    <?php endif; ?>
                                                </div>
                                            </div>
                                        </td>
                                    </tr>
                            <?php endwhile;
                            endif; ?>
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

<div class="modal fade" id="addGroupModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content" style="border-radius: 20px; box-shadow: 0 15px 50px rgba(0,0,0,0.1);">
            <form action="actions/admin_db.php" method="POST">
                <input type="hidden" name="old_group_name" id="old_group_name">
                <div class="modal-header border-0 p-4">
                    <h5 class="modal-title font-weight-bold text-dark" id="modalTitle" style="font-size: 1.25rem;">
                        <i class="fa fa-user-shield mr-2 text-primary"></i> จัดการกลุ่มสิทธิ์
                    </h5>
                    <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
                </div>
                <div class="modal-body p-4">
                    <div class="row">
                        <div class="col-md-5 border-right">
                            <div class="form-group">
                                <label class="small font-weight-bold text-muted">1. เลือกแผนกที่รับผิดชอบ</label>
                                <select name="dept_code" id="select_dept" class="form-control shadow-sm" required style="border-radius: 12px; height: 45px; border: 1px solid #7571f933;">
                                    <option value="">-- เลือกแผนก --</option>
                                    <?php foreach ($departments as $d): ?>
                                        <option value="<?= $d ?>"><?= $d ?></option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="form-group mt-4">
                                <label class="small font-weight-bold text-muted">2. ระบุชื่อกลุ่มสิทธิ์</label>
                                <div class="input-group shadow-sm" style="border-radius: 12px; overflow: hidden;">
                                    <input type="text" name="group_name" id="group_name" class="form-control"
                                        style="height: 45px; font-weight: bold; border: 1px solid #7571f933; border-right: none;"
                                        placeholder="เช่น HR001">
                                    <div class="input-group-append">
                                        <span class="input-group-text bg-white" id="name_check_icon" style="border: 1px solid #7571f933; border-left: none; min-width: 45px;">
                                            <i class="fa fa-pencil-alt text-muted"></i>
                                        </span>
                                    </div>
                                </div>
                                <div id="name_feedback" class="small mt-2 font-weight-bold" style="display: none;"></div>
                                <p class="text-muted mt-2" style="font-size: 11px;">* ชื่อกลุ่มจะใช้สำหรับผูกกับพนักงานในหน้า Staff Search</p>
                            </div>
                        </div>

                        <div class="col-md-7">
                            <label class="small font-weight-bold text-muted mb-2">3. เลือกเมนู/หน้าจอที่อนุญาตให้เข้าถึง</label>
                            <div class="page-scroll-box shadow-sm mb-2" style="max-height: 280px; overflow-y: auto; border: 1px solid #7571f933; padding: 15px; border-radius: 15px; background: #fcfdff;">
                                <?php foreach ($pages as $file => $label): ?>
                                    <div class="custom-control custom-checkbox mb-3 p-2 border-bottom border-light">
                                        <input type="checkbox" name="access_pages[]" value="<?= $file ?>" class="custom-control-input page-checkbox" id="chk_<?= str_replace('.', '_', $file) ?>">
                                        <label class="custom-control-label font-weight-bold text-dark" for="chk_<?= str_replace('.', '_', $file) ?>" style="cursor: pointer; font-size: 13px;">
                                            <?= $label ?> <small class="text-muted ml-1">(<?= $file ?>)</small>
                                        </label>
                                    </div>
                                <?php endforeach; ?>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-0 p-4">
                    <button type="button" class="btn btn-light px-4" data-dismiss="modal" style="border-radius: 12px;">ยกเลิก</button>
                    <button type="submit" name="save_group" id="btnSubmit" class="btn btn-primary px-5 shadow"
                        style="border-radius: 12px; background: #7571f9; font-weight: bold; height: 45px;">
                        <i class="fa fa-save mr-2"></i> บันทึกข้อมูล
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php include('footer.php'); ?>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
    const urlParams = new URLSearchParams(window.location.search);
    const status = urlParams.get('status');
    if (status === 'name_taken') {
        Swal.fire({
            icon: 'error',
            title: 'ชื่อกลุ่มนี้มีอยู่แล้ว!',
            text: 'กรุณาใช้ชื่ออื่น',
            confirmButtonColor: '#7571f9'
        });
    } else if (status === 'success') {
        Swal.fire({
            icon: 'success',
            title: 'บันทึกสำเร็จ',
            timer: 1500,
            showConfirmButton: false
        });
    } else if (status === 'deleted') {
        Swal.fire({
            icon: 'success',
            title: 'ลบเรียบร้อยแล้ว',
            timer: 1500,
            showConfirmButton: false
        });
    }

    $(document).ready(function() {
        $('#adminSearch').on('input', function() {
            let searchValue = $(this).val();
            $.ajax({
                url: 'admin.php',
                type: 'GET',
                data: {
                    search: searchValue
                },
                success: function(response) {
                    $('tbody').html($(response).find('tbody').html());
                    $('nav[aria-label="Page navigation"]').parent().html($(response).find('nav[aria-label="Page navigation"]').parent().html());
                    $('[data-toggle="popover"]').popover();
                }
            });
        });

        $('[data-toggle="popover"]').popover();

        $(document).on('click', '.toggle-members', function() {
            $($(this).data('target')).fadeToggle(200);
            $(this).find('i').toggleClass('fa-users fa-chevron-up');
        });

        $('.btn-add-main').on('click', function() {
            $('#modalTitle').text('สร้างกลุ่มสิทธิ์ใหม่');
            $('#btnSubmit').text('บันทึกกลุ่มสิทธิ์');
            $('#old_group_name').val('');
            $('#group_name').val('');
            $('#select_dept').val('');
            $('.page-checkbox').prop('checked', false);
            $('#name_feedback').hide();
            $('#name_check_icon i').attr('class', 'fa fa-pencil-alt text-muted').css('color', '');
            $('#btnSubmit').prop('disabled', false);
        });

        $(document).on('click', '.edit-group-btn', function() {
            const groupName = $(this).data('name');
            const deptCode = $(this).data('dept');
            const pagesString = $(this).data('pages') || "";
            const selectedPages = pagesString.split(',');

            $('#modalTitle').text('แก้ไขกลุ่มสิทธิ์: ' + groupName);
            $('#old_group_name').val(groupName);
            $('#group_name').val(groupName);
            $('#select_dept').val(deptCode).trigger('change'); // เปลี่ยนจาก #dept_code เป็น #select_dept ให้ตรงกับ ID ใน HTML

            // 1. ล้างการติ๊กถูกของเดิมออกให้หมดก่อน
            $('.page-checkbox').prop('checked', false); // ใช้ class .page-checkbox ที่คุณตั้งไว้

            // 2. ติ๊กถูกเฉพาะหน้าที่อยู่ในข้อมูลเดิม
            selectedPages.forEach(page => {
                $(`input[name="access_pages[]"][value="${page.trim()}"]`).prop('checked', true); // แก้ชื่อ name ให้ตรงกับในฟอร์ม
            });

            // แก้ไขจาก #adminGroupModal เป็น #addGroupModal
            $('#addGroupModal').modal('show');
        });

        $('#select_dept').on('change', function() {
            let dept = $(this).val();
            if (dept && $('#old_group_name').val() === '') {
                $.get('actions/admin_db.php', {
                    get_next_code: dept
                }, function(code) {
                    $('#group_name').val(dept + code).trigger('input');
                });
            }
        });

        $('#group_name').on('input', function() {
            let groupName = $(this).val().trim();
            let oldName = $('#old_group_name').val();
            if (groupName.length < 2) {
                $('#name_feedback').hide();
                $('#name_check_icon i').attr('class', 'fa fa-pencil-alt text-muted');
                return;
            }
            if (groupName === oldName) {
                showStatusUI('available', 'ชื่อเดิมของคุณ');
                return;
            }
            $.get('actions/admin_db.php', {
                check_group_name: groupName
            }, function(response) {
                showStatusUI(response.trim());
            });
        });

        function showStatusUI(status, customMsg = '') {
            if (status === 'taken') {
                $('#name_feedback').html('<i class="fa fa-times-circle mr-1"></i> ชื่อกลุ่มนี้ถูกใช้ไปแล้ว').css('color', '#ff5e5e').show();
                $('#name_check_icon i').attr('class', 'fa fa-times-circle text-danger').css('color', '#ff5e5e');
                $('#btnSubmit').prop('disabled', true).css('opacity', '0.5');
            } else {
                let msg = customMsg ? customMsg : 'ชื่อกลุ่มนี้สามารถใช้งานได้';
                $('#name_feedback').html('<i class="fa fa-check-square mr-1"></i> ' + msg).css('color', '#28a745').show();
                $('#name_check_icon i').attr('class', 'fa fa-check-circle text-success').css('color', '#28a745');
                $('#btnSubmit').prop('disabled', false).css('opacity', '1');
            }
        }
    });
</script>