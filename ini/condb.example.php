<?php  
/* condb.example.php - ตัวอย่างไฟล์เชื่อมต่อฐานข้อมูล */
/* ให้เปลี่ยนชื่อไฟล์นี้เป็น condb.php และตั้งค่าให้ตรงกับเซิร์ฟเวอร์ของคุณ */

$host = "localhost";
$username = "YOUR_DATABASE_USERNAME"; // เช่น root
$password = "YOUR_DATABASE_PASSWORD"; // ใส่รหัสผ่านของคุณ
$database = "YOUR_DATABASE_NAME"; // เช่น intranet

$mysqli = new mysqli($host, $username, $password, $database);  

$mysqli->set_charset('utf8mb4');

if ($mysqli->connect_errno) {  
    printf("Connect failed: %s\n", $mysqli->connect_error);  
    exit();  
}  
if(!$mysqli->set_charset("utf8")) {  
    printf("Error loading character set utf8: %s\n", $mysqli->error);  
    exit();  
}
?>