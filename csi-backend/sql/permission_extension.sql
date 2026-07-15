USE `csi_employee`;

CREATE TABLE IF NOT EXISTS `sys_role` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role_code` varchar(64) NOT NULL COMMENT '角色编码',
  `role_name` varchar(64) NOT NULL COMMENT '角色名称',
  `description` varchar(255) DEFAULT NULL COMMENT '角色说明',
  `sort` int DEFAULT 0 COMMENT '排序',
  `status` tinyint DEFAULT 1 COMMENT '状态:1启用,0禁用',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_code` (`role_code`),
  KEY `idx_status_sort` (`status`, `sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统角色表';

CREATE TABLE IF NOT EXISTS `sys_permission` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `permission_code` varchar(128) NOT NULL COMMENT '权限编码',
  `permission_name` varchar(64) NOT NULL COMMENT '权限名称',
  `module` varchar(64) NOT NULL COMMENT '所属模块',
  `description` varchar(255) DEFAULT NULL COMMENT '权限说明',
  `sort` int DEFAULT 0 COMMENT '排序',
  `status` tinyint DEFAULT 1 COMMENT '状态:1启用,0禁用',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_permission_code` (`permission_code`),
  KEY `idx_module_status_sort` (`module`, `status`, `sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统权限表';

CREATE TABLE IF NOT EXISTS `employee_role` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `employee_id` bigint NOT NULL COMMENT '校园用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_employee_role` (`employee_id`, `role_id`),
  KEY `idx_role_id` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='校园用户角色关系表';

CREATE TABLE IF NOT EXISTS `role_permission` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `permission_id` bigint NOT NULL COMMENT '权限ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_permission` (`role_id`, `permission_id`),
  KEY `idx_permission_id` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色权限关系表';

INSERT INTO `sys_role` (`role_code`, `role_name`, `description`, `sort`, `status`) VALUES
('ADMIN', '系统管理员', '拥有平台全部管理权限', 1, 1),
('SERVICE_PROVIDER', '校园服务人员', '可以接单和处理校园便利服务订单', 2, 1),
('TEACHER', '老师', '可以查看通知、文章、考勤和课堂签到相关内容', 3, 1),
('STUDENT', '普通学生', '可以浏览内容、提交校园服务订单、查看自己的订单', 4, 1)
ON DUPLICATE KEY UPDATE
  `role_name` = VALUES(`role_name`),
  `description` = VALUES(`description`),
  `sort` = VALUES(`sort`),
  `status` = VALUES(`status`);

INSERT INTO `sys_permission` (`permission_code`, `permission_name`, `module`, `description`, `sort`, `status`) VALUES
('system:permission:view', '查看权限配置', '系统权限', '查看角色、权限、用户角色关系', 1, 1),
('system:permission:assign', '分配用户角色', '系统权限', '给校园用户分配角色', 2, 1),
('system:employee:manage', '管理校园用户', '组织机构', '新增、修改、删除、禁用校园用户', 3, 1),
('system:department:manage', '管理学院与组织', '组织机构', '新增、修改、删除学院与组织', 4, 1),
('content:notice:manage', '管理通告', '内容中心', '发布、编辑、删除通知公告', 5, 1),
('content:article:manage', '管理文章', '内容中心', '审核、编辑、删除社区文章', 6, 1),
('attendance:manage', '管理签到', '课堂签到', '查看全部签到和处理签到数据', 7, 1),
('campus:service:view', '查看校园服务', '校园服务', '浏览校园便利服务项目', 8, 1),
('campus:service:manage', '管理校园服务', '校园服务', '新增、编辑、上下架校园服务项目', 9, 1),
('campus:order:create', '提交服务订单', '校园服务', '学生提交跑腿、报修、二手交易等订单', 10, 1),
('campus:order:view_own', '查看个人订单', '校园服务', '查看自己提交的校园服务订单', 11, 1),
('campus:order:accept', '接单处理', '校园服务', '校园服务人员接单和处理订单', 12, 1),
('campus:order:manage', '管理全部订单', '校园服务', '管理员查看和处理全部校园服务订单', 13, 1),
('campus:address:manage', '管理常用地址', '校园服务', '维护下单时使用的宿舍、教学楼等常用地址', 14, 1),
('campus:review:create', '提交服务评价', '校园服务', '订单完成后对校园便利服务进行评价', 15, 1),
('campus:review:view', '查看服务评价', '校园服务', '查看校园便利服务评价数据', 16, 1)
ON DUPLICATE KEY UPDATE
  `permission_name` = VALUES(`permission_name`),
  `module` = VALUES(`module`),
  `description` = VALUES(`description`),
  `sort` = VALUES(`sort`),
  `status` = VALUES(`status`);

INSERT IGNORE INTO `role_permission` (`role_id`, `permission_id`)
SELECT r.id, p.id
FROM `sys_role` r
JOIN `sys_permission` p
WHERE r.role_code = 'ADMIN';

INSERT IGNORE INTO `role_permission` (`role_id`, `permission_id`)
SELECT r.id, p.id
FROM `sys_role` r
JOIN `sys_permission` p ON p.permission_code IN (
  'campus:service:view',
  'campus:order:view_own',
  'campus:order:accept',
  'campus:review:view'
)
WHERE r.role_code = 'SERVICE_PROVIDER';

INSERT IGNORE INTO `role_permission` (`role_id`, `permission_id`)
SELECT r.id, p.id
FROM `sys_role` r
JOIN `sys_permission` p ON p.permission_code IN (
  'campus:service:view',
  'campus:order:create',
  'campus:order:view_own',
  'campus:address:manage',
  'campus:review:create',
  'campus:review:view'
)
WHERE r.role_code = 'STUDENT';

INSERT IGNORE INTO `role_permission` (`role_id`, `permission_id`)
SELECT r.id, p.id
FROM `sys_role` r
JOIN `sys_permission` p ON p.permission_code IN (
  'campus:service:view',
  'campus:order:create',
  'campus:order:view_own',
  'campus:address:manage',
  'campus:review:create',
  'campus:review:view',
  'attendance:manage'
)
WHERE r.role_code = 'TEACHER';

INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`)
SELECT e.id, r.id
FROM `employee` e
JOIN `sys_role` r ON r.role_code = 'ADMIN'
WHERE e.position LIKE '%管理员%'
   OR e.real_name LIKE '%管理员%'
   OR LOWER(e.position) = 'admin'
   OR LOWER(e.real_name) = 'admin';

INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`)
SELECT e.id, r.id
FROM `employee` e
JOIN `sys_role` r ON r.role_code = 'SERVICE_PROVIDER'
WHERE e.position LIKE '%配送%'
   OR e.position LIKE '%跑腿%'
   OR e.position LIKE '%服务%';

INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`)
SELECT e.id, r.id
FROM `employee` e
JOIN `sys_role` r ON r.role_code = 'TEACHER'
WHERE e.position LIKE '%老师%'
   OR e.position LIKE '%教师%';

INSERT IGNORE INTO `employee_role` (`employee_id`, `role_id`)
SELECT e.id, r.id
FROM `employee` e
JOIN `sys_role` r ON r.role_code = 'STUDENT'
LEFT JOIN `employee_role` er ON er.employee_id = e.id
WHERE er.id IS NULL;
