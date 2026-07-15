START TRANSACTION;

DROP PROCEDURE IF EXISTS add_attendance_column;
DELIMITER //
CREATE PROCEDURE add_attendance_column(IN table_name_value VARCHAR(64), IN column_name_value VARCHAR(64), IN column_definition TEXT)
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

DROP PROCEDURE IF EXISTS add_attendance_index;
DELIMITER //
CREATE PROCEDURE add_attendance_index(IN table_name_value VARCHAR(64), IN index_name_value VARCHAR(64), IN index_definition TEXT)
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

CALL add_attendance_column('attendance_session', 'title', 'title VARCHAR(120) NULL AFTER session_name');
CALL add_attendance_column('attendance_session', 'mode', 'mode VARCHAR(30) NOT NULL DEFAULT ''LOCATION_AND_CODE'' AFTER title');
CALL add_attendance_column('attendance_session', 'dynamic_code_hash', 'dynamic_code_hash VARCHAR(128) NULL AFTER sign_code');
CALL add_attendance_column('attendance_session', 'code_expire_time', 'code_expire_time DATETIME NULL AFTER dynamic_code_hash');
CALL add_attendance_column('attendance_session', 'code_refresh_seconds', 'code_refresh_seconds INT NOT NULL DEFAULT 60 AFTER code_expire_time');
CALL add_attendance_column('attendance_session', 'location_name', 'location_name VARCHAR(120) NULL AFTER location');
CALL add_attendance_column('attendance_session', 'latitude', 'latitude DECIMAL(10,7) NULL AFTER location_name');
CALL add_attendance_column('attendance_session', 'longitude', 'longitude DECIMAL(10,7) NULL AFTER latitude');
CALL add_attendance_column('attendance_session', 'allowed_radius_meters', 'allowed_radius_meters INT NOT NULL DEFAULT 100 AFTER longitude');
CALL add_attendance_column('attendance_session', 'required_accuracy_meters', 'required_accuracy_meters INT NOT NULL DEFAULT 80 AFTER allowed_radius_meters');
CALL add_attendance_column('attendance_session', 'normal_deadline', 'normal_deadline DATETIME NULL AFTER start_time');
CALL add_attendance_column('attendance_session', 'late_deadline', 'late_deadline DATETIME NULL AFTER normal_deadline');
CALL add_attendance_column('attendance_session', 'allow_makeup', 'allow_makeup TINYINT(1) NOT NULL DEFAULT 1 AFTER status');

CALL add_attendance_column('attendance_record', 'sign_time', 'sign_time DATETIME NULL AFTER student_id');
CALL add_attendance_column('attendance_record', 'latitude', 'latitude DECIMAL(10,7) NULL AFTER sign_out_time');
CALL add_attendance_column('attendance_record', 'longitude', 'longitude DECIMAL(10,7) NULL AFTER latitude');
CALL add_attendance_column('attendance_record', 'accuracy', 'accuracy DECIMAL(8,2) NULL AFTER longitude');
CALL add_attendance_column('attendance_record', 'distance_meters', 'distance_meters DECIMAL(8,2) NULL AFTER accuracy');
CALL add_attendance_column('attendance_record', 'ip_address', 'ip_address VARCHAR(64) NULL AFTER distance_meters');
CALL add_attendance_column('attendance_record', 'device_fingerprint_hash', 'device_fingerprint_hash VARCHAR(128) NULL AFTER ip_address');
CALL add_attendance_column('attendance_record', 'verification_method', 'verification_method VARCHAR(30) NULL AFTER device_fingerprint_hash');
CALL add_attendance_column('attendance_record', 'modified_by', 'modified_by BIGINT NULL AFTER remark');
CALL add_attendance_column('attendance_record', 'modified_reason', 'modified_reason VARCHAR(500) NULL AFTER modified_by');

ALTER TABLE attendance_session MODIFY COLUMN sign_code VARCHAR(20) NULL;
ALTER TABLE attendance_session MODIFY COLUMN status VARCHAR(20) NOT NULL DEFAULT 'OPEN';

UPDATE attendance_session
SET status = CASE
  WHEN status IN ('1', 'OPEN') THEN 'OPEN'
  WHEN status IN ('0', 'CLOSED') THEN 'CLOSED'
  WHEN status IN ('2', 'SCHEDULED') THEN 'SCHEDULED'
  ELSE status
END;

UPDATE attendance_session
SET title = COALESCE(title, session_name),
    mode = COALESCE(NULLIF(mode, ''), 'LOCATION_AND_CODE'),
    location_name = COALESCE(location_name, location, '教学楼'),
    latitude = COALESCE(latitude, 20.0600210),
    longitude = COALESCE(longitude, 110.3311900),
    allowed_radius_meters = COALESCE(allowed_radius_meters, 100),
    required_accuracy_meters = COALESCE(required_accuracy_meters, 80),
    normal_deadline = COALESCE(normal_deadline, DATE_ADD(start_time, INTERVAL 10 MINUTE)),
    late_deadline = COALESCE(late_deadline, DATE_ADD(start_time, INTERVAL 20 MINUTE)),
    end_time = COALESCE(end_time, DATE_ADD(start_time, INTERVAL 30 MINUTE)),
    code_refresh_seconds = COALESCE(code_refresh_seconds, 60),
    allow_makeup = COALESCE(allow_makeup, 1);

UPDATE attendance_record
SET status = CASE
  WHEN status = 'PENDING' THEN 'PENDING_REVIEW'
  ELSE status
END,
    sign_time = COALESCE(sign_time, sign_in_time),
    verification_method = COALESCE(verification_method, 'LOCATION_AND_CODE');

CALL add_attendance_index('attendance_session', 'idx_session_course_status_time', 'INDEX idx_session_course_status_time (course_id, status, start_time)');
CALL add_attendance_index('attendance_record', 'idx_record_session_student', 'UNIQUE KEY idx_record_session_student (session_id, student_id)');
CALL add_attendance_index('attendance_record', 'idx_record_course_student_time', 'INDEX idx_record_course_student_time (course_id, student_id, sign_time)');

INSERT INTO course (course_name, course_code, college_name, semester, student_count, sign_count, average_attendance_rate, status)
VALUES
  ('金融学导论', 'FIN-2026-01', '经济管理学院', '2026春季学期', 0, 0, 0.0, 1),
  ('大学生心理健康', 'PSY-2026-01', '学生工作处', '2026春季学期', 0, 0, 0.0, 1),
  ('青年志愿服务活动', 'VOL-2026-01', '校团委', '2026春季学期', 0, 0, 0.0, 1)
ON DUPLICATE KEY UPDATE
  course_name = VALUES(course_name),
  college_name = VALUES(college_name),
  semester = VALUES(semester),
  status = 1;

INSERT INTO course_teacher (course_id, teacher_id, teacher_role)
SELECT c.id, e.id, '主讲教师'
FROM course c
JOIN employee e ON e.id = (
  SELECT MIN(id) FROM employee WHERE position LIKE '%教师%' OR position LIKE '%管理员%'
)
WHERE c.course_code IN ('FIN-2026-01', 'PSY-2026-01', 'VOL-2026-01')
ON DUPLICATE KEY UPDATE teacher_role = VALUES(teacher_role);

INSERT INTO course_enrollment (course_id, student_id, status, joined_at)
SELECT c.id, e.id, 1, DATE_SUB(NOW(), INTERVAL MOD(e.id, 60) DAY)
FROM course c
JOIN employee e ON e.id IN (
  SELECT id FROM (
    SELECT id FROM employee
    WHERE username <> 'admin'
    ORDER BY id
    LIMIT 20
  ) student_seed
)
WHERE c.course_code IN ('FIN-2026-01', 'PSY-2026-01', 'VOL-2026-01')
ON DUPLICATE KEY UPDATE status = 1;

DELETE s
FROM attendance_session s
JOIN course c ON c.id = s.course_id
WHERE c.course_code IN ('FIN-2026-01', 'PSY-2026-01', 'VOL-2026-01')
  AND s.title LIKE '真实课堂签到演示%';

INSERT INTO attendance_session (
  course_id, session_name, title, mode, sign_code, location, location_name,
  latitude, longitude, allowed_radius_meters, required_accuracy_meters,
  start_time, normal_deadline, late_deadline, end_time, status,
  allow_makeup, created_by
)
SELECT c.id,
       CONCAT(c.course_name, ' 签到'),
       CONCAT('真实课堂签到演示-', c.course_name),
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN 'LOCATION_AND_CODE'
         WHEN c.course_code = 'PSY-2026-01' THEN 'LOCATION'
         ELSE 'CODE'
       END,
       NULL,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN '经管楼C305'
         WHEN c.course_code = 'PSY-2026-01' THEN '综合楼A201'
         ELSE '学生活动中心'
       END,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN '经管楼C305'
         WHEN c.course_code = 'PSY-2026-01' THEN '综合楼A201'
         ELSE '学生活动中心'
       END,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN 20.0600210
         WHEN c.course_code = 'PSY-2026-01' THEN 20.0615210
         ELSE 20.0593210
       END,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN 110.3311900
         WHEN c.course_code = 'PSY-2026-01' THEN 110.3324900
         ELSE 110.3307000
       END,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN 100
         WHEN c.course_code = 'PSY-2026-01' THEN 120
         ELSE 200
       END,
       80,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN DATE_SUB(NOW(), INTERVAL 5 MINUTE)
         WHEN c.course_code = 'PSY-2026-01' THEN DATE_ADD(NOW(), INTERVAL 1 DAY)
         ELSE DATE_SUB(NOW(), INTERVAL 40 MINUTE)
       END,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN DATE_ADD(NOW(), INTERVAL 5 MINUTE)
         WHEN c.course_code = 'PSY-2026-01' THEN DATE_ADD(DATE_ADD(NOW(), INTERVAL 1 DAY), INTERVAL 10 MINUTE)
         ELSE DATE_SUB(NOW(), INTERVAL 30 MINUTE)
       END,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN DATE_ADD(NOW(), INTERVAL 15 MINUTE)
         WHEN c.course_code = 'PSY-2026-01' THEN DATE_ADD(DATE_ADD(NOW(), INTERVAL 1 DAY), INTERVAL 20 MINUTE)
         ELSE DATE_SUB(NOW(), INTERVAL 20 MINUTE)
       END,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN DATE_ADD(NOW(), INTERVAL 25 MINUTE)
         WHEN c.course_code = 'PSY-2026-01' THEN DATE_ADD(DATE_ADD(NOW(), INTERVAL 1 DAY), INTERVAL 30 MINUTE)
         ELSE DATE_SUB(NOW(), INTERVAL 10 MINUTE)
       END,
       CASE
         WHEN c.course_code = 'FIN-2026-01' THEN 'OPEN'
         WHEN c.course_code = 'PSY-2026-01' THEN 'SCHEDULED'
         ELSE 'CLOSED'
       END,
       1,
       ct.teacher_id
FROM course c
JOIN course_teacher ct ON ct.course_id = c.id
WHERE c.course_code IN ('FIN-2026-01', 'PSY-2026-01', 'VOL-2026-01');

DROP PROCEDURE IF EXISTS add_attendance_index;
DROP PROCEDURE IF EXISTS add_attendance_column;

COMMIT;
