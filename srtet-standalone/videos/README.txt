# วิธีใช้งาน

## เตรียมไฟล์วีดีโอ
ใส่ไฟล์วีดีโอ 5 ไฟล์ลงในโฟลเดอร์นี้ โดยตั้งชื่อดังนี้:

1. lesson_1.mp4
2. lesson_2.mp4
3. lesson_3.mp4
4. lesson_4.mp4
5. lesson_5.mp4

สามารถใช้วีดีโอทดสอบใดก็ได้ (แนะนำขนาด 5-10 MB เพื่อทดสอบ)

## ตัวอย่างการดาวน์โหลดวีดีโอทดสอบ
หากต้องการวีดีโอทดสอบสามารถใช้คำสั่ง (ต้องติดตั้ง ffmpeg):

```bash
# สร้างวีดีโอทดสอบ 10 วินาที
ffmpeg -f lavfi -i testsrc=duration=10:size=640x480:rate=30 -f lavfi -i sine=frequency=1000:duration=10 lesson_1.mp4
```

หรือคัดลอกวีดีโอเดียวกันหลายไฟล์:
```bash
cp your_video.mp4 lesson_1.mp4
cp your_video.mp4 lesson_2.mp4
cp your_video.mp4 lesson_3.mp4
cp your_video.mp4 lesson_4.mp4
cp your_video.mp4 lesson_5.mp4
```
