<?php
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');
include('header.php'); 
include('sidebar.php');
?>

<style>
    .board-header {
        border-left: 5px solid #7571f9;
        padding-left: 20px;
        margin-bottom: 40px;
    }
    .board-header h2 {
        font-weight: 800;
        color: #333;
        font-size: 1.8rem;
    }
    .board-container {
        max-width: 1200px;
        margin: 0 auto;
        text-align: center;
        padding-bottom: 50px;
    }
    .board-card {
        background: #fff;
        border: none;
        border-radius: 12px;
        padding: 15px;
        margin: 8px;
        display: inline-block;
        vertical-align: top;
        transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
        box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        border: 1px solid rgba(0,0,0,0.02);
    }
    .board-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 15px 30px rgba(117, 113, 249, 0.1);
    }
    .board-img-wrapper {
        width: 100%;
        overflow: hidden;
        border-radius: 8px;
        margin-bottom: 12px;
        background: #f8f9fa;
    }
    .board-img {
        width: 100%;
        height: auto;
        display: block;
        transition: transform 0.5s ease;
    }
    .board-card:hover .board-img {
        transform: scale(1.05);
    }
    .board-name {
        font-size: 1rem;
        font-weight: 700;
        color: #333;
        margin-bottom: 5px;
        line-height: 1.2;
        /* เพิ่มใหม่: ล็อกความสูงชื่อให้เท่ากัน */
        min-height: 2.4em;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .board-position {
        font-size: 0.85rem;
        color: #7571f9;
        font-weight: 500;
        /* เพิ่มใหม่: ล็อกความสูงตำแหน่งให้เท่ากัน */
        min-height: 2.6em;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .tier-1 { margin-bottom: 40px; }
    .tier-2 { 
        display: flex; 
        justify-content: center; 
        flex-wrap: wrap; 
        gap: 10px;
    }
    .tier-1 .board-card { width: 260px; padding: 20px; }
    .tier-2 .board-card { width: 210px; }
    
    .fade-up {
        animation: fadeInUp 0.8s ease-out both;
    }
    @keyframes fadeInUp {
        from { opacity: 0; transform: translate3d(0, 30px, 0); }
        to { opacity: 1; transform: translate3d(0, 0, 0); }
    }
</style>

<div class="content-body">
    <div class="container-fluid mt-4">
        <div class="board-header fade-up">
            <h2 class="text-dark">คณะกรรมการบริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด</h2>
            <p class="text-muted small">BOARD OF DIRECTORS</p>
        </div>

        <div class="board-container">
            <div class="tier-1 fade-up" style="animation-delay: 0.2s;">
                <div class="board-card">
                    <div class="board-img-wrapper">
                        <img src="images/a01.png" alt="ประธานกรรมการ" class="board-img" loading="lazy">
                    </div>
                    <div class="board-name">นายมนตรี เดชาสกุลสม</div>
                    <div class="board-position">ประธานกรรมการ</div>
                </div>
            </div>

            <div class="tier-2">
                <?php
                $directors = [
                    ["name" => "พล.อ.อ.คงศักดิ์ จันทรโสภา", "pos" => "กรรมการ", "img" => "a02.png", "delay" => "0.3s"],
                    ["name" => "รศ.นพ. สิทธิพร ศรีนวลนัด", "pos" => "กรรมการ", "img" => "a03.png", "delay" => "0.4s"],
                    ["name" => "พล.ต.ต. อำนาจ ไตรพจน์", "pos" => "กรรมการ", "img" => "a04.png", "delay" => "0.5s"],
                    ["name" => "นายสราวุธ ปิตุเตชะ", "pos" => "กรรมการ", "img" => "a05.png", "delay" => "0.6s"],
                    ["name" => "นายกริช ธนิกุล", "pos" => "กรรมการ", "img" => "a06.png", "delay" => "0.7s"],
                    ["name" => "นายยศสรัล การพานิช", "pos" => "กรรมการ", "img" => "a07.png", "delay" => "0.8s"],
                    ["name" => "พล.ต.ท. จิรพัฒน์ ภูมิจิตร", "pos" => "กรรมการ", "img" => "a08.png", "delay" => "0.9s"],
                    ["name" => "นายสุเทพ พันธุ์เพ็ง", "pos" => "กรรมการและเลขานุการคณะกรรมการ", "img" => "a09.png", "delay" => "1.0s"]
                ];

                foreach ($directors as $dir): ?>
                    <div class="board-card fade-up" style="animation-delay: <?php echo $dir['delay']; ?>;">
                        <div class="board-img-wrapper">
                            <img src="images/<?php echo $dir['img']; ?>" alt="กรรมการ" class="board-img" loading="lazy">
                        </div>
                        <div class="board-name"><?php echo $dir['name']; ?></div>
                        <div class="board-position"><?php echo $dir['pos']; ?></div>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
</div>
</div>
<?php include('footer.php'); ?>