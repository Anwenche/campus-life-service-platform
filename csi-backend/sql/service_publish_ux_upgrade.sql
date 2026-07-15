START TRANSACTION;

DROP PROCEDURE IF EXISTS add_service_publish_column;
DELIMITER //
CREATE PROCEDURE add_service_publish_column(IN table_name_value VARCHAR(64), IN column_name_value VARCHAR(64), IN column_definition TEXT)
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = table_name_value
      AND COLUMN_NAME = column_name_value
  ) THEN
    SET @ddl = CONCAT('ALTER TABLE ', table_name_value, ' ADD COLUMN ', column_definition);
    PREPARE stmt FROM @ddl;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
  END IF;
END//
DELIMITER ;

DROP PROCEDURE IF EXISTS add_service_publish_index;
DELIMITER //
CREATE PROCEDURE add_service_publish_index(IN table_name_value VARCHAR(64), IN index_name_value VARCHAR(64), IN index_definition TEXT)
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM information_schema.STATISTICS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = table_name_value
      AND INDEX_NAME = index_name_value
  ) THEN
    SET @ddl = CONCAT('ALTER TABLE ', table_name_value, ' ADD ', index_definition);
    PREPARE stmt FROM @ddl;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
  END IF;
END//
DELIMITER ;

CALL add_service_publish_column('campus_address', 'campus_name', 'campus_name VARCHAR(80) NULL AFTER contact_phone');
CALL add_service_publish_column('campus_address', 'address_tag', 'address_tag VARCHAR(40) NULL AFTER detail_address');
CALL add_service_publish_column('campus_address', 'usage_count', 'usage_count INT NOT NULL DEFAULT 0 AFTER is_default');
CALL add_service_publish_column('campus_address', 'last_used_at', 'last_used_at DATETIME NULL AFTER usage_count');

CALL add_service_publish_column('campus_service_order', 'pickup_address_id', 'pickup_address_id BIGINT NULL AFTER description');
CALL add_service_publish_column('campus_service_order', 'delivery_address_id', 'delivery_address_id BIGINT NULL AFTER pickup_address_id');
CALL add_service_publish_column('campus_service_order', 'time_preference', 'time_preference VARCHAR(40) NULL AFTER appointment_time');
CALL add_service_publish_column('campus_service_order', 'service_payload', 'service_payload JSON NULL AFTER time_preference');

UPDATE campus_address
SET campus_name = COALESCE(campus_name, '主校区'),
    address_tag = COALESCE(address_tag, CASE WHEN is_default = 1 THEN '默认地址' ELSE '常用地址' END),
    usage_count = COALESCE(usage_count, 0)
WHERE status = 1;

CALL add_service_publish_index('campus_address', 'idx_address_user_usage', 'INDEX idx_address_user_usage (user_id, status, is_default, usage_count, last_used_at)');
CALL add_service_publish_index('campus_service_order', 'idx_order_user_service_time', 'INDEX idx_order_user_service_time (user_id, service_id, created_at)');
CALL add_service_publish_index('campus_service_order', 'idx_order_address', 'INDEX idx_order_address (pickup_address_id, delivery_address_id)');

DROP PROCEDURE IF EXISTS add_service_publish_column;
DROP PROCEDURE IF EXISTS add_service_publish_index;

COMMIT;
