<?php
session_start();
session_destroy(); // ล้างข้อมูลทั้งหมด
header("Location: index.php");
exit();
?>