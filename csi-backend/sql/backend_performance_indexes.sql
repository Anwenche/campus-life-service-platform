SET NAMES utf8mb4;
USE `csi_employee`;

DROP PROCEDURE IF EXISTS add_index_if_not_exists;
DELIMITER //
CREATE PROCEDURE add_index_if_not_exists(
  IN target_table VARCHAR(128),
  IN target_index VARCHAR(128),
  IN ddl_sql TEXT
)
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM INFORMATION_SCHEMA.STATISTICS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = target_table
      AND INDEX_NAME = target_index
  ) THEN
    SET @sql = ddl_sql;
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
  END IF;
END//
DELIMITER ;

-- 订单列表：普通用户按 user_id 查询并按 created_at 倒序展示。
CALL add_index_if_not_exists(
  'campus_service_order',
  'idx_order_user_time',
  'CREATE INDEX idx_order_user_time ON campus_service_order(user_id, created_at)'
);

-- 订单状态统计：管理员按 status 聚合，普通用户按 user_id/status 聚合。
CALL add_index_if_not_exists(
  'campus_service_order',
  'idx_order_status_time',
  'CREATE INDEX idx_order_status_time ON campus_service_order(status, created_at)'
);

-- 服务表已经存在 idx_category_status_sort(category,status,sort)，可覆盖服务分类、启用状态、排序查询。
-- campus_service_order 已存在 idx_service_status_time(service_id,status,created_at)，可覆盖服务详情统计。

-- 文章列表：按 status、created_at/id 排序查询发布文章。
CALL add_index_if_not_exists(
  'article',
  'idx_article_status_time',
  'CREATE INDEX idx_article_status_time ON article(status, created_at, id)'
);

-- 文章默认列表：兼容后台不传 status 的分页列表，减少 ORDER BY created_at/id filesort 风险。
CALL add_index_if_not_exists(
  'article',
  'idx_article_created_id',
  'CREATE INDEX idx_article_created_id ON article(created_at, id)'
);

-- 热门文章：按 status 过滤后依据 view_count、like_count 排序。
CALL add_index_if_not_exists(
  'article',
  'idx_article_hot',
  'CREATE INDEX idx_article_hot ON article(status, view_count, like_count)'
);

-- 通知公告：按 status 过滤并按 publish_time/created_at 展示最新公告。
CALL add_index_if_not_exists(
  'notice',
  'idx_notice_status_publish_time',
  'CREATE INDEX idx_notice_status_publish_time ON notice(status, publish_time, created_at)'
);

-- 评论列表：按 article_id 查询文章评论并按 created_at/id 排序。
CALL add_index_if_not_exists(
  'comment',
  'idx_comment_article_time',
  'CREATE INDEX idx_comment_article_time ON comment(article_id, created_at, id)'
);

-- 签到记录：按用户ID + 日期区间查询个人签到。
CALL add_index_if_not_exists(
  'attendance',
  'idx_attendance_employee_date',
  'CREATE INDEX idx_attendance_employee_date ON attendance(employee_id, date)'
);

-- 校园用户列表：学院/组织筛选 + 状态筛选 + id 排序。
CALL add_index_if_not_exists(
  'employee',
  'idx_employee_department_status_id',
  'CREATE INDEX idx_employee_department_status_id ON employee(department_id, status, id)'
);

DROP PROCEDURE IF EXISTS add_index_if_not_exists;
