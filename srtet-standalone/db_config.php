<?php
// Database Configuration for Standalone Player

return [
    'host' => 'localhost',
    'port' => 3306,
    'database' => 'intranet',
    'user' => 'root',
    'pass' => 'Jeda2002',
    
    // PDO DSN
    'dsn' => 'mysql:host=localhost;port=3306;dbname=intranet;charset=utf8mb4',
    
    // PDO Options
    'options' => [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
        PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci"
    ]
];

/*
 * การตั้งค่า MySQL:
 * 
 * 1. สร้างฐานข้อมูล:
 *    mysql -u root -p < database.sql
 * 
 * 2. หรือใช้ phpMyAdmin:
 *    - Import ไฟล์ database.sql
 * 
 * 3. แก้ไข username/password ให้ตรงกับ MySQL ของคุณ:
 *    'user' => 'your_username',
 *    'pass' => 'your_password',
 * 
 * 4. Production: ควรเก็บค่าเหล่านี้ใน environment variables
 */
