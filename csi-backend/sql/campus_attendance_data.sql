-- Campus Domain Refactoring: campus sign-in demo data
-- Purpose: replace visible employee-attendance sample data with campus-oriented users,
-- organizations and sign-in records while keeping existing table and API compatibility.
USE `csi_employee`;

SET FOREIGN_KEY_CHECKS = 0;
START TRANSACTION;

UPDATE `department`
SET `name` = CASE `id`
  WHEN 1 THEN '计算机学院'
  WHEN 2 THEN '外国语学院'
  WHEN 3 THEN '经济管理学院'
  WHEN 4 THEN '后勤服务中心'
  WHEN 5 THEN '校团委'
  ELSE `name`
END,
`updated_at` = NOW()
WHERE `id` BETWEEN 1 AND 5;

UPDATE `employee`
SET
  `username` = CASE
    WHEN `id` = 1 THEN `username`
    WHEN `username` = 'Anwenche' THEN `username`
    ELSE CONCAT('stu', LPAD(`id`, 3, '0'))
  END,
  `real_name` = CASE
    WHEN `id` = 1 THEN '平台管理员'
    WHEN `username` = 'Anwenche' THEN 'Anwenche'
    ELSE ELT(MOD(`id`, 30) + 1,
      '陈宇航','李欣怡','周子涵','王思远','刘雨桐','赵嘉宁',
      '孙若溪','吴景行','郑语晨','冯子墨','许安琪','马睿哲',
      '胡嘉怡','林书言','郭梓涵','何沐阳','高雨晴','罗晨曦',
      '梁思源','宋佳宁','唐宇轩','韩若彤','邓子昂','谢依诺',
      '曹景澄','潘雨萌','袁星辰','程可欣','姚亦航','薛清越')
  END,
  `email` = CASE
    WHEN `id` = 1 THEN 'admin@campus.local'
    WHEN `username` = 'Anwenche' THEN 'anwenche@campus.local'
    ELSE CONCAT('campus', LPAD(`id`, 6, '0'), '@campus.local')
  END,
  `phone` = CASE
    WHEN `id` = 1 THEN '18800000001'
    ELSE CONCAT('13', LPAD(MOD(`id`, 1000000000), 9, '0'))
  END,
  `department_id` = CASE
    WHEN `id` = 1 THEN 5
    WHEN `username` = 'Anwenche' THEN 1
    ELSE ELT(MOD(`id`, 5) + 1, 1, 2, 3, 4, 5)
  END,
  `position` = CASE
    WHEN `id` = 1 THEN '系统管理员'
    WHEN `username` = 'Anwenche' THEN '本科生'
    ELSE ELT(MOD(`id`, 9) + 1,
      '软件工程','计算机科学与技术','英语','金融学','视觉传达设计',
      '机械设计制造及其自动化','学生志愿者','社团负责人','学生助理')
  END,
  `avatar` = CONCAT('https://api.dicebear.com/7.x/avataaars/svg?seed=campus', `id`),
  `updated_at` = NOW()
WHERE (`id` BETWEEN 1 AND 115)
   OR `username` = 'Anwenche';

UPDATE `employee`
SET
  `department_id` = CASE
    WHEN `username` LIKE 'helper%' THEN 4
    WHEN `username` LIKE 'student%' THEN ELT(MOD(`id`, 4) + 1, 1, 2, 3, 5)
    ELSE `department_id`
  END,
  `position` = CASE
    WHEN `username` LIKE 'helper%' THEN '校园服务人员'
    WHEN `username` LIKE 'student%' THEN '本科生'
    ELSE `position`
  END,
  `updated_at` = NOW()
WHERE `id` BETWEEN 100001 AND 100080;

ALTER TABLE `attendance` MODIFY COLUMN `status` tinyint DEFAULT '0'
  COMMENT '0:缺勤 1:正常 2:迟到 3:已签退 4:请假';

DELETE FROM `attendance`;
ALTER TABLE `attendance` AUTO_INCREMENT = 1;

DROP TEMPORARY TABLE IF EXISTS `tmp_campus_attendance_people`;
CREATE TEMPORARY TABLE `tmp_campus_attendance_people` AS
SELECT (@campus_rn := @campus_rn + 1) AS `rn`, `seed`.`id`
FROM (
  SELECT `id`
  FROM `employee`
  WHERE `status` = 1
    AND (
      `id` BETWEEN 1 AND 115
      OR `id` BETWEEN 100001 AND 100080
      OR `username` = 'Anwenche'
    )
  ORDER BY `id`
  LIMIT 80
) `seed`
CROSS JOIN (SELECT @campus_rn := 0) `vars`;

DROP TEMPORARY TABLE IF EXISTS `tmp_campus_attendance_days`;
CREATE TEMPORARY TABLE `tmp_campus_attendance_days` (`n` INT PRIMARY KEY);
INSERT INTO `tmp_campus_attendance_days` (`n`) VALUES
(0),(1),(2),(3),(4),(5),(6),(7),(8),(9),
(10),(11),(12),(13),(14),(15),(16),(17),(18),(19),
(20),(21),(22),(23),(24),(25),(26),(27),(28),(29),
(30),(31),(32),(33),(34),(35),(36),(37),(38),(39),
(40),(41),(42),(43),(44),(45),(46),(47),(48),(49),
(50),(51),(52),(53),(54),(55),(56),(57),(58),(59),
(60),(61),(62),(63),(64),(65),(66),(67),(68),(69),
(70),(71),(72),(73),(74),(75),(76),(77),(78),(79),
(80),(81),(82),(83),(84),(85),(86),(87),(88),(89);

INSERT INTO `attendance` (`employee_id`, `date`, `check_in`, `check_out`, `status`, `remark`, `created_at`, `updated_at`)
SELECT
  `seed`.`employee_id`,
  `seed`.`sign_date`,
  CASE
    WHEN `seed`.`sign_status` IN (0, 4) THEN NULL
    WHEN `seed`.`sign_status` = 2 THEN DATE_ADD(CAST(`seed`.`sign_date` AS DATETIME), INTERVAL (545 + MOD(`seed`.`rn` * 13 + `seed`.`n`, 35)) MINUTE)
    ELSE DATE_ADD(CAST(`seed`.`sign_date` AS DATETIME), INTERVAL (515 + MOD(`seed`.`rn` * 17 + `seed`.`n`, 35)) MINUTE)
  END AS `check_in`,
  CASE
    WHEN `seed`.`sign_status` IN (0, 4) OR `seed`.`sign_date` = CURDATE() THEN NULL
    ELSE DATE_ADD(CAST(`seed`.`sign_date` AS DATETIME), INTERVAL (1030 + MOD(`seed`.`rn` * 19 + `seed`.`n`, 70)) MINUTE)
  END AS `check_out`,
  `seed`.`sign_status`,
  CONCAT(
    '类型:', `seed`.`sign_type`,
    '|活动:', `seed`.`activity_name`,
    '|地点:', `seed`.`location_name`,
    '|说明:', `seed`.`note_text`
  ) AS `remark`,
  NOW(),
  NOW()
FROM (
  SELECT
    `people`.`id` AS `employee_id`,
    `people`.`rn`,
    `days`.`n`,
    DATE_SUB(CURDATE(), INTERVAL `days`.`n` DAY) AS `sign_date`,
    CASE
      WHEN MOD(`people`.`rn` * 31 + `days`.`n`, 20) = 0 THEN 0
      WHEN MOD(`people`.`rn` * 17 + `days`.`n`, 13) = 0 THEN 4
      WHEN MOD(`people`.`rn` * 19 + `days`.`n`, 10) = 0 THEN 2
      WHEN MOD(`people`.`rn` * 23 + `days`.`n`, 50) = 0 THEN 3
      ELSE 1
    END AS `sign_status`,
    ELT(MOD(`people`.`rn` + `days`.`n`, 6) + 1,
      '课堂签到','课堂签到','讲座签到','志愿活动签到','社团例会签到','新生培训签到') AS `sign_type`,
    ELT(MOD(`people`.`rn` * 3 + `days`.`n`, 8) + 1,
      '高等数学课堂签到','软件工程课程签到','校园安全讲座签到','志愿服务活动签到',
      '社团例会签到','新生培训签到','英语听说课堂签到','创新创业讲座签到') AS `activity_name`,
    ELT(MOD(`people`.`rn` * 5 + `days`.`n`, 8) + 1,
      '第一教学楼A203','第二教学楼B305','图书馆报告厅','大学生活动中心',
      '志愿服务站','社团活动室','实训楼机房','操场看台区') AS `location_name`,
    ELT(MOD(`people`.`rn` * 7 + `days`.`n`, 6) + 1,
      '课程签到记录','活动签到记录','讲座现场签到','志愿服务签到','社团会议签到','培训签到记录') AS `note_text`
  FROM `tmp_campus_attendance_people` `people`
  JOIN `tmp_campus_attendance_days` `days`
    ON MOD(`people`.`rn` + `days`.`n`, 3) = 0
) `seed`;

DROP TEMPORARY TABLE IF EXISTS `tmp_campus_attendance_people`;
DROP TEMPORARY TABLE IF EXISTS `tmp_campus_attendance_days`;

COMMIT;
SET FOREIGN_KEY_CHECKS = 1;
