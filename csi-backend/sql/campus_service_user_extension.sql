SET NAMES utf8mb4;
USE `csi_employee`;

CREATE TABLE IF NOT EXISTS `campus_address` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `contact_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系人',
  `contact_phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '联系电话',
  `building` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '楼栋',
  `room_no` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '房间号',
  `detail_address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '详细地址',
  `is_default` tinyint DEFAULT 0 COMMENT '是否默认地址',
  `status` tinyint DEFAULT 1 COMMENT '状态:1启用,0删除',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_default_status` (`user_id`, `is_default`, `status`),
  KEY `idx_user_status_updated` (`user_id`, `status`, `updated_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='校园服务常用地址表';

CREATE TABLE IF NOT EXISTS `campus_service_review` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `service_id` bigint NOT NULL COMMENT '服务ID',
  `user_id` bigint NOT NULL COMMENT '评价用户ID',
  `assignee_id` bigint DEFAULT NULL COMMENT '处理人ID',
  `rating` tinyint NOT NULL COMMENT '评分:1-5',
  `content` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评价内容',
  `status` tinyint DEFAULT 1 COMMENT '状态:1有效,0删除',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_review` (`order_id`),
  KEY `idx_service_status_time` (`service_id`, `status`, `created_at`),
  KEY `idx_user_status_time` (`user_id`, `status`, `created_at`),
  KEY `idx_assignee_status_time` (`assignee_id`, `status`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='校园服务评价表';

INSERT INTO `campus_address`
  (`user_id`, `contact_name`, `contact_phone`, `building`, `room_no`, `detail_address`, `is_default`, `status`)
SELECT e.id, COALESCE(e.real_name, e.username), COALESCE(e.phone, '13800138000'), '3号宿舍楼', '305', '3号宿舍楼305室', 1, 1
FROM `employee` e
WHERE e.id = 2
  AND NOT EXISTS (
    SELECT 1 FROM `campus_address` ca
    WHERE ca.user_id = e.id AND ca.detail_address = '3号宿舍楼305室'
  );

INSERT INTO `campus_address`
  (`user_id`, `contact_name`, `contact_phone`, `building`, `room_no`, `detail_address`, `is_default`, `status`)
SELECT e.id, COALESCE(e.real_name, e.username), COALESCE(e.phone, '13800138001'), '教学楼A区', '201', '教学楼A区201教室门口', 1, 1
FROM `employee` e
WHERE e.id = 3
  AND NOT EXISTS (
    SELECT 1 FROM `campus_address` ca
    WHERE ca.user_id = e.id AND ca.detail_address = '教学楼A区201教室门口'
  );
