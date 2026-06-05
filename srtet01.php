<?php
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');
include('header.php'); 
include('sidebar.php');
?>

<style>
    /* พื้นหลังแบบไล่เฉดสีเบาๆ เพื่อขับให้ Card ดูเด่น */
    .content-body {
        background-color: #f4f7f6;
    }

    .srtet-graphic-container {
        padding: 40px 0;
        max-width: 1100px;
        margin: 0 auto;
    }

    /* ตกแต่งส่วนหัวข้อให้ดู Modern */
    .page-title-area {
        margin-bottom: 40px;
        text-align: center; /* ปรับมาไว้ตรงกลางเพื่อความสมดุล */
    }

    .page-title-area h2 {
        font-weight: 800;
        color: #333;
        letter-spacing: -1px;
        margin-bottom: 5px;
    }

    .title-underline {
        width: 60px;
        height: 5px;
        background: #7571f9;
        margin: 15px auto;
        border-radius: 10px;
    }

    /* ปรับแต่งกล่องใส่รูปภาพ (Modern Card) */
    .vision-mission-box {
        background: #fff;
        border-radius: 30px; /* เพิ่มความโค้งมนให้ดูทันสมัย */
        overflow: hidden;
        box-shadow: 0 20px 40px rgba(0,0,0,0.05); /* เงาฟุ้งแบบสมัยใหม่ */
        margin-bottom: 40px;
        transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
        border: 1px solid rgba(255,255,255,0.8);
    }

    .vision-mission-box:hover {
        transform: translateY(-10px) scale(1.02); /* เพิ่มเอฟเฟกต์ลอยตัวและขยายเล็กน้อย */
        box-shadow: 0 30px 60px rgba(0,0,0,0.12);
    }

    /* ปรับปรุงรูปภาพ */
    .img-fluid-custom {
        width: 100%;
        height: auto;
        display: block;
        transition: transform 0.6s ease;
    }

    /* แอนิเมชั่นตอนโหลดหน้าจอ */
    .fade-in-up {
        animation: fadeInUp 0.8s ease-out both;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translate3d(0, 40px, 0);
        }
        to {
            opacity: 1;
            transform: translate3d(0, 0, 0);
        }
    }
</style>

<div class="content-body">
    <div class="container-fluid mt-4">
        
        <div class="page-title-area fade-in-up">
            <h2 class="text-dark">วิสัยทัศน์ พันธกิจ และค่านิยม</h2>
            <p class="text-muted">VISION • MISSION • VALUES</p>
            <div class="title-underline"></div>
        </div>

        <div class="srtet-graphic-container">
            
            <div class="vision-mission-box fade-in-up" style="animation-delay: 0.2s;">
                <img src="images/v01.png" alt="Vision" class="img-fluid-custom">
            </div>

            <div class="vision-mission-box fade-in-up" style="animation-delay: 0.4s;">
                <img src="images/v02.png" alt="Mission" class="img-fluid-custom">
            </div>

            <div class="vision-mission-box fade-in-up" style="animation-delay: 0.6s;">
                <img src="images/v03.png" alt="Values" class="img-fluid-custom">
            </div>

        </div>
    </div>
</div>

<?php include('footer.php'); ?>
