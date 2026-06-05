-- srtet_add_login.sql
-- เพิ่ม staff_id ใน lesson_progress เพื่อ relation กับตาราง staff (intranet DB)
-- Run ต่อจาก srtet_standalone.sql + srtet_standalone_update.sql เดิม

USE `srtet_standalone`;

-- เพิ่ม column staff_id ใน lesson_progress
-- staff_id = intranet.staff.id (ไม่ทำ FK ข้าม DB — เก็บเป็น reference เฉย ๆ)
ALTER TABLE `lesson_progress`
    ADD COLUMN `staff_id` INT NULL DEFAULT NULL
        COMMENT 'อ้างอิง intranet.staff.id — NULL ถ้าเป็น anonymous session เดิม'
    AFTER `session_id`;

-- Index เพื่อ query progress ตาม user ได้เร็ว
ALTER TABLE `lesson_progress`
    ADD INDEX `idx_staff_id` (`staff_id`);

-- อัปเดต View ให้รวม staff_id ด้วย (optional — ใช้ใน session_info API)
CREATE OR REPLACE VIEW `v_session_progress` AS
SELECT
    lp.session_id,
    lp.staff_id,
    s.created_at AS session_created_at,
    s.last_accessed_at,
    COUNT(DISTINCT lp.lesson_id) AS total_lessons_started,
    SUM(CASE WHEN lp.is_completed = 1 THEN 1 ELSE 0 END) AS completed_lessons,
    ROUND(
        SUM(CASE WHEN lp.is_completed = 1 THEN 1 ELSE 0 END) * 100.0 /
        GREATEST((SELECT COUNT(*) FROM lessons WHERE is_active = 1), 1),
        2
    ) AS overall_progress_percent,
    SUM(lp.max_watched_seconds) AS total_watch_time_seconds
FROM lesson_progress lp
INNER JOIN sessions s ON s.session_id = lp.session_id
GROUP BY lp.session_id, lp.staff_id, s.created_at, s.last_accessed_at;
