<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
$current_page = basename($_SERVER['PHP_SELF']);
?>
<!DOCTYPE html>
<html lang="th">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <title>SRTET - Intranet System</title>
    <link rel="icon" type="image/png" sizes="20x20" href="images/SRTET_icon.png">
    <link href="css/style.css" rel="stylesheet">
    <link href="plugins/toastr/css/toastr.min.css" rel="stylesheet">
    <link href="plugins/tables/css/datatable/dataTables.bootstrap4.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <link href='https://cdn.jsdelivr.net/npm/fullcalendar@5.11.3/main.min.css' rel='stylesheet' />
    <script src='https://cdn.jsdelivr.net/npm/fullcalendar@5.11.3/main.min.js'></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        :root {
            --srtet-purple: #7571f9;
            --soft-shadow: 0 2px 15px rgba(0, 0, 0, 0.05);
        }

        /* --- Header Layout --- */
        .header,
        .nav-header {
            position: fixed !important;
            top: 0;
            background: #fff !important;
            box-shadow: var(--soft-shadow);
            height: 80px;
        }

        .header {
            width: 100%;
            z-index: 1001;
        }

        .nav-header {
            z-index: 1002;
        }

        #main-wrapper {
            padding-top: 80px;
        }

        /* --- Navigation Links --- */
        .header-nav-links {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
            align-items: center;
            height: 100%;
            float: left;
            margin-left: 20px;
        }

        .header-nav-links li {
            padding: 0 4px;
        }

        .header-nav-links li a {
            color: #444 !important;
            font-size: 12px;
            font-weight: 600;
            padding: 6px 10px;
            text-decoration: none;
            transition: 0.3s;
            border-radius: 6px;
            display: flex;
            align-items: center;
        }

        .header-nav-links li a:hover {
            color: var(--srtet-purple) !important;
            background: #f8f9ff;
        }

        /* --- Dropdown System --- */
        .dropdown-menu {
            border: none !important;
            border-radius: 12px !important;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1) !important;
            padding: 10px !important;
        }

        .dropdown-item {
            padding: 8px 15px !important;
            font-size: 13px !important;
            font-weight: 500;
            border-radius: 8px;
        }

        /* --- Multi-level Dropdown --- */
        .dropdown-submenu {
            position: relative;
        }

        .dropdown-submenu>.dropdown-menu {
            top: 0;
            left: 100%;
            margin-top: -6px;
            display: none;
            min-width: 250px;
        }

        .dropdown-submenu:hover>.dropdown-menu {
            display: block;
        }

        /* คาร์เร็ต (ลูกศร) เมนูย่อย */
        .dropdown-item.dropdown-toggle-split::after {
            display: inline-block;
            margin-left: auto;
            vertical-align: middle;
            content: "";
            border-top: 0.3em solid transparent;
            border-bottom: 0.3em solid transparent;
            border-left: 0.3em solid;
            margin-top: 4px;
            /* ปรับระดับให้ตรงตัวอักษร */
        }

        /* --- Social Icons --- */
        .social-link {
            width: 40px;
            height: 40px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background: #f8f9fa;
            transition: 0.3s;
            color: #666 !important;
        }

        .social-link i {
            font-size: 18px;
        }

        .social-link:hover {
            transform: translateY(-3px);
            color: #fff !important;
            background: var(--srtet-purple);
        }

        .pagination {
            gap: 6px;
        }

        .pagination .page-item .page-link {
            border: none;
            background: #fff;
            color: #64748b;
            font-weight: 600;
            border-radius: 12px !important;
            padding: 10px 16px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.04);
            transition: all 0.3s ease;
        }

        .pagination .page-item.active .page-link {
            background: linear-gradient(135deg, #7571f9 0%, #908cfd 100%) !important;
            color: #fff !important;
            box-shadow: 0 8px 15px rgba(117, 113, 249, 0.3);
            transform: translateY(-2px);
        }

        .pagination .page-item:not(.active):not(.disabled) .page-link:hover {
            background: #f0f3ff;
            color: #7571f9;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(117, 113, 249, 0.15);
        }

        .pagination .page-item.disabled .page-link {
            background: #f8fafc;
            color: #cbd5e1;
            box-shadow: none;
            cursor: not-allowed;
        }
    </style>
</head>

<body>
    <div id="main-wrapper">
        <div class="nav-header">
            <div class="brand-logo">
                <a href="index.php">
                    <b class="logo-abbr"><img src="images/SRTET_icon.png" alt=""> </b>
                    <span class="brand-title"><img src="images/SRTET_logo.png" alt="" style="max-height: 35px;"></span>
                </a>
            </div>
        </div>

        <div class="header">
            <div class="header-content clearfix">
                <div class="nav-control">
                    <div class="hamburger">
                        <span class="toggle-icon"><i class="fa-solid fa-bars"></i></span>
                    </div>
                </div>

                <div class="header-left d-none d-lg-block">
                    <ul class="header-nav-links">
                        <li><a href="login.php"><i class="fa-solid fa-user-circle mr-1"></i> LOGIN</a></li>

                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" data-toggle="dropdown">กลุ่มงาน</a>
                            <div class="dropdown-menu shadow border-0">

                                <div class="dropdown-submenu">
                                    <a class="dropdown-item dropdown-toggle-split" href="#">ภายใต้กำกับกรรมการผู้อำนวยการใหญ่</a>
                                    <div class="dropdown-menu">
                                        <a class="dropdown-item" href="iad.php">ฝ่ายตรวจสอบภายใน</a>
                                        <a class="dropdown-item" href="exd.php">ฝ่ายสำนักกรรมการผู้อำนวยการใหญ่</a>
                                        <a class="dropdown-item" href="pcd.php">ฝ่ายวางแผนและกลยุทธ์องค์กร</a>
                                        <a class="dropdown-item" href="sqd.php">ส่วนความปลอดภัยและควบคุมคุณภาพ</a>
                                    </div>
                                </div>

                                <div class="dropdown-submenu">
                                    <a class="dropdown-item dropdown-toggle-split" href="#">กลุ่มสายงานบริหาร</a>
                                    <div class="dropdown-menu">
                                        <a class="dropdown-item" href="hcd.php">ฝ่ายทรัพยากรบุคคลและอำนวยการ</a>
                                        <a class="dropdown-item" href="afd.php">ฝ่ายบัญชีและการเงิน</a>
                                        <a class="dropdown-item" href="cbd.php">ฝ่ายธุรกิจองค์กร</a>
                                        <a class="dropdown-item" href="scm.php">ส่วนจัดซื้อ</a>
                                    </div>
                                </div>

                                <div class="dropdown-submenu">
                                    <a class="dropdown-item dropdown-toggle-split" href="#">กลุ่มสายงานปฏิบัติการ</a>
                                    <div class="dropdown-menu">
                                        <a class="dropdown-item" href="opd.php">ฝ่ายควบคุมการเดินรถ</a>
                                        <a class="dropdown-item" href="sod.php">ฝ่ายปฏิบัติการสถานีรถไฟฟ้า</a>
                                    </div>
                                </div>

                                <div class="dropdown-submenu">
                                    <a class="dropdown-item dropdown-toggle-split" href="#">กลุ่มสายงานวิศวกรรม</a>
                                    <div class="dropdown-menu">
                                        <a class="dropdown-item" href="cid.php">ฝ่ายโครงสร้างพื้นฐาน</a>
                                        <a class="dropdown-item" href="erd.php">ฝ่ายระบบรถไฟฟ้าและระบบอุปกรณ์รถไฟฟ้า</a>
                                        <a class="dropdown-item" href="mcd.php">ส่วนวิศวกรรมซ่อมบำรุง</a>
                                    </div>
                                </div>
                            </div>
                        </li>

                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" data-toggle="dropdown">ประชุม/คฟร</a>
                            <div class="dropdown-menu shadow border-0">
                                <a class="dropdown-item" href="meeting_report.php">รายงานการประชุม</a>
                                <a class="dropdown-item" href="report.php">รายงานสรุปข้อสั่งการ-คฟร</a>
                            </div>
                        </li>

                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" data-toggle="dropdown">เกี่ยวกับ</a>
                            <div class="dropdown-menu shadow border-0">
                                <a class="dropdown-item" href="srtet01.php">วิสัยทัศน์และพันธกิจ</a>
                                <a class="dropdown-item" href="srtet02.php">คณะกรรมการบริษัท</a>
                                <a class="dropdown-item" href="srtet03.php">ผู้บริหารระดับสูง</a>
                                <div class="dropdown-divider"></div>
                                <a class="dropdown-item" href="uploads/misc/ประกาศการกำกับดูแลกิจการที่ดี2568.pdf" target="_blank">การกำกับดูแลกิจการที่ดี</a>
                                <a class="dropdown-item" href="uploads/misc/คู่มือการกำกับดูแลกิจการที่ดี2568.pdf" target="_blank">คู่มือการกำกับดูแลกิจการที่ดี</a>
                            </div>
                        </li>

                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" data-toggle="dropdown" style="color: var(--srtet-purple) !important;">
                                <i class="fa-solid fa-headset mr-1"></i> ติดต่อเรา</a>
                            <div class="dropdown-menu shadow border-0 p-3" style="min-width: 240px;">
                                <a class="dropdown-item px-0 small" href="mailto:its@srtet.co.th"><i class="fa-solid fa-envelope mr-2 text-primary"></i> its@srtet.co.th</a>
                                <a class="dropdown-item px-0 small" href="tel:024815100"><i class="fa-solid fa-phone mr-2 text-primary"></i> 02-481-5100</a>
                            </div>
                        </li>

                        <li><a href="https://www.facebook.com/REDLineSRTET" target="_blank" class="social-link"><i class="fa-brands fa-facebook-f"></i></a></li>
                        <li><a href="https://x.com/redlinesrtet" target="_blank" class="social-link"><i class="fa-brands fa-x-twitter"></i></a></li>
                        <li><a href="https://www.instagram.com/red_line_srtet/" target="_blank" class="social-link"><i class="fa-brands fa-instagram"></i></a></li>
                        <li><a href="https://www.youtube.com/channel/UCR-J-oiCzb1Xk4LRGuH4ZbQ/videos" target="_blank" class="social-link"><i class="fa-brands fa-youtube"></i></a></li>

                        <?php if (isset($_SESSION['staff_id'])): ?>
                            <li class="nav-item dropdown ml-3">
                                <a class="nav-link dropdown-toggle" href="#" data-toggle="dropdown"
                                    style="background: #f8f9ff; border-radius: 50px; padding: 5px 18px !important; border: 1px solid #eee; display: flex; align-items: center;">
                                    <span class="mr-2" style="height: 10px; width: 10px; border-radius: 50%; background: #7571f9; display: inline-block;"></span>
                                    <span class="text-dark" style="font-size: 13px; font-weight: 600;">
                                        <?= htmlspecialchars($_SESSION['admin_name']); ?>
                                        <small class="text-muted ml-1" style="font-size: 10px;">(<?= htmlspecialchars($_SESSION['admin_role']); ?>)</small>
                                    </span>
                                </a>
                                <div class="dropdown-menu dropdown-menu-right shadow-sm" style="min-width: 200px; border-radius: 12px; margin-top: 10px;">
                                    <a class="dropdown-item text-danger" href="logout.php">
                                        <i class="fa-solid fa-right-from-bracket mr-2"></i> ออกจากระบบ
                                    </a>
                                </div>
                            </li>
                        <?php endif; ?>
                    </ul>
                </div>
            </div>
        </div>