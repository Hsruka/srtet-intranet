<?php
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');
include('header.php'); 
include('sidebar.php');
?>

<style>
    .exec-header {
        border-left: 5px solid #7571f9;
        padding-left: 20px;
        margin-bottom: 40px;
    }
    .exec-header h2 {
        font-weight: 800;
        color: #333;
        font-size: 1.8rem;
    }
    .exec-container {
        max-width: 1200px;
        margin: 0 auto;
        text-align: center;
        padding-bottom: 50px;
    }
    .exec-card {
        background: #fff;
        border: none;
        border-radius: 12px;
        padding: 12px;
        margin: 6px;
        display: inline-block;
        vertical-align: top;
        transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
        box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        border: 1px solid rgba(0,0,0,0.02);
    }
    .exec-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 25px rgba(117, 113, 249, 0.15);
    }
    .exec-img-wrapper {
        width: 100%;
        aspect-ratio: 1 / 1.1;
        overflow: hidden;
        border-radius: 8px;
        margin-bottom: 10px;
        background: #f8f9fa;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .exec-img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        display: block;
    }
    .exec-name {
        font-size: 0.95rem;
        font-weight: 700;
        color: #333;
        margin-bottom: 4px;
        line-height: 1.2;
        min-height: 2.4em;
        display: flex; /* เพิ่มใหม่: จัดให้อยู่กึ่งกลางแนวตั้ง */
        align-items: center;
        justify-content: center;
    }
    .exec-position {
        font-size: 0.8rem;
        color: #7571f9;
        font-weight: 500;
        line-height: 1.3;
        min-height: 2.6em;
        display: flex; /* เพิ่มใหม่: จัดให้อยู่กึ่งกลางแนวตั้ง */
        align-items: center;
        justify-content: center;
    }
    .tier-top .exec-card { width: 240px; }
    .tier-group .exec-card { width: 195px; }
    .tier-group { 
        display: flex; 
        justify-content: center; 
        flex-wrap: wrap; 
        gap: 5px;
        margin-bottom: 20px;
    }
    /* ปรับแต่ง Animation เพิ่มเติม */
    .fade-up {
        animation: fadeInUp 0.8s ease-out both;
    }
    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

<div class="content-body">
    <div class="container-fluid mt-4">
        <div class="exec-header fade-up">
            <h2 class="text-dark">ผู้บริหารระดับสูง</h2>
            <p class="text-muted small">EXECUTIVE MANAGEMENT</p>
        </div>

        <div class="exec-container">
            <div class="tier-top fade-up" style="animation-delay: 0.1s;">
                <div class="exec-card">
                    <div class="exec-img-wrapper">
                        <img src="images/1.png" alt="นายสุเทพ พันธุ์เพ็ง" class="exec-img" loading="lazy">
                    </div>
                    <div class="exec-name">นายสุเทพ พันธุ์เพ็ง</div>
                    <div class="exec-position">กรรมการผู้อำนวยการใหญ่</div>
                </div>
            </div>

            <div class="tier-group">
                <div class="exec-card fade-up" style="animation-delay: 0.2s;">
                    <div class="exec-img-wrapper"><img src="images/2.png" class="exec-img" loading="lazy"></div>
                    <div class="exec-name">นายปราโมทย์ ลิมปิผล</div>
                    <div class="exec-position">รองกรรมการผู้อำนวยการใหญ่<br>สายงานปฏิบัติการ</div>
                </div>
                <div class="exec-card fade-up" style="animation-delay: 0.3s;">
                    <div class="exec-img-wrapper"><img src="images/3.png" class="exec-img" loading="lazy"></div>
                    <div class="exec-name">นายศุภกร ยุทธวงษ์สุข</div>
                    <div class="exec-position">รองกรรมการผู้อำนวยการใหญ่<br>สายงานวิศวกรรม</div>
                </div>
                <div class="exec-card fade-up" style="animation-delay: 0.4s;">
                    <div class="exec-img-wrapper"><img src="images/4.png" class="exec-img" loading="lazy"></div>
                    <div class="exec-name">นางสาวอรอนงค์ แจ้งพงศ์พันธ์</div>
                    <div class="exec-position">รองกรรมการผู้อำนวยการใหญ่<br>สายงานบริหาร</div>
                </div>
            </div>

            <div class="tier-group">
                <?php
                $execs = [
                    ["name" => "นางกฤษกร ญาณประภาส", "pos" => "ผู้ช่วยกรรมการผู้อำนวยการใหญ่", "img" => "5.png", "delay" => "0.5s"],
                    ["name" => "นายวราห์ ธีระปุญโญ", "pos" => "ผู้อำนวยการฝ่ายโครงสร้างพื้นฐาน", "img" => "6.png", "delay" => "0.55s"],
                    ["name" => "นายดรณ์ อึ้งสุกิจ", "pos" => "ผู้อำนวยการฝ่ายระบบรถไฟฟ้าและอุปกรณ์", "img" => "7.png", "delay" => "0.6s"],
                    ["name" => "นายบัญชา สมานทรัพย์", "pos" => "ผู้อำนวยการฝ่ายควบคุมการเดินรถ", "img" => "8.png", "delay" => "0.65s"],
                    ["name" => "นางประภาภรณ์ คชรินทร์", "pos" => "ผู้อำนวยการฝ่ายปฏิบัติการสถานี", "img" => "9.png", "delay" => "0.7s"],
                    ["name" => "นางสาวธนิษฐา สุวรรณพงษ์", "pos" => "ผู้อำนวยการฝ่ายสำนักกรรมการฯ", "img" => "10.png", "delay" => "0.75s"],
                    ["name" => "นายวศิน วรรณพฤกษ์", "pos" => "ผู้อำนวยการฝ่ายธุรกิจองค์กร", "img" => "11.png", "delay" => "0.8s"],
                    ["name" => "นายวรเทพ หวานระรื่น", "pos" => "ผู้อำนวยการฝ่ายวางแผนและกลยุทธ์", "img" => "12.png", "delay" => "0.85s"],
                    ["name" => "นางปิยนุช สอนสุภาพ", "pos" => "ผอ.ฝ่ายทรัพยากรบุคคลและอำนวยการ", "img" => "13.png", "delay" => "0.9s"],
                    ["name" => "นางสาวพิมพ์ สุนทรพิพัฒน์", "pos" => "ผู้อำนวยการฝ่ายบัญชีและการเงิน", "img" => "14.png", "delay" => "0.95s"],
                    ["name" => "นายยงยุทธ สังข์ชู", "pos" => "ผู้อำนวยการฝ่ายตรวจสอบภายใน", "img" => "15.png", "delay" => "1.0s"]
                ];

                foreach ($execs as $e): ?>
                    <div class="exec-card fade-up" style="animation-delay: <?php echo $e['delay']; ?>;">
                        <div class="exec-img-wrapper">
                            <img src="images/<?php echo $e['img']; ?>" class="exec-img" loading="lazy">
                        </div>
                        <div class="exec-name"><?php echo $e['name']; ?></div>
                        <div class="exec-position"><?php echo $e['pos']; ?></div>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
</div>
</div>
<?php include('footer.php'); ?>