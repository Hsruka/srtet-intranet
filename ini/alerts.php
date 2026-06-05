<?php
if (isset($_GET['status'])) {
    $status = $_GET['status'];
    $title = "";
    $text = "";
    $icon = "";

    // กำหนดข้อความตาม status ที่ได้รับ
    switch ($status) {
        case 'success':
            $title = "บันทึกสำเร็จ!";
            $text = "ข้อมูลของคุณถูกบันทึกลงระบบเรียบร้อยแล้ว";
            $icon = "success";
            break;
        case 'updated':
            $title = "อัปเดตเรียบร้อย!";
            $text = "แก้ไขข้อมูลในระบบสำเร็จ";
            $icon = "success";
            break;
        case 'deleted':
            $title = "ลบข้อมูลสำเร็จ!";
            $text = "รายการดังกล่าวถูกลบออกจากระบบแล้ว";
            $icon = "warning";
            break;
        case 'no_permission':
            $title = "ปฏิเสธการเข้าถึง!";
            $text = "คุณไม่มีสิทธิ์ในการจัดการข้อมูลในส่วนนี้";
            $icon = "error";
            break;
    }

    // แสดงผลด้วย SweetAlert2
    if ($icon !== "") {
        echo "
        <script>
            Swal.fire({
                title: '$title',
                text: '$text',
                icon: '$icon',
                confirmButtonColor: '#7571f9',
                confirmButtonText: 'ตกลง',
                customClass: {
                    popup: 'border-radius-20'
                }
            }).then((result) => {
                // ล้างค่า status บน URL เพื่อไม่ให้แจ้งเตือนซ้ำเมื่อ Refresh
                if (result.isConfirmed) {
                    window.history.replaceState({}, document.title, window.location.pathname);
                }
            });
        </script>";
    }
}
?>