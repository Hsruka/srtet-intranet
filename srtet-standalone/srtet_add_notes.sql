-- srtet_add_notes.sql
-- เพิ่มตาราง lesson_notes สำหรับบันทึก Note ของผู้เรียนแต่ละบทเรียน
-- Run ต่อจาก srtet_standalone (1).sql

USE `srtet_standalone`;

CREATE TABLE `lesson_notes` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) NOT NULL COMMENT 'อ้างอิง intranet.staff.id',
  `lesson_id` int(10) UNSIGNED NOT NULL,
  `content` text DEFAULT NULL COMMENT 'เนื้อหา note',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_staff_lesson_note` (`staff_id`, `lesson_id`),
  KEY `idx_staff_id` (`staff_id`),
  KEY `idx_lesson_id` (`lesson_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='บันทึก Note ของผู้เรียนแต่ละบทเรียน';
