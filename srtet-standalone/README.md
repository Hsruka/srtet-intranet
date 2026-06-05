# SRTET Standalone Player (MySQL Version)

ระบบเล่นวิดีโอเรียนแบบควบคุมความคืบหน้า พร้อมบันทึกข้อมูลใน MySQL Database

## ✨ คุณสมบัติหลัก

### 🔐 ระบบควบคุมการเข้าถึง
- **ไม่ต้อง Login** - ใช้ Session Tracking อัตโนมัติ
- **บันทึกใน MySQL** - ข้อมูลถูกเก็บในฐานข้อมูล (ไม่ใช่ localStorage)
- **Anonymous Sessions** - Track ผู้ใช้ด้วย Cookie Session ID

### 📹 ระบบเล่นวิดีโออัจฉริยะ
1. **ครั้งแรก** - ห้ามข้ามวิดีโอ ต้องดูตามลำดับ
2. **ระหว่างเรียน** - สามารถย้อนกลับดูได้ตามส่วนที่เคยดูแล้ว
3. **ดูต่อจากจุดเดิม** - จำจุดที่หยุดดูได้อัตโนมัติ
4. **ดูครบ 100%** - ปลดล็อกทั้งวิดีโอ สามารถข้ามไปดูส่วนใดก็ได้

### 💾 ระบบจัดเก็บข้อมูล
- ใช้ **MySQL Database** แทน localStorage
- **API-driven** - AJAX บันทึกข้อมูลทุก 3 วินาที
- **Session Tracking** - ใช้ Cookie เก็บ session_id
- เก็บข้อมูล:
  - `last_position_seconds` - ตำแหน่งล่าสุดที่หยุดดู
  - `max_watched_seconds` - เวลาสูงสุดที่เคยดู (ใช้ควบคุมการ seek)
  - `is_completed` - สถานะว่าดูครบหรือยัง

## 📁 โครงสร้างโปรเจค

```
standalone-player/
├── index.php          # หน้ารายการบทเรียน (ดึงข้อมูลจาก DB)
├── player.php         # หน้าเล่นวิดีโอ (ใช้ AJAX บันทึก)
├── stream.php         # Endpoint สำหรับ streaming วิดีโอ
├── api.php            # REST API สำหรับ CRUD progress
├── config.php         # ค่าคงที่วิดีโอ 5 บท
├── db.php             # Database connection class
├── db_config.php      # Database credentials
├── session.php        # Session handler (anonymous tracking)
├── install.php        # Database installer (GUI)
├── database.sql       # Database schema
├── css/style.css      # CSS ทั้งระบบ
└── videos/            # เก็บไฟล์วิดีโอ
    ├── lesson_1.mp4
    ├── lesson_2.mp4
    ├── lesson_3.mp4
    ├── lesson_4.mp4
    └── lesson_5.mp4
```

## 🚀 การติดตั้ง

### ข้อกำหนด
- PHP 7.4 ขึ้นไป
- MySQL 5.7+ หรือ MariaDB 10.4+
- Web Server (Apache/Nginx) หรือ PHP Built-in Server

### วิธีติดตั้ง (2 วิธี)

#### 🎯 วิธีที่ 1: ติดตั้งผ่าน Web GUI (แนะนำ)

1. **แตกไฟล์และเปิด Web Server**
   ```bash
   unzip standalone-player.zip
   cd standalone-player
   php -S localhost:8000
   ```

2. **เปิด Database Installer**
   ```
   http://localhost:8000/install.php
   ```

3. **กรอกข้อมูล MySQL**
   - Host: localhost
   - Port: 3306
   - Username: root
   - Password: (รหัสผ่าน MySQL ของคุณ)

4. **คลิก "เริ่มติดตั้ง"**
   - ระบบจะสร้างฐานข้อมูล `srtet_standalone` อัตโนมัติ

5. **ลบไฟล์ install.php** (เพื่อความปลอดภัย)
   ```bash
   rm install.php
   ```

#### 🛠️ วิธีที่ 2: ติดตั้งด้วย Command Line

1. **Import Database**
   ```bash
   mysql -u root -p < database.sql
   ```

2. **แก้ไข db_config.php**
   ```php
   return [
       'host' => 'localhost',
       'port' => 3306,
       'database' => 'srtet_standalone',
       'user' => 'root',        // แก้ตรงนี้
       'pass' => 'your_password', // แก้ตรงนี้
       ...
   ];
   ```

3. **เปิดใช้งาน**
   ```bash
   php -S localhost:8000
   # หรือ copy ไปที่ htdocs/ สำหรับ Apache
   ```

## 🎯 การใช้งาน

### หน้าหลัก (index.php)
- แสดงรายการบทเรียนทั้งหมด 5 บท
- แสดงความคืบหน้าจาก Database
- ปุ่ม "ล้างความคืบหน้า" - ลบข้อมูล session ปัจจุบัน
- คลิก "เริ่มเรียน" เพื่อเข้าสู่หน้า Player

### หน้า Player (player.php)
- เล่นวิดีโอพร้อมระบบควบคุม
- บันทึกข้อมูลด้วย AJAX ทุก 3 วินาที
- แสดงข้อมูล:
  - ตำแหน่งปัจจุบัน
  - ดูไปแล้วสูงสุด
  - สถานะการปลดล็อก
- ปุ่มนำทาง: บทก่อนหน้า / บทถัดไป

## 🔧 API Endpoints

### GET /api.php?action=progress&lesson={id}
ดึงความคืบหน้าของบทเรียน

**Response:**
```json
{
  "success": true,
  "progress": {
    "lessonId": 1,
    "lastPosition": 120,
    "maxWatched": 150,
    "isCompleted": false,
    "completedAt": null
  }
}
```

### POST /api.php?action=progress
บันทึกความคืบหน้า

**Request Body:**
```json
{
  "lessonId": 1,
  "lastPosition": 120,
  "maxWatched": 150,
  "isCompleted": false
}
```

### GET /api.php?action=all_progress
ดึงความคืบหน้าทั้งหมด

### GET /api.php?action=session_info
ดึงข้อมูล session และสถิติ

### POST /api.php?action=clear_progress
ล้างความคืบหน้าทั้งหมด

## 📊 Database Schema

### ตาราง sessions
```sql
id, session_id (UNIQUE), user_agent, ip_address, 
created_at, last_accessed_at
```

### ตาราง lesson_progress
```sql
id, session_id, lesson_id, last_position_seconds,
max_watched_seconds, is_completed, completed_at, updated_at
UNIQUE(session_id, lesson_id)
```

### View v_session_progress
สรุปความคืบหน้ารวมต่อ session

## 🛡️ ความปลอดภัย

- **Session Tracking** - ใช้ Cookie HttpOnly
- **Prepared Statements** - ป้องกัน SQL Injection
- **Input Validation** - ตรวจสอบข้อมูลก่อนบันทึก
- **No Authentication** - เหมาะสำหรับใช้ภายใน Intranet
- **Video Streaming** - รองรับ HTTP Range Requests

## 🔄 อ้างอิงจาก

ระบบนี้พัฒนาโดยอ้างอิง logic จากโปรเจค SRTET e-Learning เต็มรูปแบบ:
- `app/controllers/ApiController.php::progressUpdate()` - API pattern
- `app/views/student/player_new.php` - UI และ player logic
- `app/controllers/StreamController.php` - HTTP Range Requests
- ตาราง `lesson_progress` - Database schema

## 🐛 การแก้ไขปัญหา

### ติดตั้ง Database ไม่ได้
- ตรวจสอบ MySQL Server ทำงานอยู่หรือไม่
- ตรวจสอบ username/password ใน db_config.php
- ดู error log ใน MySQL

### วิดีโอเล่นไม่ได้
- ตรวจสอบชื่อไฟล์ในโฟลเดอร์ `videos/`
- ตรวจสอบ MIME type (ควรเป็น MP4 H.264)

### ความคืบหน้าไม่บันทึก
- เปิด Console ของเบราว์เซอร์ดูข้อผิดพลาด
- ตรวจสอบการเชื่อมต่อ Database
- ดู Network tab ตรวจสอบ API calls

### Session หาย
- ตรวจสอบ Cookie ว่าถูกบล็อกหรือไม่
- ตรวจสอบว่า Browser อนุญาต Cookie

## 📝 หมายเหตุ

- ระบบนี้ออกแบบมาสำหรับ Anonymous Tracking
- เหมาะสำหรับ Training / Demo ภายในองค์กร
- ถ้าต้องการ Multi-user + Authentication ควรใช้ระบบเต็มรูปแบบ
- **Production**: ควรใช้ HTTPS และตั้ง Cookie Secure flag

---

© 2026 SRTET - บริษัท รถไฟฟ้า ร.ฟ.ท. จำกัด
