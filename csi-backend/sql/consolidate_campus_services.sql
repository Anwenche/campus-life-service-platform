USE `csi_employee`;

START TRANSACTION;

INSERT INTO `campus_service`
  (`id`, `name`, `category`, `description`, `base_price`, `cover_image`, `sort`, `status`, `created_at`, `updated_at`)
VALUES
  (1, '快递代取', '跑腿配送', '代取校园快递并送到宿舍楼下或约定地点。', 3.00, '/campus-content/campus-express.jpg', 1, 1, NOW(), NOW()),
  (2, '食堂代买', '跑腿配送', '帮同学购买餐食或日用品并送到约定地点。', 4.00, '/campus-content/campus-canteen.jpg', 2, 1, NOW(), NOW()),
  (3, '校园报修', '生活服务', '宿舍门锁、水电、网络等问题在线提交，便于后勤跟进。', 0.00, '/campus-content/campus-dorm.jpg', 3, 1, NOW(), NOW()),
  (4, '二手交易', '二手交易', '发布教材、数码配件、生活用品等闲置交易需求。', 0.00, '/campus-content/campus-market.jpg', 4, 1, NOW(), NOW()),
  (5, '学习互助', '学习服务', '课程资料、作业思路和复习搭子等学习互助。', 0.00, '/campus-content/campus-study.jpg', 5, 1, NOW(), NOW()),
  (6, '打印装订', '校园代办', '资料打印、装订和简单文印事项代办。', 2.00, '/campus-content/campus-library.jpg', 6, 1, NOW(), NOW()),
  (7, '校园事务代办', '校园代办', '表格递交、活动报名提醒等校园事务协助。', 3.00, '/campus-content/campus-volunteer.jpg', 7, 1, NOW(), NOW()),
  (8, '失物招领', '生活服务', '发布或查看校园卡、书包、水杯等失物线索。', 0.00, '/campus-content/campus-stadium.jpg', 8, 1, NOW(), NOW())
ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `category` = VALUES(`category`),
  `description` = VALUES(`description`),
  `base_price` = VALUES(`base_price`),
  `cover_image` = VALUES(`cover_image`),
  `sort` = VALUES(`sort`),
  `status` = VALUES(`status`),
  `updated_at` = NOW();

UPDATE `campus_service_order` o
JOIN `campus_service` s ON o.`service_id` = s.`id`
SET o.`service_id` = CASE
  WHEN s.`category` = '快递代取'
    OR s.`name` LIKE '%快递%'
    OR s.`name` LIKE '%送件%' THEN 1
  WHEN s.`category` = '食堂帮买'
    OR s.`name` LIKE '%食堂%'
    OR s.`name` LIKE '%餐%'
    OR s.`name` LIKE '%夜宵%'
    OR s.`name` LIKE '%便利店%' THEN 2
  WHEN s.`category` = '宿舍报修'
    OR s.`name` LIKE '%报修%'
    OR s.`name` LIKE '%水电%'
    OR s.`name` LIKE '%门锁%'
    OR s.`name` LIKE '%网络%'
    OR s.`name` LIKE '%空调%' THEN 3
  WHEN s.`category` = '二手交易'
    OR s.`name` LIKE '%转让%'
    OR s.`name` LIKE '%闲置%' THEN 4
  WHEN s.`category` = '学习互助'
    OR s.`name` LIKE '%学习%'
    OR s.`name` LIKE '%资料%'
    OR s.`name` LIKE '%答疑%'
    OR s.`name` LIKE '%考研%'
    OR s.`name` LIKE '%四六级%' THEN 5
  WHEN s.`name` LIKE '%打印%'
    OR s.`name` LIKE '%装订%' THEN 6
  WHEN s.`category` = '校园代办'
    OR s.`name` LIKE '%递交%'
    OR s.`name` LIKE '%报名%'
    OR s.`name` LIKE '%事务%'
    OR s.`name` LIKE '%咨询%' THEN 7
  ELSE o.`service_id`
END,
o.`updated_at` = NOW()
WHERE s.`id` NOT IN (1, 2, 3, 4, 5, 6, 7, 8);

UPDATE `campus_service_review` r
JOIN `campus_service` s ON r.`service_id` = s.`id`
SET r.`service_id` = CASE
  WHEN s.`category` = '快递代取'
    OR s.`name` LIKE '%快递%'
    OR s.`name` LIKE '%送件%' THEN 1
  WHEN s.`category` = '食堂帮买'
    OR s.`name` LIKE '%食堂%'
    OR s.`name` LIKE '%餐%'
    OR s.`name` LIKE '%夜宵%'
    OR s.`name` LIKE '%便利店%' THEN 2
  WHEN s.`category` = '宿舍报修'
    OR s.`name` LIKE '%报修%'
    OR s.`name` LIKE '%水电%'
    OR s.`name` LIKE '%门锁%'
    OR s.`name` LIKE '%网络%'
    OR s.`name` LIKE '%空调%' THEN 3
  WHEN s.`category` = '二手交易'
    OR s.`name` LIKE '%转让%'
    OR s.`name` LIKE '%闲置%' THEN 4
  WHEN s.`category` = '学习互助'
    OR s.`name` LIKE '%学习%'
    OR s.`name` LIKE '%资料%'
    OR s.`name` LIKE '%答疑%'
    OR s.`name` LIKE '%考研%'
    OR s.`name` LIKE '%四六级%' THEN 5
  WHEN s.`name` LIKE '%打印%'
    OR s.`name` LIKE '%装订%' THEN 6
  WHEN s.`category` = '校园代办'
    OR s.`name` LIKE '%递交%'
    OR s.`name` LIKE '%报名%'
    OR s.`name` LIKE '%事务%'
    OR s.`name` LIKE '%咨询%' THEN 7
  ELSE r.`service_id`
END,
r.`updated_at` = NOW()
WHERE s.`id` NOT IN (1, 2, 3, 4, 5, 6, 7, 8);

DELETE FROM `campus_service`
WHERE `id` BETWEEN 200001 AND 200060;

COMMIT;
