# 🏢 SRTET Intranet System & Fire Equipment Management

ระบบ Intranet สำหรับจัดการข้อมูลภายในองค์กร พัฒนาด้วย PHP และ MySQL ระบบนี้เน้นการจัดการและติดตามสถานะอุปกรณ์ดับเพลิง (Fire Extinguisher & FHC) แบบครบวงจร พร้อมระบบจัดการข้อมูลข่าวสารภายในองค์กร เช่น ปฏิทินกิจกรรม ประกาศเร่งด่วน และแบนเนอร์ประชาสัมพันธ์

## ✨ Features (คุณสมบัติเด่น)

* 🔥 **Fire Equipment Management (ระบบจัดการอุปกรณ์ดับเพลิง):**
  * บันทึกประวัติการตรวจสอบรายวัน/เดือน สำหรับถังดับเพลิงและตู้ FHC
  * ระบบบันทึกการย้ายจุดติดตั้ง (Move Logs)
  * Dashboard สรุปสัดส่วนถังที่ตรวจสอบแล้วและรอตรวจสอบ แยกตามสถานี (Chart.js)
  * ส่งออกรายงานเป็น Excel (.xlsx) แยกแท็บประเภทอุปกรณ์ (PhpSpreadsheet)
  * สร้าง QR Code สำหรับอุปกรณ์แต่ละชิ้น
* 📅 **Event Calendar (ปฏิทินกิจกรรม):** ระบบจัดการปฏิทินองค์กร แสดงผลด้วย FullCalendar พร้อมหน้าต่างจัดการกิจกรรมแบบ Modern UI
* 📢 **Urgent Announcements (ประกาศเร่งด่วน):** แถบประกาศแบบ Auto-scroll สำหรับแจ้งเตือนพนักงาน พร้อมรองรับการแนบไฟล์เอกสาร
* 🖼️ **Banner Management (จัดการแบนเนอร์):** อัปโหลด จัดเรียงลำดับ (Sort) และเปิด/ปิดการแสดงผลภาพสไลด์หน้าแรกได้แบบ Real-time
* 🔐 **Role-Based Access Control:** แบ่งสิทธิ์การใช้งานและการจัดการข้อมูลระหว่าง Admin และผู้ใช้งานทั่วไป

## 🛠️ Tech Stack (เทคโนโลยีที่ใช้)

* **Backend:** PHP (Vanilla / Procedural)
* **Database:** MySQL (Object-Oriented `mysqli`)
* **Frontend:** HTML5, CSS3, JavaScript
* **Framework / UI:** Bootstrap 4, jQuery
* **Libraries / Plugins:**
  * [PhpSpreadsheet](https://phpspreadsheet.readthedocs.io/) - สำหรับสร้างและส่งออกไฟล์ Excel
  * [SweetAlert2](https://sweetalert2.github.io/) - สำหรับสร้าง Popup / Modal UI
  * [Chart.js](https://www.chartjs.org/) - สำหรับกราฟและ Dashboard
  * [FullCalendar](https://fullcalendar.io/) - สำหรับระบบปฏิทิน

## 🚀 Installation (การติดตั้ง)

1. **Clone Repository:**
   ```bash
   git clone [https://github.com/Hsruka/srtet-intranet.git](https://github.com/Hsruka/srtet-intranet.git)
   cd srtet-intranet

2. **Database Setup:**
    นำไฟล์ฐานข้อมูล (.sql) ไป Import เข้าใน MySQL / phpMyAdmin

3. **Configuration:**
    คัดลอกไฟล์ ini/condb.example.php และเปลี่ยนชื่อเป็น ini/condb.php
    แก้ไขการตั้งค่าฐานข้อมูลในไฟล์ condb.php ให้ตรงกับเซิร์ฟเวอร์ของคุณ

4. **Install Dependencies:**
    ระบบนี้มีการใช้ Composer สำหรับจัดการ Library (เช่น PhpSpreadsheet) ให้รันคำสั่ง:
    ```bash
    composer install

5. **Run the Application:**
    เปิดเซิร์ฟเวอร์ (เช่น XAMPP/MAMP) และเข้าถึงโปรเจกต์ผ่านเบราว์เซอร์ http://localhost/srtet-intranet/index.php

📸 Screenshots (ภาพตัวอย่างระบบ)
**หน้า Home**
![Home](screenshots/home.png)

**หน้า Dashboard**
![Dashboard](screenshots/dashboard.png)

**หน้าแบบฟอร์มบันทึกการตรวจสอบ**
![Inspection Form](screenshots/form.png)

👩‍💻 Author
Esther Laosantiponlawut
GitHub: @Hsruka