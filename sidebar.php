<?php
$current_page = basename($_SERVER['PHP_SELF']);

function get_menu_status($pages, $type = 'li')
{
    global $current_page;
    $is_active = in_array($current_page, $pages);
    if ($type === 'li') {
        return $is_active ? 'active' : '';
    } else {
        return $is_active ? 'in' : '';
    }
}
?>

<style>
    [data-sidebar-style="mini"] .nk-sidebar .metismenu li:hover>ul {
        top: 0 !important;
        bottom: auto !important;
        transform: none !important;
        display: block !important;
        position: absolute !important;
        left: 100% !important;
        min-width: 200px;
        background: #ffffff !important;
        box-shadow: 4px 4px 15px rgba(0, 0, 0, 0.1) !important;
        padding: 10px 0 !important;
        border: 1px solid #f1f1f1 !important;
    }

    .menu-toggle .nk-sidebar .metismenu li:hover>ul {
        top: 0 !important;
        bottom: auto !important;
        transform: none !important;
    }

    [data-sidebar-style="mini"] .nk-sidebar .metismenu>li:hover>ul li a {
        padding: 10px 20px !important;
        color: #666 !important;
        display: block !important;
        transition: all 0.2s;
    }
</style>

<div class="nk-sidebar">
    <div class="nk-nav-scroll">
        <ul class="metismenu" id="menu">
            <li class="<?= ($current_page == 'index.php') ? 'active' : ''; ?>">
                <a href="index.php"><i class="fa-solid fa-house menu-icon"></i><span class="nav-text">Home</span></a>
            </li>

            <li class="<?= ($current_page == 'staff_search.php') ? 'active' : ''; ?>">
                <a href="staff.php"><i class="fa-solid fa-magnifying-glass menu-icon"></i><span class="nav-text">Staff Search</span></a>
            </li>

            <li class="<?= ($current_page == 'video.php') ? 'active' : ''; ?>">
                <a href="video.php"><i class="fa-solid fa-video menu-icon"></i><span class="nav-text">Video</span></a>
            </li>

            <li class="<?= ($current_page == 'holiday.php') ? 'active' : ''; ?>">
                <a href="holiday.php"><i class="fa-solid fa-calendar-days menu-icon"></i><span class="nav-text">วันหยุดประจำปี</span></a>
            </li>

            <li>
                <a href="https://mail/owa/auth/logon.aspx?replaceCurrent=1&url=https%3a%2f%2fmail%2fowa" target="_blank">
                    <i class="fa-solid fa-envelope menu-icon"></i>
                    <span class="nav-text">E-Mail(Red Line)</span>
                </a>
            </li>

            <li>
                <a class="has-arrow" href="javascript:void(0)" aria-expanded="false">
                    <i class="fa-solid fa-newspaper menu-icon"></i><span class="nav-text">ข่าวสารองค์กร</span>
                </a>
                <ul class="collapse">
                    <li><a href="news_pr.php">ข่าวประชาสัมพันธ์</a></li>
                    <li><a href="news_media.php">ข่าวชี้แจงสื่อมวลชน</a></li>
                    <li><a href="news_daily.php">ข่าวตัดรายวัน</a></li>
                </ul>
            </li>

            <?php $manual_pages = ['ess.php', 'cmms.php', 'sap.php', 'po.php', 'dms.php', 'it_manual.php']; ?>
            <li class="<?= get_menu_status($manual_pages); ?>">
                <a class="has-arrow" href="javascript:void(0)" aria-expanded="false">
                    <i class="fa-solid fa-book-open menu-icon"></i><span class="nav-text">Manual</span>
                </a>
                <ul class="collapse <?= (in_array($current_page, $manual_pages)) ? 'in' : ''; ?>">
                    <li class="<?= ($current_page == 'it_manual.php') ? 'active' : ''; ?>"><a href="it_manual.php">คู่มือระบบสารสนเทศ</a></li>
                    <li class="<?= ($current_page == 'ess.php') ? 'active' : ''; ?>"><a href="ess.php">ESS(eUnite) Manual</a></li>
                    <li class="<?= ($current_page == 'cmms.php') ? 'active' : ''; ?>"><a href="cmms.php">CMMS(CIMCO) Manual</a></li>
                    <li class="<?= ($current_page == 'sap.php') ? 'active' : ''; ?>"><a href="sap.php">Budget&PR Manual</a></li>
                    <li class="<?= ($current_page == 'po.php') ? 'active' : ''; ?>"><a href="po.php">PO Manual</a></li>
                    <li class="<?= ($current_page == 'dms.php') ? 'active' : ''; ?>"><a href="dms.php">DMS Manual(RED Line)</a></li>
                </ul>
            </li>

            <li>
                <a class="has-arrow" href="javascript:void(0)" aria-expanded="false">
                    <i class="fa-solid fa-train-subway menu-icon"></i><span class="nav-text">SRTET Portal</span>
                </a>
                <ul class="collapse">
                    <li><a href="https://saraban.srtet.co.th/SRTET_DOC_MAIN/index.php" target="_blank">SRTET-Saraban</a></li>
                    <li><a href="http://e-document/index/" target="_blank">SRTET eDoc(ISO9001)</a></li>
                    <li><a href="http://e-procurement/" target="_blank">SRTET e-Procurement</a></li>
                    <li><a href="http://10.11.102.36/eunite-central/login.do" target="_blank">ระบบ HRM(ESS)</a></li>
                    <li><a href="http://cmms/cmms-net/mainform.wgx" target="_blank">ระบบ CMMS</a></li>
                    <li><a href="http://dms/share/page" target="_blank">ระบบ DMS</a></li>
                    <li><a href="http://sapb1:1124/" target="_blank">ระบบงบประมาณ</a></li>
                </ul>
            </li>

            <li class="<?= ($current_page == 'log.php') ? 'active' : ''; ?>">
                <a href="log.php"><i class="fa-solid fa-history menu-icon"></i><span class="nav-text">Log Update Version</span></a>
            </li>

            <li class="<?= ($current_page == 'srtet-standalone/index.php') ? 'active' : ' '; ?>">
                <a href="srtet-standalone/index.php" target="_blank"><i class="fa-solid fa-graduation-cap menu-icon"></i><span class="nav-text">ระบบฝึกอบรม</span></a>
            </li>

            <li>
                <a class="has-arrow" href="javascript:void(0)" aria-expanded="false">
                    <i class="fa-solid fa-fire-extinguisher menu-icon"></i><span class="nav-text">ถังดับเพลิง</span>
                </a>
                <ul class="collapse">
                    <li class="<?= ($current_page == 'fire_registration.php') ? 'active' : ''; ?>">
                        <a href="fire_registration.php">ขึ้นทะเบียนถังดับเพลิง</a>
                    </li>
                    <li class="<?= ($current_page == 'fire_location.php') ? 'active' : ''; ?>">
                        <a href="fire_location.php">สถานที่ติดตั้งถังดับเพลิง</a>
                    </li>
                    <li class="<?= ($current_page == 'fire_move.php') ? 'active' : ''; ?>">
                        <a href="fire_move.php">ย้ายตำแหน่งถังดับเพลิง</a>
                    </li>
                    <li class="<?= ($current_page == 'fire_check.php') ? 'active' : ''; ?>">
                        <a href="fire_check.php">ตรวจสอบถังดับเพลิง</a>
                    </li>
                    <li class="<?= ($current_page == 'dashboard.php') ? 'active' : ''; ?>">
                        <a href="dashboard.php">Dashboard</a>
                    </li>
                </ul>
            </li>

            <?php if (isset($_SESSION['admin_role']) && $_SESSION['admin_role'] === 'super_admin'): ?>
                <li>
                    <a class="has-arrow" href="javascript:void(0)" aria-expanded="false">
                        <i class="fa-solid fa-user-shield menu-icon"></i><span class="nav-text">Admin Settings</span>
                    </a>
                    <ul class="collapse">
                        <li><a href="admin.php">จัดการสิทธิ์แอดมิน</a></li>
                        <li><a href="viewer.php">สถิติการเข้าใช้งาน</a></li>
                    </ul>
                </li>
            <?php endif; ?>

            <li class="nav-label mt-4 px-4 text-muted small font-weight-bold">Visitor Statistics</li>
            <li class="px-4 py-3">
                <?php
                // ดึงค่ามาแสดงผล (ตอนนี้ฟังก์ชันพร้อมใช้งานแล้ว)
                $side_today = getTodayViews($mysqli);
                $side_month = getMonthViews($mysqli);
                $side_year  = getYearViews($mysqli);
                ?>

                <div class="d-flex align-items-center mb-3">
                    <div class="mr-3 text-center" style="width: 30px; height: 30px; line-height: 30px; border-radius: 8px; background: #f0f2f8;">
                        <i class="fa fa-calendar-day text-primary" style="font-size: 12px;"></i>
                    </div>
                    <div>
                        <small class="text-muted d-block" style="font-size: 10px;">วันนี้</small>
                        <span class="font-weight-bold text-dark" style="font-size: 13px;"><?= $side_today ?></span>
                    </div>
                </div>

                <div class="d-flex align-items-center mb-3">
                    <div class="mr-3 text-center" style="width: 30px; height: 30px; line-height: 30px; border-radius: 8px; background: #e8f9f0;">
                        <i class="fa fa-calendar-alt text-success" style="font-size: 12px;"></i>
                    </div>
                    <div>
                        <small class="text-muted d-block" style="font-size: 10px;">เดือนนี้</small>
                        <span class="font-weight-bold text-dark" style="font-size: 13px;"><?= $side_month ?></span>
                    </div>
                </div>

                <div class="d-flex align-items-center">
                    <div class="mr-3 text-center" style="width: 30px; height: 30px; line-height: 30px; border-radius: 8px; background: #fff8e6;">
                        <i class="fa fa-globe text-warning" style="font-size: 12px;"></i>
                    </div>
                    <div>
                        <small class="text-muted d-block" style="font-size: 10px;">ปีนี้</small>
                        <span class="font-weight-bold text-dark" style="font-size: 13px;"><?= $side_year ?></span>
                    </div>
                </div>
            </li>
        </ul>
    </div>
</div>