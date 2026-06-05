<?php
/**
 * แจ้งให้ Editor ทราบว่าตัวแปรเหล่านี้ถูกส่งมาจากไฟล์ที่เรียกใช้ (include)
 * @var int $total_pages จำนวนหน้าทั้งหมด
 * @var int $page หน้าปัจจุบัน
 * @var string $search_param ค่าการค้นหาที่ส่งผ่าน URL
 */
?>
<?php if (isset($total_pages) && $total_pages > 0): ?>
    <nav>
        <ul class="pagination mb-3">
            <li class="page-item <?= ($page <= 1) ? 'disabled' : ''; ?>">
                <a class="page-link" href="?page=1<?= $search_param ?? '' ?>" title="หน้าแรก"><i class="fa fa-angle-double-left"></i></a>
            </li>
            <li class="page-item <?= ($page <= 1) ? 'disabled' : ''; ?>">
                <a class="page-link" href="?page=<?= max(1, $page - 1); ?><?= $search_param ?? '' ?>" title="ก่อนหน้า"><i class="fa fa-angle-left"></i></a>
            </li>
            <?php
            $visible = 3;
            $start = max(1, $page - 1);
            $end = min($total_pages, $start + $visible - 1);
            if ($end - $start < $visible - 1) $start = max(1, $end - $visible + 1);

            for ($i = $start; $i <= $end; $i++):
                if ($i > 0):
            ?>
                    <li class="page-item <?= ($page == $i) ? 'active' : ''; ?>">
                        <a class="page-link" href="?page=<?= $i; ?><?= $search_param ?? '' ?>"><?= $i; ?></a>
                    </li>
            <?php endif; endfor; ?>
            <li class="page-item <?= ($page >= $total_pages) ? 'disabled' : ''; ?>">
                <a class="page-link" href="?page=<?= min($total_pages, $page + 1); ?><?= $search_param ?? '' ?>" title="ถัดไป"><i class="fa fa-angle-right"></i></a>
            </li>
            <li class="page-item <?= ($page >= $total_pages) ? 'disabled' : ''; ?>">
                <a class="page-link" href="?page=<?= $total_pages; ?><?= $search_param ?? '' ?>" title="หน้าสุดท้าย"><i class="fa fa-angle-double-right"></i></a>
            </li>
        </ul>
    </nav>
<?php endif; ?>