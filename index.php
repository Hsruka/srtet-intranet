<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');
include('header.php');
include('sidebar.php');

// ฟังก์ชันแปลงข้อความ URL เป็นลิงก์
function linkify($text)
{
    return preg_replace('/(https?:\/\/[^\s]+)/', '<a href="$1" target="_blank" style="color: #7571f9; text-decoration: underline; font-weight: bold;">$1</a>', $text);
}

// 1. ดึง Banner ที่ Active
$banners_res = $mysqli->query("SELECT * FROM banners WHERE banner_type = 'image' AND is_active = 1 ORDER BY sort_order ASC, id DESC");
$images = [];
if ($banners_res) {
    while ($row = $banners_res->fetch_assoc()) {
        $images[] = $row;
    }
}

// 2. ดึง Banner ทั้งหมดสำหรับ Admin
$all_banners_res = $mysqli->query("SELECT * FROM banners ORDER BY sort_order ASC, id DESC");
$all_banners = [];
if ($all_banners_res) {
    while ($row = $all_banners_res->fetch_assoc()) {
        $all_banners[] = $row;
    }
}

// 3. ดึงประกาศเร่งด่วน
$ann_res = $mysqli->query("SELECT * FROM announcements ORDER BY id DESC");
$announcements = [];
if ($ann_res) {
    while ($row = $ann_res->fetch_assoc()) {
        $announcements[] = $row;
    }
}
?>

<style>
    /* Global Page Style */
    .content-body {
        background: #f8f9fd !important;
        padding-top: 15px !important;
    }

    /* Carousel & Image Container */
    .compact-container {
        aspect-ratio: 16 / 9;
        width: 100%;
        overflow: hidden;
        border-radius: 25px;
        position: relative;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.08);
        background: #fff;
    }

    .carousel-item img {
        width: 100%;
        height: 100%;
        object-fit: cover;
    }

    /* Urgent Section */
    .urgent-section {
        background: #ffffff;
        height: 100%;
        border-radius: 25px;
        padding: 20px 25px;
        display: flex;
        flex-direction: column;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
        border: 1px solid rgba(0, 0, 0, 0.02);
        max-height: 270px;
    }

    .urgent-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 15px;
    }

    .urgent-title {
        font-weight: 800;
        font-size: 1.3rem;
        color: #ff5e5e;
    }

    .urgent-title i {
        animation: blink 1.5s infinite;
    }

    @keyframes blink {

        0%,
        100% {
            opacity: 1;
        }

        50% {
            opacity: 0.3;
        }
    }

    /* ระบบ Hybrid Scroll (เลื่อนเองได้ + วิ่งเองได้) */
    .urgent-scroll-area {
        flex: 1;
        overflow-y: auto;
        position: relative;
        scroll-behavior: smooth;
        -webkit-overflow-scrolling: touch;
    }

    .urgent-scroll-area::-webkit-scrollbar {
        width: 0px;
        background: transparent;
    }

    #scrollContent {
        position: relative;
        width: 100%;
    }


    /* Announcement Items แบบ Compact */
    .urgent-item {
        background: #fcfdfe;
        border-radius: 15px;
        padding: 12px 18px;
        margin-bottom: 10px;
        border-left: 5px solid #ff5e5e;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        transition: all 0.3s;
        min-height: 70px;
        display: flex;
        flex-direction: column;
        justify-content: center;
    }

    .urgent-item:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        background: #fff;
    }

    .item-text {
        font-size: 0.95rem;
        line-height: 1.5;
        color: #444;
    }

    /* Admin UI Buttons & Action Bar */
    .btn-circle-action {
        width: 28px;
        height: 28px;
        border-radius: 50%;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: none;
        transition: 0.2s;
        font-size: 11px;
        margin-left: 5px;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
    }

    .btn-edit-ann {
        background: #eef2ff;
        color: #7571f9;
    }

    .btn-delete-ann {
        background: #fff1f1;
        color: #ff5e5e;
    }

    .dashboard-top-row {
        display: flex;
        align-items: stretch;
    }

    .calendar-card {
        border-radius: 25px;
        border: none;
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.05);
        background: #fff;
        margin-top: 20px;
    }

    /* Modern SweetAlert */
    .swal-custom-container {
        padding: 10px 5px;
        text-align: left !important;
    }

    .swal-custom-input {
        border-radius: 12px !important;
        border: 1.5px solid #eee !important;
        padding: 12px !important;
        font-family: 'Sarabun', sans-serif !important;
        width: 100% !important;
    }

    .swal-form-label {
        font-weight: 700;
        font-size: 0.9rem;
        color: #666;
        margin-bottom: 8px;
        display: block;
    }

    /* =========================================
       Modern FullCalendar UI Customization 
       ========================================= */
    #calendar {
        font-family: 'Kanit', 'Sarabun', sans-serif;
        color: #334155;
    }
    
    /* ปรับเส้นขอบตารางให้ดูนุ่มนวลขึ้น */
    .fc-theme-standard td, .fc-theme-standard th, .fc-theme-standard .fc-scrollgrid {
        border-color: #f1f5f9 !important; 
    }
    
    /* หัวข้อปฏิทิน (เดือน/ปี) */
    .fc .fc-toolbar-title {
        font-size: 1.5rem !important;
        font-weight: 800 !important;
        color: #1e293b;
        letter-spacing: 0.5px;
    }
    
    /* ปรับแต่งปุ่มควบคุม (เดือนก่อนหน้า, ถัดไป, Today) */
    .fc .fc-button-primary {
        background-color: #f8fafc !important;
        border: 1px solid #e2e8f0 !important;
        color: #64748b !important;
        border-radius: 12px !important;
        font-weight: 600 !important;
        text-transform: capitalize !important;
        transition: all 0.2s ease !important;
        box-shadow: none !important;
        padding: 8px 16px !important;
    }
    
    .fc .fc-button-primary:hover {
        background-color: #e2e8f0 !important;
        color: #1e293b !important;
    }
    
    /* เมื่อปุ่มถูกกดใช้งาน (Active) */
    .fc .fc-button-primary:not(:disabled):active,
    .fc .fc-button-primary:not(:disabled).fc-button-active {
        background-color: #7571f9 !important; /* สีม่วงหลักของเว็บ */
        color: #fff !important;
        border-color: #7571f9 !important;
        box-shadow: 0 4px 12px rgba(117, 113, 249, 0.3) !important;
    }
    
    /* แถบหัวตาราง (จันทร์ - อาทิตย์) */
    .fc-col-header-cell {
        background-color: #f8fafc;
        padding: 12px 0 !important;
    }
    .fc-col-header-cell-cushion {
        font-weight: 700 !important;
        color: #64748b !important;
        text-decoration: none !important;
    }
    
    /* ไฮไลท์วันที่ปัจจุบัน (Today) */
    .fc .fc-daygrid-day.fc-day-today {
        background-color: #f0fdf4 !important; /* สีเขียวอ่อนสุดๆ */
    }
    .fc .fc-daygrid-day.fc-day-today .fc-daygrid-day-number {
        background-color: #22c55e;
        color: #fff;
        border-radius: 50%;
        width: 30px;
        height: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: bold;
        margin: 5px;
    }
    
    /* ตัวเลขวันที่ปกติ */
    .fc-daygrid-day-number {
        color: #475569;
        font-weight: 600;
        text-decoration: none !important;
        padding: 8px !important;
    }
    
    /* ปรับแต่งแท็ก Event (กิจกรรม) ให้เป็นแคปซูลโค้งมน */
    .fc-event {
        border-radius: 8px !important;
        border: none !important;
        padding: 4px 8px !important;
        font-size: 0.8rem !important;
        font-weight: 600 !important;
        box-shadow: 0 2px 4px rgba(0,0,0,0.05) !important;
        cursor: pointer !important;
        transition: transform 0.2s !important;
        margin-bottom: 3px !important;
    }
    .fc-event:hover {
        transform: translateY(-2px) !important;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1) !important;
    }
    
    /* สีพื้นฐานของกิจกรรม (ถ้าไม่ได้ตั้งสีเฉพาะไว้) */
    .fc-h-event {
        background-color: #eff6ff !important;
        color: #2563eb !important;
        border-left: 4px solid #3b82f6 !important;
    }
    .fc-daygrid-block-event .fc-event-main {
        color: #2563eb !important;
    }
</style>

<div class="content-body">
    <div class="container-fluid mt-4">
        <div class="row dashboard-top-row mb-4">
            <div class="col-lg-6 mb-4 mb-lg-0">
                <div class="compact-container h-100">
                    <?php if ($can_manage): ?>
                        <button class="btn btn-dark btn-sm shadow-sm" style="position:absolute; top:20px; right:20px; z-index:100; border-radius:12px;" onclick="manageBannerImages()"><i class="fa fa-images mr-1"></i> จัดการรูป</button>
                    <?php endif; ?>
                    <div id="bannerCarousel" class="carousel slide h-100" data-ride="carousel">
                        <div class="carousel-inner h-100">
                            <?php if (empty($images)): ?>
                                <div class="carousel-item active h-100"><img src="images/banner/01.jpg" class="d-block w-100"></div>
                                <?php else: foreach ($images as $idx => $img): ?>
                                    <div class="carousel-item <?= $idx == 0 ? 'active' : '' ?> h-100"><img src="<?= $img['file_path'] ?>" class="d-block w-100"></div>
                            <?php endforeach;
                            endif; ?>
                        </div>
                        <a class="carousel-control-prev" href="#bannerCarousel" data-slide="prev"><span class="carousel-control-prev-icon"></span></a>
                        <a class="carousel-control-next" href="#bannerCarousel" data-slide="next"><span class="carousel-control-next-icon"></span></a>
                    </div>
                </div>
            </div>

            <div class="col-lg-6">
                <div class="urgent-section">
                    <div class="urgent-header border-bottom pb-2 mb-3">
                        <div class="urgent-title"><i class="fa fa-bullhorn mr-2"></i>ประกาศเร่งด่วน</div>
                        <?php if ($can_manage): ?>
                            <button class="btn btn-danger btn-sm px-3 shadow-sm" style="border-radius: 50px; font-weight: 700;" onclick="addAnnouncement()"><i class="fa fa-plus-circle mr-1"></i> เพิ่ม</button>
                        <?php endif; ?>
                    </div>

                    <div class="urgent-scroll-area" id="announcementBox">
                        <div id="scrollContent">
                            <div id="actualContent">
                                <?php if (empty($announcements)): ?>
                                    <div class="text-center mt-5 text-muted small">
                                        <p>ไม่มีประกาศในขณะนี้</p>
                                    </div>
                                    <?php else: foreach ($announcements as $ann): ?>
                                        <div class="urgent-item">
                                            <div class="item-text"><?= linkify(htmlspecialchars($ann['content'])) ?></div>
                                            <div class="d-flex justify-content-between align-items-center mt-1">
                                                <div>
                                                    <?php if (!empty($ann['file_attachment'])): ?>
                                                        <a href="uploads/<?= $ann['file_attachment'] ?>" class="attachment-badge py-1 px-2 shadow-sm" style="font-size: 10px;" target="_blank"><i class="fa fa-file-pdf text-danger"></i> ไฟล์แนบ</a>
                                                    <?php endif; ?>
                                                </div>
                                                <?php if ($can_manage): ?>
                                                    <div class="admin-controls border-0 pt-0 mt-0">
                                                        <button class="btn-circle-action btn-edit-ann" onclick="editAnnouncement(<?= $ann['id'] ?>, '<?= addslashes($ann['content']) ?>')"><i class="fa fa-pen"></i></button>
                                                        <button class="btn-circle-action btn-delete-ann" onclick="deleteAnnouncement(<?= $ann['id'] ?>)"><i class="fa fa-trash"></i></button>
                                                    </div>
                                                <?php endif; ?>
                                            </div>
                                        </div>
                                <?php endforeach;
                                endif; ?>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        <div class="col-12">
            <div class="card calendar-card">
                <div class="card-body p-4">
                    <div class="d-flex justify-content-between align-items-center mb-4 border-bottom pb-3">
                        <h4 class="card-title text-primary m-0 font-weight-bold"><i class="fa fa-calendar-alt mr-2"></i> ปฏิทินกิจกรรม SRTET</h4>
                        <?php if ($can_manage): ?>
                            <button class="btn btn-success shadow-sm px-4" style="border-radius: 50px; font-weight: 600;" onclick="addNewEvent()">
                                <i class="fa fa-plus-circle mr-2"></i> เพิ่มกิจกรรม
                            </button>
                        <?php endif; ?>
                    </div>
                    <div id='calendar'></div>
                </div>
            </div>
        </div>
    </div>
</div>
</div>

<link href='https://cdn.jsdelivr.net/npm/fullcalendar@5.11.3/main.min.css' rel='stylesheet' />
<script src='https://cdn.jsdelivr.net/npm/fullcalendar@5.11.3/main.min.js'></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
    // --- ส่วนจัดการ Auto Scroll แบบ Reset เมื่อสุดทาง ---
    document.addEventListener('DOMContentLoaded', () => {
        const box = document.getElementById('announcementBox');
        let isInteracting = false;
        let scrollTimer;
        const scrollSpeed = 1; // ความเร็ว (พิกเซลต่อรอบ)

        function startAuto() {
            if (scrollTimer) clearInterval(scrollTimer);
            scrollTimer = setInterval(() => {
                if (!isInteracting) {
                    let maxScroll = box.scrollHeight - box.clientHeight;
                    if (box.scrollTop >= maxScroll - 1) {
                        isInteracting = true; // หยุดชั่วคราวขณะเด้งกลับ
                        setTimeout(() => {
                            box.scrollTo({
                                top: 0,
                                behavior: 'smooth'
                            }); // เด้งกลับบนสุดแบบนุ่มนวล
                            setTimeout(() => {
                                isInteracting = false;
                            }, 800);
                        }, 2000); // รออ่านบรรทัดสุดท้าย 2.0 วินาที
                    } else {
                        box.scrollTop += scrollSpeed;
                    }
                }
            }, 40);
        }

        box.addEventListener('mouseenter', () => isInteracting = true);
        box.addEventListener('mouseleave', () => {
            setTimeout(() => isInteracting = false, 3000);
        });
        box.addEventListener('touchstart', () => isInteracting = true);
        box.addEventListener('touchend', () => {
            setTimeout(() => isInteracting = false, 3000);
        });

        if (box.scrollHeight > box.clientHeight) {
            startAuto();
        }
    });

    // --- ฟังก์ชัน FullCalendar ---
    document.addEventListener('DOMContentLoaded', () => {
        const itemCount = scrollBox.getElementsByClassName('urgent-item').length;
        // ถ้ามีมากกว่า 3 เรื่อง ให้เริ่มวิ่งอัตโนมัติ
        if (itemCount > 3) {
            startAutoScroll();
        }
    });

    // --- ฟังก์ชันจัดการประกาศและปฏิทินอื่นๆ ---
    async function addAnnouncement() {
        const {
            value: formValues
        } = await Swal.fire({
            title: 'ประกาศเรื่องใหม่',
            html: `<div class="swal2-input-group p-2">
                <textarea id="swal-ann-content" class="form-control" style="border-radius:10px; height:100px;" placeholder="พิมพ์ประกาศของคุณ..."></textarea>
                <input type="file" id="swal-ann-file" class="form-control-file mt-3">
               </div>`,
            showCancelButton: true,
            confirmButtonText: 'ลงประกาศ',
            preConfirm: () => {
                const content = document.getElementById('swal-ann-content').value;
                if (!content) {
                    Swal.showValidationMessage('กรุณากรอกข้อความ');
                    return false;
                }
                return {
                    content,
                    file: document.getElementById('swal-ann-file').files[0]
                };
            }
        });
        if (formValues) {
            const fd = new FormData();
            fd.append('content', formValues.content);
            if (formValues.file) fd.append('file', formValues.file);
            fd.append('action', 'add_new');
            fetch('actions/announcement_db.php', {
                method: 'POST',
                body: fd
            }).then(() => location.reload());
        }
    }

    async function editAnnouncement(id, content) {
        const {
            value: formValues
        } = await Swal.fire({
            title: 'แก้ไขประกาศ',
            html: `<textarea id="edit-ann-content" class="form-control" style="border-radius:10px; height:100px;">${content}</textarea>
               <input type="file" id="edit-ann-file" class="form-control-file mt-3">`,
            showCancelButton: true,
            preConfirm: () => {
                const c = document.getElementById('edit-ann-content').value;
                if (!c) {
                    Swal.showValidationMessage('กรุณากรอกข้อความ');
                    return false;
                }
                return {
                    content: c,
                    file: document.getElementById('edit-ann-file').files[0]
                };
            }
        });
        if (formValues) {
            const fd = new FormData();
            fd.append('id', id);
            fd.append('content', formValues.content);
            if (formValues.file) fd.append('file', formValues.file);
            fd.append('action', 'update_item');
            fetch('actions/announcement_db.php', {
                method: 'POST',
                body: fd
            }).then(() => location.reload());
        }
    }

    function deleteAnnouncement(id) {
        Swal.fire({
            title: 'ลบประกาศ?',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#dc3545'
        }).then((r) => {
            if (r.isConfirmed) {
                const fd = new FormData();
                fd.append('id', id);
                fd.append('action', 'delete_item');
                fetch('actions/announcement_db.php', {
                    method: 'POST',
                    body: fd
                }).then(() => location.reload());
            }
        });
    }

    // --- ปฏิทิน (FullCalendar) ---
    let calendar;
    const canManageJS = <?= json_encode($can_manage); ?>;
    document.addEventListener('DOMContentLoaded', function() {
        var calendarEl = document.getElementById('calendar');
        calendar = new FullCalendar.Calendar(calendarEl, {
            initialView: 'dayGridMonth',
            locale: 'th',
            selectable: canManageJS,
            editable: canManageJS,
            displayEventTime: true,
            eventTimeFormat: {
                hour: '2-digit',
                minute: '2-digit',
                hour12: false
            },
            headerToolbar: {
                left: 'prev,next today',
                center: 'title',
                right: 'dayGridMonth,listMonth'
            },
            events: 'actions/calendar_db.php?action=fetch',
            select: function(arg) {
                if (!canManageJS) return;
                openAddModal(arg.startStr.split('T')[0], arg.endStr.split('T')[0]);
                calendar.unselect();
            },
            eventClick: function(info) {
                if (info.event.extendedProps.type === 'holiday') {
                    Swal.fire({
                        title: info.event.title,
                        text: 'วันหยุดประจำปี',
                        icon: 'info'
                    });
                    return;
                }
                if (!canManageJS) return;
                handleEventEdit(info);
            },
            eventDrop: function(info) {
                if (!canManageJS) {
                    info.revert();
                    return;
                }
                const fd = new FormData();
                fd.append('id', info.event.id.replace('cal_', ''));
                fd.append('start', info.event.startStr);
                fd.append('end', info.event.endStr || info.event.startStr);
                fd.append('action', 'update_date');
                fetch('actions/calendar_db.php', {
                    method: 'POST',
                    body: fd
                });
            }
        });
        calendar.render();
    });

    function validateDateTime(start, end) {
        if (new Date(end) <= new Date(start)) {
            Swal.showValidationMessage('เวลาสิ้นสุดต้องมาหลังเวลาเริ่มต้น');
            return false;
        }
        return true;
    }

    async function addNewEvent() {
        const today = new Date().toISOString().split('T')[0];
        openAddModal(today, today);
    }
    async function openAddModal(startDate, endDate) {
        const {
            value: v
        } = await Swal.fire({
            title: 'สร้างกิจกรรมใหม่',
            html: generateModalHTML('', startDate, '09:00', endDate, '10:00', 'swal'),
            focusConfirm: false,
            showCancelButton: true,
            confirmButtonText: 'ตกลง',
            cancelButtonText: 'ยกเลิก',
            confirmButtonColor: '#28a745', // สีเขียว OK
            cancelButtonColor: '#6c757d', // สีเทา Cancel
            customClass: {
                confirmButton: 'px-4 py-2 rounded-lg',
                cancelButton: 'px-4 py-2 rounded-lg'
            },
            preConfirm: () => getModalData('swal')
        });
        if (v) {
            const fd = new FormData();
            Object.keys(v).forEach(k => fd.append(k, v[k]));
            fd.append('action', 'add');
            fetch('actions/calendar_db.php', {
                method: 'POST',
                body: fd
            }).then(res => res.json()).then(data => {
                if (data.status === 'success') calendar.refetchEvents();
            });
        }
    }

    function handleEventEdit(info) {
        const s = info.event.startStr.split('T'),
            e = (info.event.endStr || info.event.startStr).split('T');
        Swal.fire({
            title: 'จัดการกิจกรรม',
            html: generateModalHTML(info.event.title, s[0], s[1].substring(0, 5), e[0], (e[1] ? e[1].substring(0, 5) : '10:00'), 'edit'),
            showDenyButton: true,
            showCancelButton: true,
            confirmButtonText: 'บันทึก',
            denyButtonText: 'ลบ',
            preConfirm: () => getModalData('edit')
        }).then((r) => {
            const fd = new FormData();
            fd.append('id', info.event.id.replace('cal_', ''));
            if (r.isConfirmed) {
                Object.keys(r.value).forEach(k => fd.append(k, r.value[k]));
                fd.append('action', 'update_full');
                fetch('actions/calendar_db.php', {
                    method: 'POST',
                    body: fd
                }).then(() => calendar.refetchEvents());
            } else if (r.isDenied) {
                fd.append('action', 'delete');
                fetch('actions/calendar_db.php', {
                    method: 'POST',
                    body: fd
                }).then(() => info.event.remove());
            }
        });
    }

    function generateModalHTML(t, sd, st, ed, et, p) {
        return `
    <div class="swal-custom-container">
        <div class="form-group mb-3 text-left">
            <label class="swal-form-label"><i class="fa fa-tag mr-2 text-primary"></i>ชื่อกิจกรรม</label>
            <input id="${p}-title" class="swal-custom-input" placeholder="ระบุชื่อกิจกรรมของคุณ..." value="${t}" 
                   style="border-radius: 12px; border: 1.5px solid #eee; padding: 12px; width: 100%;">
        </div>

        <div class="row">
            <div class="col-6 pr-2 text-left">
                <label class="swal-form-label"><i class="fa fa-calendar-alt mr-2 text-success"></i>วันที่เริ่ม</label>
                <input type="date" id="${p}-sd" class="swal-custom-input" value="${sd}" style="border-radius: 12px; width: 100%;">
            </div>
            <div class="col-6 pl-2 text-left">
                <label class="swal-form-label"><i class="fa fa-clock mr-2 text-success"></i>เวลา</label>
                <input type="time" id="${p}-st" class="swal-custom-input" value="${st}" style="border-radius: 12px; width: 100%;">
            </div>
        </div>
        
        <div class="row">
            <div class="col-6 pr-2 text-left">
                <label class="swal-form-label"><i class="fa fa-calendar-check mr-2"></i>สิ้นสุดวันที่</label>
                <input type="date" id="${p}-ed" class="swal-custom-input" value="${ed}">
            </div>
            <div class="col-6 pl-2 text-left">
                <label class="swal-form-label"><i class="fa fa-clock mr-2"></i>เวลา</label>
                <input type="time" id="${p}-et" class="swal-custom-input" value="${et}">
            </div>
        </div>
    </div>`;
    }

    function getModalData(p) {
        const t = document.getElementById(`${p}-title`).value,
            sd = document.getElementById(`${p}-sd`).value,
            st = document.getElementById(`${p}-st`).value;
        if (!t) {
            Swal.showValidationMessage('กรุณากรอกชื่อกิจกรรม');
            return false;
        }
        return {
            title: t,
            start: sd + ' ' + st + ':00',
            end: sd + ' ' + st + ':00'
        };
    }

    async function manageBannerImages() {
        let listHtml = `
    <style>
        .banner-modal-wrapper {
            max-height: 480px;
            overflow-y: auto;
            overflow-x: hidden; /* ปิด Scroll แนวนอนที่ทำให้ UI พัง */
            padding-right: 10px;
        }
        /* แต่ง Scrollbar ให้สวยงาม */
        .banner-modal-wrapper::-webkit-scrollbar { width: 6px; }
        .banner-modal-wrapper::-webkit-scrollbar-thumb { background-color: #cbd5e1; border-radius: 10px; }
        
        .banner-item-card {
            background: #fff;
            border-radius: 16px;
            padding: 12px;
            margin-bottom: 12px;
            border: 1px solid #f1f5f9;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
            display: flex;
            align-items: center;
            justify-content: space-between; /* กระจายซ้ายขวา */
            transition: all 0.2s;
            position: relative;
        }
        .banner-item-card:hover {
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            border-color: #e2e8f0;
        }
        
        .banner-preview-img {
            width: 140px;
            height: 78px; /* อัตราส่วน 16:9 */
            border-radius: 12px;
            object-fit: cover;
            border: 2px solid #f8fafc;
        }
        
        .banner-controls {
            display: flex;
            align-items: center;
            gap: 15px; /* ระยะห่างระหว่างปุ่มต่างๆ */
        }
        
        .sort-order-box {
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .sort-label {
            font-size: 11px;
            font-weight: 700;
            color: #94a3b8;
            text-transform: uppercase;
            margin-bottom: 4px;
            letter-spacing: 0.5px;
        }
        .sort-input {
            width: 60px !important;
            text-align: center;
            border-radius: 10px !important;
            border: 1.5px solid #e2e8f0;
            padding: 5px !important;
            font-weight: 700;
            color: #334155;
            transition: 0.3s;
        }
        .sort-input:focus { border-color: #764ba2; box-shadow: none; outline: none; }
        
        .delete-btn-circle {
            width: 35px;
            height: 35px;
            border-radius: 10px;
            background: #fef2f2;
            color: #ef4444;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: 0.2s;
        }
        .delete-btn-circle:hover { background: #ef4444; color: #fff; transform: scale(1.05); }

        /* Custom Modern Switch */
        .modern-switch-wrap { display: flex; flex-direction: column; align-items: center; }
        .modern-switch { position: relative; display: inline-block; width: 44px; height: 24px; }
        .modern-switch input { opacity: 0; width: 0; height: 0; }
        .slider-round { position: absolute; cursor: pointer; top: 0; left: 0; right: 0; bottom: 0; background-color: #cbd5e1; transition: .3s; border-radius: 34px; }
        .slider-round:before { position: absolute; content: ""; height: 18px; width: 18px; left: 3px; bottom: 3px; background-color: white; transition: .3s; border-radius: 50%; box-shadow: 0 2px 4px rgba(0,0,0,0.2); }
        input:checked + .slider-round { background-color: #22c55e; }
        input:checked + .slider-round:before { transform: translateX(20px); }
    </style>
    
    <div class="banner-modal-wrapper">`;

        <?php foreach ($all_banners as $b): ?>
            listHtml += `
        <div class="banner-item-card">
            <img src="<?= htmlspecialchars($b['file_path']) ?>" class="banner-preview-img">
            
            <div class="banner-controls">
                <div class="sort-order-box">
                    <span class="sort-label">ลำดับ</span>
                    <input type="number" class="form-control sort-input" value="<?= $b['sort_order'] ?>" onchange="updateSortOrder(<?= $b['id'] ?>, this.value)">
                </div>
                
                <div class="modern-switch-wrap">
                    <span class="sort-label">แสดงผล</span>
                    <label class="modern-switch">
                        <input type="checkbox" <?= $b['is_active'] ? 'checked' : '' ?> onchange="toggleBanner(<?= $b['id'] ?>, this.checked)">
                        <span class="slider-round"></span>
                    </label>
                </div>
                
                <div class="delete-btn-circle" onclick="deleteBannerConfirm(<?= $b['id'] ?>)" title="ลบแบนเนอร์">
                    <i class="fa fa-trash"></i>
                </div>
            </div>
        </div>`;
        <?php endforeach; ?>

        listHtml += `</div>
    
    <div class="mt-4 pt-3 border-top d-flex justify-content-between align-items-center">
        <!-- ปุ่มเพิ่มรูปใหม่ -->
        <button class="btn btn-outline-primary shadow-sm" style="border-radius: 12px; font-weight:600; padding: 10px 20px;" onclick="document.getElementById('uploadBannerFile').click()">
            <i class="fa fa-cloud-upload-alt mr-2"></i> อัปโหลดแบนเนอร์
        </button>
        <input type="file" id="uploadBannerFile" style="display:none;" accept="image/*" onchange="uploadNewBanner(this)">
        
        <button class="btn text-white shadow-sm" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 12px; font-weight:600; padding: 10px 25px;" onclick="location.reload()">
            <i class="fa fa-check mr-2"></i> ปิดและรีเฟรช
        </button>
    </div>`;

        Swal.fire({
            title: '<h3 style="font-weight:800; color:#1e293b; margin-bottom: 0;"><i class="fa fa-images text-primary mr-2"></i> จัดการแบนเนอร์</h3>',
            html: listHtml,
            showConfirmButton: false,
            width: '700px',
            customClass: {
                popup: 'rounded-lg'
            }
        });
    }

    // --- ฟังก์ชันช่วยเหลือ (ลบแบบมีการยืนยัน) ---
    function deleteBannerConfirm(id) {
        Swal.fire({
            title: 'ยืนยันการลบ?',
            text: "คุณต้องการลบแบนเนอร์นี้ใช่หรือไม่?",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#ef4444',
            confirmButtonText: 'ลบแบนเนอร์'
        }).then((result) => {
            if (result.isConfirmed) {
                const fd = new FormData();
                fd.append('id', id);
                fd.append('action', 'delete');
                fetch('actions/banner_db.php', {
                        method: 'POST',
                        body: fd
                    })
                    .then(() => manageBannerImages()); // รีเฟรช Popup ทันที
            }
        });
    }

    // --- ฟังก์ชันอัปโหลดรูปแบบรวดเร็วผ่านหน้าต่างเดียวกัน ---
    function uploadNewBanner(input) {
        if (input.files && input.files[0]) {
            Swal.fire({
                title: 'กำลังอัปโหลด...',
                allowOutsideClick: false,
                didOpen: () => {
                    Swal.showLoading();
                }
            });

            const fd = new FormData();
            fd.append('file', input.files[0]);
            fd.append('action', 'add');

            fetch('actions/banner_db.php', {
                    method: 'POST',
                    body: fd
                })
                .then(res => res.json())
                .then(data => {
                    if (data.status === 'success') {
                        location.reload(); // สำเร็จแล้วรีเฟรชหน้าเพื่อแสดงรูปใหม่
                    } else {
                        Swal.fire('Error', 'ไม่สามารถอัปโหลดได้', 'error');
                    }
                });
        }
    }

    function toggleBanner(id, isChecked) {
        const fd = new FormData();
        fd.append('id', id);
        fd.append('status', isChecked ? 1 : 0);
        fd.append('action', 'toggle_status');
        fetch('actions/banner_db.php', {
            method: 'POST',
            body: fd
        });
    }

    function updateSortOrder(id, val) {
        const fd = new FormData();
        fd.append('id', id);
        fd.append('sort_order', val);
        fd.append('action', 'update_order');
        fetch('actions/banner_db.php', {
            method: 'POST',
            body: fd
        });
    }

    function deleteBanner(id) {
        fetch('actions/banner_db.php?action=delete&id=' + id).then(() => location.reload());
    }
</script>

<?php include('footer.php'); ?>
<?php include('ini/alerts.php'); ?>