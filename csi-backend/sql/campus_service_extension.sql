SET NAMES utf8mb4;
USE `csi_employee`;

CREATE TABLE IF NOT EXISTS `campus_service` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `base_price` decimal(10,2) DEFAULT 0.00,
  `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort` int DEFAULT 0,
  `status` tinyint DEFAULT 1 COMMENT '0:停用 1:启用',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_category_status_sort` (`category`, `status`, `sort`),
  KEY `idx_status_sort` (`status`, `sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `campus_service_order` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_no` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `assignee_id` bigint DEFAULT NULL,
  `title` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(800) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pickup_address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `delivery_address` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contact_phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `appointment_time` datetime DEFAULT NULL,
  `fee` decimal(10,2) DEFAULT 0.00,
  `status` tinyint DEFAULT 1 COMMENT '0:已取消 1:待接单 2:进行中 3:已完成',
  `remark` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_user_status_time` (`user_id`, `status`, `created_at`),
  KEY `idx_service_status_time` (`service_id`, `status`, `created_at`),
  KEY `idx_assignee_status_time` (`assignee_id`, `status`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `campus_service` (`id`, `name`, `category`, `description`, `base_price`, `cover_image`, `sort`, `status`)
VALUES
  (1, '快递代取', '跑腿配送', '从校门口、快递站或宿舍楼下代取包裹并送达指定位置。', 3.00, 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?w=500', 1, 1),
  (2, '食堂代买', '跑腿配送', '帮同学从食堂、便利店购买餐食或日用品并送达。', 4.00, 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=500', 2, 1),
  (3, '校园报修', '生活服务', '宿舍门锁、水电、网络等问题在线提交，方便后续处理。', 0.00, 'https://images.unsplash.com/photo-1581090464777-f3220bbe1b8b?w=500', 3, 1),
  (4, '二手交易登记', '二手交易', '发布教材、数码配件、生活用品等闲置物品交易需求。', 0.00, 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=500', 4, 1),
  (5, '课堂签到协助', '学习服务', '课堂签到、活动签到、会议签到等轻量化提醒和记录服务。', 0.00, 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=500', 5, 1)
ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `category` = VALUES(`category`),
  `description` = VALUES(`description`),
  `base_price` = VALUES(`base_price`),
  `cover_image` = VALUES(`cover_image`),
  `sort` = VALUES(`sort`),
  `status` = VALUES(`status`);

INSERT INTO `campus_service_order`
  (`order_no`, `service_id`, `user_id`, `assignee_id`, `title`, `description`, `pickup_address`, `delivery_address`, `contact_phone`, `appointment_time`, `fee`, `status`, `remark`)
SELECT 'CS202607090001', 1, 2, 1, '帮取快递到3号宿舍楼', '快递较重，麻烦送到宿舍楼大厅。', '东门快递站', '3号宿舍楼大厅', '13800138001', '2026-07-09 18:30:00', 3.00, 2, '管理员已接单'
WHERE NOT EXISTS (SELECT 1 FROM `campus_service_order` WHERE `order_no` = 'CS202607090001');

INSERT INTO `campus_service_order`
  (`order_no`, `service_id`, `user_id`, `assignee_id`, `title`, `description`, `pickup_address`, `delivery_address`, `contact_phone`, `appointment_time`, `fee`, `status`, `remark`)
SELECT 'CS202607090002', 3, 3, NULL, '宿舍网络不稳定', '晚上网络经常断开，希望安排检查。', '2号宿舍楼407', '2号宿舍楼407', '13800138002', '2026-07-10 10:00:00', 0.00, 1, NULL
WHERE NOT EXISTS (SELECT 1 FROM `campus_service_order` WHERE `order_no` = 'CS202607090002');
