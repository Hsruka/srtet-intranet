<?php
session_start();
require_once('ini/condb.php');
require_once('ini/counter.php');
require_once('ini/auth_check.php');

$is_admin = (isset($can_manage) && $can_manage) ? true : false;

include('header.php');
include('sidebar.php');

$query = "
    SELECT 
        fl.station_name,
        COUNT(fl.id) as total_tanks,
        SUM(CASE WHEN chk.equipment_id IS NOT NULL THEN 1 ELSE 0 END) as checked,
        SUM(CASE WHEN chk.equipment_id IS NULL THEN 1 ELSE 0 END) as pending,
        -- รวมรายชื่อถังที่ยังไม่ได้ตรวจ (คั่นด้วยลูกน้ำ)
        GROUP_CONCAT(CASE WHEN chk.equipment_id IS NULL THEN fl.serial_no ELSE NULL END SEPARATOR ', ') as pending_serials
    FROM fire_locations fl
    LEFT JOIN (
        SELECT equipment_id 
        FROM fire_equipment_logs 
        WHERE (action_type IS NULL OR action_type != 'move') 
        AND MONTH(check_date) = MONTH(CURRENT_DATE()) 
        AND YEAR(check_date) = YEAR(CURRENT_DATE())
        GROUP BY equipment_id
    ) chk ON fl.serial_no = chk.equipment_id
    GROUP BY fl.station_name
";
$result = $mysqli->query($query);

// เตรียมข้อมูลสำหรับส่งให้ JavaScript และคำนวณยอดรวมทั้งหมด
$labels = [];
$checked_data = [];
$pending_data = [];
$result_array = [];
$total_all = 0;
$checked_all = 0;
$pending_all = 0;

$result->data_seek(0);
while ($row = $result->fetch_assoc()) {
    // นับยอดรวมภาพรวม (Overview)
    $total_all += $row['total_tanks'];
    $checked_all += $row['checked'];
    $pending_all += $row['pending'];

    // สำหรับกราฟรายสถานี
    $result_array[] = [
        'station_name' => $row['station_name'],
        'checked' => (int)$row['checked'],
        'pending' => (int)$row['pending']
    ];
}
?>

<style>
    :root {
        --primary-bg: #f8fafc;
        --card-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
    }

    .content-body {
        background: var(--primary-bg) !important;
        padding-top: 25px;
    }

    /* สไตล์การ์ด */
    .card {
        border: none !important;
        border-radius: 20px !important;
        box-shadow: var(--card-shadow) !important;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .card:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1) !important;
    }

    /* สไตล์การ์ดสรุปยอด (Summary Cards) */
    .summary-card {
        padding: 25px;
        color: #fff;
    }

    .bg-gradient-primary {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }

    .bg-gradient-success {
        background: linear-gradient(135deg, #16a34a 0%, #4ade80 100%);
    }

    .bg-gradient-danger {
        background: linear-gradient(135deg, #dc2626 0%, #f87171 100%);
    }

    .summary-title {
        font-size: 0.9rem;
        font-weight: 600;
        opacity: 0.9;
        text-transform: uppercase;
    }

    .summary-number {
        font-size: 2.5rem;
        font-weight: 800;
        margin: 10px 0;
    }

    /* ตาราง */
    .table thead th {
        background: #f1f5f9;
        border: none !important;
        color: #475569;
        font-weight: 700;
        text-transform: uppercase;
        font-size: 0.8rem;
        padding: 15px;
    }

    .table td {
        vertical-align: middle !important;
        padding: 15px;
        border-color: #f1f5f9;
    }

    .table-hover tbody tr:hover {
        background-color: #f8fafc;
    }

    /* Progress Bar อัจฉริยะ */
    .progress {
        background-color: #e2e8f0;
        height: 12px;
        border-radius: 6px;
        overflow: hidden;
    }
</style>

<div class="content-body">
    <div class="container-fluid">

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="font-weight-bold text-dark"><i class="fa fa-chart-pie text-primary mr-2"></i> Dashboard การตรวจสอบ</h3>

            <?php if ($is_admin): ?>
                <div class="d-flex" style="gap: 10px;">
                    <button class="btn text-white shadow-sm" style="background-color: #ef4444; border-radius: 12px; font-weight: 600; padding: 10px 20px;" onclick="openPendingExportModal()">
                        <i class="fa fa-exclamation-triangle mr-2"></i> Export ค้างตรวจ
                    </button>
                </div>
            <?php endif; ?>
        </div>

        <div class="row mb-4">
            <div class="col-md-4">
                <div class="card summary-card bg-gradient-primary">
                    <div class="summary-title">ถังดับเพลิงทั้งหมด (ใบ)</div>
                    <div class="summary-number"><?= number_format($total_all) ?></div>
                    <div>รวมจากทุกสถานี</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card summary-card bg-gradient-success">
                    <div class="summary-title">ตรวจสอบแล้ว (ใบ)</div>
                    <div class="summary-number"><?= number_format($checked_all) ?></div>
                    <div>พร้อมใช้งาน</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card summary-card bg-gradient-danger">
                    <div class="summary-title">ยังไม่ได้ตรวจสอบ (ใบ)</div>
                    <div class="summary-number"><?= number_format($pending_all) ?></div>
                    <div>รอดำเนินการตรวจสอบ</div>
                </div>
            </div>
        </div>

        <h5 class="font-weight-bold mb-4">กราฟสัดส่วนแยกตามสถานี</h5>
        <div class="row">
            <?php
            $result->data_seek(0);
            while ($row = $result->fetch_assoc()):
                // ไม่แสดงกราฟถ้าสถานีนั้นไม่มีถังเลย
                if ($row['total_tanks'] == 0) continue;
            ?>
                <div class="col-md-3 col-sm-6 mb-4">
                    <div class="card p-4 h-100 text-center">
                        <h6 class="font-weight-bold text-secondary mb-3">สถานี <?= htmlspecialchars($row['station_name']) ?></h6>
                        <div style="height: 180px; position: relative;">
                            <canvas id="chart_<?= preg_replace('/[^a-z0-9]/i', '', $row['station_name']) ?>"></canvas>
                        </div>
                    </div>
                </div>
            <?php endwhile; ?>
        </div>

        <div class="card mb-5">
            <div class="card-header bg-white border-0 pt-4 pb-0">
                <h5 class="font-weight-bold">ข้อมูลสรุปรายสถานี</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th>สถานี</th>
                                <th class="text-center">ทั้งหมด</th>
                                <th class="text-center text-success">ตรวจสอบแล้ว</th>
                                <th class="text-center text-danger">รอดำเนินการ</th>
                                <th width="30%">สถานะความคืบหน้า</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $result->data_seek(0);
                            while ($row = $result->fetch_assoc()):
                                $percent = ($row['total_tanks'] > 0) ? ($row['checked'] / $row['total_tanks']) * 100 : 0;
                                // เปลี่ยนสีแถบตามความสำเร็จ
                                $bar_color = 'bg-danger';
                                if ($percent >= 50) $bar_color = 'bg-warning';
                                if ($percent >= 80) $bar_color = 'bg-success';
                            ?>
                                <tr>
                                    <td class="font-weight-bold text-dark"><?= htmlspecialchars($row['station_name']) ?></td>
                                    <td class="text-center"><?= $row['total_tanks'] ?></td>
                                    <td class="text-center font-weight-bold text-success"><?= $row['checked'] ?></td>
                                    <td class="text-center">
                                        <span class="font-weight-bold text-danger d-block mb-1"><?= $row['pending'] ?></span>
                                        <?php if ($row['pending'] > 0): ?>
                                            <button class="btn btn-sm btn-outline-danger rounded-pill"
                                                onclick="showPendingTanks('<?= htmlspecialchars($row['station_name']) ?>', '<?= htmlspecialchars($row['pending_serials']) ?>')">
                                                <i class="fa fa-list mr-1"></i> ดูรายชื่อ
                                            </button>
                                        <?php endif; ?>
                                    </td>
                                    <td>
                                        <div class="d-flex align-items-center">
                                            <span class="mr-2 font-weight-bold"><?= round($percent) ?>%</span>
                                            <div class="progress w-100">
                                                <div class="progress-bar <?= $bar_color ?>" role="progressbar" style="width: <?= $percent ?>%"></div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            <?php endwhile; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>


        <div class="modal fade" id="pendingModal" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius: 20px;">
                    <div class="modal-header bg-danger text-white" style="border-top-left-radius: 20px; border-top-right-radius: 20px;">
                        <h5 class="modal-title font-weight-bold"><i class="fa fa-exclamation-triangle mr-2"></i> ถังที่ยังไม่ได้ตรวจ: <span id="modalStationName"></span></h5>
                        <button type="button" class="close text-white" data-dismiss="modal">&times;</button>
                    </div>
                    <div class="modal-body">
                        <ul class="list-group list-group-flush" id="pendingList">
                        </ul>
                    </div>
                    <div class="modal-footer border-0">
                        <button type="button" class="btn btn-secondary rounded-pill px-4" data-dismiss="modal">ปิดหน้าต่าง</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    // ==========================================
    // 1. ส่วนของการวาดกราฟ Doughnut
    // ==========================================
    const centerTextPlugin = {
        id: 'centerText',
        beforeDraw: function(chart) {
            if (chart.config.options.elements && chart.config.options.elements.center) {
                const ctx = chart.ctx;
                const centerConfig = chart.config.options.elements.center;
                const text = centerConfig.text;

                ctx.save();
                ctx.font = "bold 26px 'Sarabun', sans-serif";
                ctx.fillStyle = centerConfig.color || '#334155';
                ctx.textAlign = 'center';
                ctx.textBaseline = 'middle';
                const centerX = (chart.chartArea.left + chart.chartArea.right) / 2;
                const centerY = (chart.chartArea.top + chart.chartArea.bottom) / 2;
                ctx.fillText(text, centerX, centerY);
                ctx.restore();
            }
        }
    };
    Chart.register(centerTextPlugin);

    const stationsData = <?= json_encode($result_array) ?>;

    stationsData.forEach(st => {
        if (st.checked === 0 && st.pending === 0) return;

        const cleanName = st.station_name.replace(/[^a-z0-9]/gi, '');
        const element = document.getElementById('chart_' + cleanName);

        if (element) {
            const ctx = element.getContext('2d');

            const gradChecked = ctx.createLinearGradient(0, 0, 0, 200);
            gradChecked.addColorStop(0, '#34d399');
            gradChecked.addColorStop(1, '#059669');

            const gradPending = ctx.createLinearGradient(0, 0, 0, 200);
            gradPending.addColorStop(0, '#fb7185');
            gradPending.addColorStop(1, '#e11d48');

            const total = st.checked + st.pending;
            const percent = total > 0 ? Math.round((st.checked / total) * 100) : 0;

            new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: ['ตรวจสอบแล้ว', 'รอตรวจสอบ'],
                    datasets: [{
                        data: [st.checked, st.pending],
                        backgroundColor: [gradChecked, gradPending],
                        borderWidth: 0,
                        borderRadius: 15,
                        spacing: 8,
                        hoverOffset: 6
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        },
                        tooltip: {
                            backgroundColor: 'rgba(255, 255, 255, 0.95)',
                            titleColor: '#1e293b',
                            bodyColor: '#475569',
                            borderColor: '#e2e8f0',
                            borderWidth: 1,
                            padding: 12,
                            boxPadding: 6,
                            usePointStyle: true,
                            titleFont: {
                                size: 14,
                                family: 'Sarabun'
                            },
                            bodyFont: {
                                size: 13,
                                family: 'Sarabun'
                            }
                        }
                    },
                    cutout: '80%',
                    elements: {
                        center: {
                            text: percent + '%',
                            color: (percent === 100) ? '#059669' : '#1e293b'
                        }
                    },
                    animation: {
                        animateScale: true,
                        animateRotate: true,
                        duration: 1500
                    }
                }
            });
        }
    });

    // ==========================================
    // 2. ส่วนของฟังก์ชันเปิด Modal เพื่อดูรายชื่อถัง
    // ==========================================
    function showPendingTanks(stationName, serialsString) {
        document.getElementById('modalStationName').innerText = stationName;

        const listContainer = document.getElementById('pendingList');
        listContainer.innerHTML = ''; // ล้างข้อมูลเก่า

        if (serialsString && serialsString.trim() !== '') {
            const serials = serialsString.split(',');
            serials.forEach(serial => {
                const li = document.createElement('li');
                li.className = 'list-group-item font-weight-bold text-danger';
                li.innerHTML = '<i class="fa fa-fire-extinguisher mr-2 text-muted"></i>' + serial.trim();
                listContainer.appendChild(li);
            });
        } else {
            listContainer.innerHTML = '<li class="list-group-item text-muted text-center py-4">ไม่พบข้อมูลถังดับเพลิง</li>';
        }

        // เปิด Modal (ต้องใช้ jQuery)
        $('#pendingModal').modal('show');
    }

    // ฟังก์ชัน Popup สำหรับ Export ถังค้างตรวจ
    async function openPendingExportModal() {
        const stations = ['ALL', 'TLC', 'BMR', 'BSN', 'CTK', 'WSN', 'BKH', 'TSH', 'LAK', 'KHA', 'DMG', 'LHK', 'RST'];

        let stationOptions = '';
        stations.forEach(st => {
            if (st === 'ALL') {
                stationOptions += `<option value="ALL">-- ทุกสถานี (All Stations) --</option>`;
            } else {
                stationOptions += `<option value="${st}">${st}</option>`;
            }
        });

        const { value: formValues } = await Swal.fire({
            title: '<h3 style="font-weight:700; color:#ef4444;"><i class="fa fa-exclamation-triangle mr-2"></i>Export ถังค้างตรวจ</h3>',
            html: `
            <div class="text-left mt-3">
                <label style="font-weight: 600; font-size: 0.9rem; color: #57606f; margin-bottom: 8px;">เลือกสถานี:</label>
                <select id="export-pending-station" class="form-control mb-3" style="border-radius: 12px;">${stationOptions}</select>
            </div>
            `,
            showCancelButton: true,
            confirmButtonText: 'ดาวน์โหลด',
            cancelButtonText: 'ยกเลิก',
            confirmButtonColor: '#ef4444',
            preConfirm: () => {
                return {
                    station: document.getElementById('export-pending-station').value
                };
            }
        });

        if (formValues) {
            // ส่งค่าสถานีไปประมวลผล
            const url = `actions/export_pending_excel.php?station=${formValues.station}`;
            window.open(url, '_blank');
        }
    }
</script>
<?php include('footer.php'); ?>