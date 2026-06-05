<?php
session_start();
require_once('../ini/condb.php');
require_once('../ini/auth_check.php');

// ==========================================
// 🔒 บังคับล็อกอินและจดจำหน้าที่จะเด้งกลับ
// ==========================================
if (empty($_SESSION['staff_id'])) {
    $_SESSION['return_url'] = $_SERVER['REQUEST_URI'];
    header("Location: ../login.php");
    exit;
}

$serial = isset($_GET['serial']) ? $mysqli->real_escape_string(trim($_GET['serial'])) : '';
$data = null;
if (!empty($serial)) {
    $sql = "SELECT fl.*, fe.type, fe.brand FROM fire_locations fl 
            LEFT JOIN fire_extinguishers fe ON fl.serial_no = fe.serial_no 
            WHERE fl.serial_no = '$serial' OR fl.fhc_num = '$serial' LIMIT 1";
    $result = $mysqli->query($sql);
    if ($result && $result->num_rows > 0) {
        $data = $result->fetch_assoc();
    }
}

// ตรวจสอบว่าเป็น FHC หรือไม่ (ดูจากค่า is_fhc ในฐานข้อมูลอย่างเดียว ไม่ต้องเทียบรหัส QR)
$is_fhc_mode = ($data && $data['is_fhc'] == 1);

$equipment_id = !empty($data['serial_no']) ? $data['serial_no'] : '';
// กรณีตู้ว่างเปล่า ไม่มีถัง ค่อยใช้เลขตู้แก้ขัด
if (empty($equipment_id) && $is_fhc_mode) {
    $equipment_id = $data['fhc_num']; 
}

$fhc_num = $is_fhc_mode ? $data['fhc_num'] : '';
$display_type = $is_fhc_mode ? (!empty($data['type']) ? 'FHC (' . $data['type'] . ')' : 'FHC') : (!empty($data['type']) ? $data['type'] : 'ถังดับเพลิง');
$station_name = $data['station_name'] ?? '';
$location_detail = $data['location_detail'] ?? '';
$checker_name = $_SESSION['admin_name'] ?? $_SESSION['staff_name'] ?? 'ผู้ตรวจสอบ';

function renderCheckItem($name, $label)
{
    return '
    <div class="col-12 col-md-6 mb-3">
        <div class="check-card">
            <div class="check-title">' . $label . '</div>
            <select name="' . $name . '" class="form-control check-select">
                <option value="ปกติ">&#10004; ปกติ</option>
                <option value="ผิดปกติ">&#10060; ผิดปกติ</option>
            </select>
        </div>
    </div>';
}
?>
<!DOCTYPE html>
<html lang="th">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>บันทึกการตรวจสอบ</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Kanit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Kanit', sans-serif;
            background: #f4f7fd;
            padding: 15px 10px;
        }

        .form-card {
            border-radius: 20px;
            border: none;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            background: #fff;
            max-width: 700px;
            margin: 0 auto;
            overflow: hidden;
        }

        .form-header {
            padding: 20px;
            border-bottom: 1px solid #f1f2f6;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .form-header h5 {
            margin: 0;
            font-weight: 700;
            color: #2f3542;
        }

        .section-title {
            font-size: 0.95rem;
            font-weight: 700;
            color: #7571f9;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }

        .section-title i {
            margin-right: 8px;
        }

        .form-label-custom {
            font-size: 0.85rem;
            font-weight: 600;
            color: #57606f;
            margin-bottom: 5px;
        }

        .form-label-custom i {
            color: #7571f9;
            width: 16px;
            text-align: center;
            margin-right: 4px;
        }

        .input-custom {
            border-radius: 10px;
            background: #f8f9fa;
            border: 1px solid #e2e8f0;
            font-size: 0.95rem;
            font-weight: 500;
            color: #2f3542;
        }

        .input-custom[readonly] {
            background: #f1f2f6;
            color: #57606f;
            opacity: 1;
        }

        .checklist-container {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 15px;
            padding: 20px 15px 5px 15px;
            margin-bottom: 20px;
        }

        .check-card {
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 15px 10px;
            text-align: center;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .check-title {
            font-size: 0.85rem;
            font-weight: 600;
            color: #2f3542;
            margin-bottom: 10px;
            line-height: 1.3;
        }

        .check-select {
            border-radius: 8px;
            font-weight: 600;
            text-align: center;
            cursor: pointer;
            border: 1px solid #cbd5e1;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.02);
        }

        .btn-action {
            border-radius: 12px;
            font-weight: 600;
            padding: 12px;
            font-size: 1rem;
            transition: 0.3s;
        }

        .btn-save {
            background: #7571f9;
            color: #fff;
            border: none;
            box-shadow: 0 4px 15px rgba(117, 113, 249, 0.3);
        }

        .btn-save:hover {
            background: #5e59f2;
            color: #fff;
            transform: translateY(-2px);
        }

        .btn-cancel {
            background: #fff;
            color: #57606f;
            border: 1px solid #dfe4ea;
        }

        .group-divider {
            font-size: 0.8rem;
            font-weight: 700;
            color: #a4b0be;
            text-transform: uppercase;
            border-bottom: 1px solid #f1f2f6;
            padding-bottom: 5px;
            margin: 15px 10px 15px 10px;
            width: 100%;
        }

        select.input-custom[readonly] {
            pointer-events: none;
        }

        /* แก้ไขส่วนปุ่มกากบาทของรูป */
        .btn-remove-img {
            position: absolute;
            top: -8px;
            right: -8px;
            cursor: pointer;
            border-radius: 50%;
            padding: 5px 7px;
            font-size: 11px;
            z-index: 10;
            background-color: #ff5e5e;
            color: #fff;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
            transition: 0.2s;
        }

        .btn-remove-img:hover {
            background-color: #e04a4a;
            transform: scale(1.1);
        }
    </style>
</head>

<body>

    <div class="container-fluid px-0 pb-4">
        <div style="max-width: 700px; margin: 0 auto 15px auto; text-align: right;">
            <a href="../logout.php" class="btn btn-sm shadow-sm" style="border-radius: 20px; font-weight: bold; background: #fff; color: #ff5e5e; border: 1px solid #ff5e5e;">
                <i class="fa fa-sign-out-alt mr-1"></i> ออกจากระบบ
            </a>
        </div>

        <div class="form-card">
            <div class="form-header">
                <h5>
                    <?php if ($is_fhc_mode): ?>
                        <i class="fa fa-columns text-info mr-2"></i> ตรวจตู้ FHC
                    <?php else: ?>
                        <i class="fa fa-fire text-danger mr-2"></i> ตรวจถังดับเพลิง
                    <?php endif; ?>
                </h5>
                <button onclick="window.location.href='check_fire.php?serial=<?= urlencode($serial) ?>'" class="close" style="outline: none;">&times;</button>
            </div>

            <div class="card-body p-4">
                <form id="inspectionForm" enctype="multipart/form-data">
                    <div class="row mb-4">
                        <div class="col-12 col-md-6 form-group">
                            <label class="form-label-custom"><i class="fa fa-fire-extinguisher"></i> หมายเลขถัง (ID)</label>
                            <input type="text" name="equipment_id" class="form-control input-custom font-weight-bold" value="<?= htmlspecialchars($equipment_id) ?>" readonly>
                        </div>

                        <?php if ($is_fhc_mode): ?>
                            <div class="col-12 col-md-6 form-group">
                                <label class="form-label-custom"><i class="fa fa-columns"></i> หมายเลขตู้ FHC</label>
                                <input type="text" name="fhc_num" class="form-control input-custom text-danger font-weight-bold" value="<?= htmlspecialchars($fhc_num) ?>" readonly>
                            </div>
                        <?php endif; ?>

                        <div class="col-12 col-md-6 form-group">
                            <label class="form-label-custom"><i class="fa fa-tag"></i> ประเภทอุปกรณ์</label>
                            <input type="text" name="display_type" class="form-control input-custom" value="<?= htmlspecialchars($display_type) ?>" readonly>
                        </div>

                        <div class="col-12 col-md-6 form-group">
                            <label class="form-label-custom"><i class="fa fa-university"></i> สถานี</label>
                            <input type="text" name="station_name" class="form-control input-custom" value="<?= htmlspecialchars($station_name) ?>" readonly>
                        </div>

                        <div class="col-12 col-md-6 form-group">
                            <label class="form-label-custom"><i class="fa fa-map-marker-alt"></i> สถานที่ติดตั้ง</label>
                            <input type="text" name="location_detail" class="form-control input-custom" value="<?= htmlspecialchars($location_detail) ?>" readonly>
                        </div>

                        <div class="col-12 col-md-6 form-group">
                            <label class="form-label-custom"><i class="fa fa-user-check"></i> ผู้ตรวจสอบ</label>
                            <input type="text" name="checker_name" class="form-control input-custom text-success font-weight-bold" value="<?= htmlspecialchars($checker_name) ?>" readonly>
                        </div>

                        <div class="col-12 col-md-6 form-group">
                            <label class="form-label-custom"><i class="fa fa-pencil-alt text-warning"></i> ผู้บันทึก (พิมพ์ชื่อ)</label>
                            <input type="text" name="recorder_name" class="form-control input-custom" placeholder="ระบุชื่อผู้กรอกฟอร์ม..." required>
                        </div>

                        <div class="col-12 col-md-6 form-group mb-0">
                            <label class="form-label-custom"><i class="fa fa-calendar-alt"></i> วันที่ตรวจสอบ</label>
                            <input type="date" name="check_date" class="form-control input-custom" value="<?= date('Y-m-d') ?>" required>
                        </div>
                    </div>

                    <div class="section-title"><i class="fa fa-list-ul"></i> รายการตรวจสอบมาตรฐาน</div>
                    <div class="checklist-container">
                        <div class="row">
                            <?php if ($is_fhc_mode): ?>
                                <div class="group-divider">สภาพตู้และอุปกรณ์</div>
                                <?= renderCheckItem('door_status', 'ประตูอยู่ในสภาพปกติ') ?>
                                <?= renderCheckItem('clean_status', 'ความสะอาดของตู้') ?>
                                <?= renderCheckItem('dispenser_equip', 'อุปกรณ์ของหัวจ่าย') ?>
                                <?= renderCheckItem('hose_stored', 'สายดับเพลิงเก็บได้ถูกต้อง') ?>
                                <?= renderCheckItem('valve_status', 'วาล์วอยู่ในสภาพปิด') ?>

                                <div class="group-divider">ถังดับเพลิงและสติ๊กเกอร์</div>
                                <?= renderCheckItem('pressure_gauge', 'มาตรวัด') ?>
                                <?= renderCheckItem('safety_pin', 'สลักนิรภัย') ?>
                                <?= renderCheckItem('body_condition', 'ตัวถัง') ?>
                                <?= renderCheckItem('hose_condition', 'สายและหัวฉีด') ?>

                                <div class="group-divider">สติ๊กเกอร์</div>
                                <?= renderCheckItem('sticker_extinguisher', 'สติ๊กเกอร์ถังดับเพลิง') ?>
                                <?= renderCheckItem('sticker_hose', 'สติ๊กเกอร์สายฉีด') ?>
                                <?= renderCheckItem('sticker_nozzle', 'สติ๊กเกอร์หัวฉีด') ?>

                            <?php else: ?>
                                <?= renderCheckItem('pressure_gauge', 'มาตรวัด') ?>
                                <?= renderCheckItem('safety_pin', 'สลักนิรภัย') ?>
                                <?= renderCheckItem('body_condition', 'ตัวถัง') ?>
                                <?= renderCheckItem('hose_condition', 'สายและหัวฉีด') ?>
                            <?php endif; ?>
                        </div>
                    </div>

                    <div class="row mt-4">
                        <div class="col-12 form-group">
                            <label class="form-label-custom"><i class="fa fa-comment-dots"></i> หมายเหตุ</label>
                            <textarea name="remark" class="form-control input-custom" rows="3" placeholder="ระบุเพิ่มเติม (ถ้ามี)..."></textarea>
                        </div>

                        <div class="col-12 form-group">
                            <label class="form-label-custom"><i class="fa fa-camera"></i> แนบรูปหลักฐาน (หลายรูปได้)</label>
                            <div class="custom-file mb-2">
                                <input type="file" name="check_images[]" id="check_images" class="custom-file-input" accept="image/*" multiple onchange="previewMultipleImages(this)">
                                <label class="custom-file-label input-custom" for="check_images" style="overflow: hidden;">อัปโหลดรูปภาพ...</label>
                            </div>

                            <div id="multiple-image-preview" class="d-flex flex-wrap mt-3"></div>
                        </div>
                    </div>

                    <div class="row mt-4">
                        <div class="col-6 pr-2">
                            <a href="check_fire.php?serial=<?= urlencode($serial) ?>" class="btn btn-cancel btn-action w-100 text-center" style="display: inline-block; text-decoration: none;">ยกเลิก</a>
                        </div>
                        <div class="col-6 pl-2">
                            <button type="submit" class="btn btn-save btn-action w-100">บันทึกข้อมูล</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>
        // ==========================================
        // 🚀 จัดการการแสดงรูปภาพและลบรูปภาพ
        // ==========================================
        let selectedFilesTransfer = new DataTransfer();

        window.previewMultipleImages = function(input) {
            selectedFilesTransfer = new DataTransfer(); // เคลียร์ของเก่าเวลาเปิดหน้าเลือกไฟล์ใหม่
            if (input.files && input.files.length > 0) {
                Array.from(input.files).forEach(file => {
                    selectedFilesTransfer.items.add(file);
                });
            }
            renderNewImagesPreview('check_images');
        }

        window.removeNewImage = function(index, inputId) {
            const input = document.getElementById(inputId);
            const newTransfer = new DataTransfer();

            // นำไฟล์ทั้งหมดที่ไม่ตรงกับ index ที่ลบ ใส่กลับเข้าไปใน DataTransfer ใหม่
            Array.from(selectedFilesTransfer.files).forEach((file, i) => {
                if (i !== index) newTransfer.items.add(file);
            });

            selectedFilesTransfer = newTransfer;
            input.files = selectedFilesTransfer.files; // อัปเดตใน Input จริงของฟอร์ม
            renderNewImagesPreview(inputId); // โหลดหน้าตาใหม่
        }

        function renderNewImagesPreview(inputId) {
            const input = document.getElementById(inputId);
            const container = document.getElementById('multiple-image-preview');
            container.innerHTML = '';

            let fileNames = [];
            Array.from(selectedFilesTransfer.files).forEach((file, index) => {
                fileNames.push(file.name);
                const reader = new FileReader();
                reader.onload = e => {
                    // วาดกล่องรูปภาพพร้อมปุ่มกากบาทสีแดง
                    container.innerHTML += `
                        <div class="position-relative d-inline-block" style="margin: 0 10px 10px 0; transition: 0.3s;">
                            <img src="${e.target.result}" style="width: 75px; height: 75px; object-fit: cover; border-radius: 12px; border: 2px solid #7571f9; box-shadow: 0 4px 10px rgba(117, 113, 249, 0.15);">
                            <span class="btn-remove-img" onclick="removeNewImage(${index}, '${inputId}')" title="ลบรูปนี้">
                                <i class="fa fa-times"></i>
                            </span>
                        </div>
                    `;
                }
                reader.readAsDataURL(file);
            });

            // อัปเดตชื่อจำนวนไฟล์ที่กล่องเลือกไฟล์
            if (fileNames.length > 0) {
                $(input).next('.custom-file-label').html(fileNames.length > 1 ? `เลือกแล้ว ${fileNames.length} รูป` : fileNames[0]);
            } else {
                $(input).next('.custom-file-label').html('อัปโหลดรูปภาพ...');
            }
        }

        // ==========================================
        // 🚀 จัดการการ Submit Form แบบเบื้องหลัง
        // ==========================================
        document.getElementById('inspectionForm').addEventListener('submit', function(e) {
            e.preventDefault();

            Swal.fire({
                title: 'กำลังบันทึกข้อมูล...',
                text: 'กรุณารอสักครู่',
                allowOutsideClick: false,
                didOpen: () => {
                    Swal.showLoading();
                }
            });

            const formData = new FormData(this);
            formData.append('save_check', '1');

            fetch('../actions/fire_check_db.php', {
                    method: 'POST',
                    body: formData
                })
                .then(() => {
                    Swal.fire({
                        icon: 'success',
                        title: 'บันทึกข้อมูลสำเร็จ!',
                        showConfirmButton: false,
                        timer: 1500
                    }).then(() => {
                        window.location.href = 'check_fire.php?serial=<?= urlencode($serial) ?>';
                    });
                })
                .catch(error => {
                    console.error('Error:', error);
                    Swal.fire('เกิดข้อผิดพลาด', 'ไม่สามารถบันทึกข้อมูลได้ กรุณาลองใหม่', 'error');
                });
        });
    </script>
</body>

</html>