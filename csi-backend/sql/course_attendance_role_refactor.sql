START TRANSACTION;

UPDATE employee
SET password = 'admin123', status = 1
WHERE username = 'admin';

CREATE TABLE IF NOT EXISTS course (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  course_name VARCHAR(100) NOT NULL,
  course_code VARCHAR(50) NOT NULL UNIQUE,
  college_name VARCHAR(100) NOT NULL,
  semester VARCHAR(50) NOT NULL,
  student_count INT DEFAULT 0,
  sign_count INT DEFAULT 0,
  average_attendance_rate DECIMAL(5,1) DEFAULT 0.0,
  status TINYINT DEFAULT 1 COMMENT '1启用 0停用 2归档',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_course_code_status (course_code, status),
  INDEX idx_course_college_semester (college_name, semester)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS course_teacher (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  course_id BIGINT NOT NULL,
  teacher_id BIGINT NOT NULL,
  teacher_role VARCHAR(30) DEFAULT '主讲教师',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_course_teacher (course_id, teacher_id),
  INDEX idx_teacher_course (teacher_id, course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS course_enrollment (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  course_id BIGINT NOT NULL,
  student_id BIGINT NOT NULL,
  status TINYINT DEFAULT 1 COMMENT '1已加入 0待审核 2已退出',
  joined_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uk_course_student (course_id, student_id),
  INDEX idx_student_course (student_id, course_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS attendance_session (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  course_id BIGINT NOT NULL,
  session_name VARCHAR(120) NOT NULL,
  sign_code VARCHAR(20) NOT NULL,
  location VARCHAR(120) NOT NULL,
  start_time DATETIME NOT NULL,
  end_time DATETIME NULL,
  status TINYINT DEFAULT 1 COMMENT '1进行中 0已结束',
  created_by BIGINT NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_session_course_time (course_id, start_time),
  INDEX idx_session_status_time (status, start_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS attendance_record (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  session_id BIGINT NOT NULL,
  course_id BIGINT NOT NULL,
  student_id BIGINT NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'PENDING_REVIEW',
  sign_in_time DATETIME NULL,
  sign_out_time DATETIME NULL,
  remark VARCHAR(255) NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_session_student (session_id, student_id),
  INDEX idx_record_student_time (student_id, sign_in_time),
  INDEX idx_record_course_status (course_id, status),
  INDEX idx_record_session_status (session_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS attendance_appeal (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  record_id BIGINT NOT NULL,
  course_id BIGINT NOT NULL,
  student_id BIGINT NOT NULL,
  reason VARCHAR(500) NOT NULL,
  evidence VARCHAR(255) NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
  reply VARCHAR(500) NULL,
  handled_by BIGINT NULL,
  handled_at DATETIME NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_appeal_course_status (course_id, status),
  INDEX idx_appeal_student_status (student_id, status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS attendance_operation_log (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  operator_id BIGINT NOT NULL,
  record_id BIGINT NOT NULL,
  course_id BIGINT NOT NULL,
  action VARCHAR(50) NOT NULL,
  reason VARCHAR(500) NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_attendance_log_course_time (course_id, created_at),
  INDEX idx_attendance_log_operator_time (operator_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO sys_permission (permission_code, permission_name, module, description, sort, status)
VALUES
  ('attendance:student', '学生签到', '课程签到', '学生查看自己的课程和签到记录', 10, 1),
  ('attendance:teacher', '教师签到管理', '课程签到', '教师管理自己负责的课程签到', 20, 1),
  ('attendance:admin', '课程签到治理', '课程签到', '管理员查看课程级签到治理数据', 30, 1),
  ('attendance:record:override', '签到记录修正', '课程签到', '带原因修正课程签到记录', 40, 1)
ON DUPLICATE KEY UPDATE permission_name = VALUES(permission_name), module = VALUES(module), description = VALUES(description), status = 1;

INSERT INTO role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM sys_role r
JOIN sys_permission p ON p.permission_code = 'attendance:student'
WHERE r.role_code = 'STUDENT'
ON DUPLICATE KEY UPDATE role_id = VALUES(role_id);

INSERT INTO role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM sys_role r
JOIN sys_permission p ON p.permission_code IN ('attendance:teacher', 'attendance:record:override', 'campus:service:view', 'campus:order:create', 'campus:order:view_own', 'campus:address:manage', 'campus:review:create', 'campus:review:view')
WHERE r.role_code = 'TEACHER'
ON DUPLICATE KEY UPDATE role_id = VALUES(role_id);

INSERT INTO role_permission (role_id, permission_id)
SELECT r.id, p.id
FROM sys_role r
JOIN sys_permission p ON p.permission_code IN ('attendance:admin', 'attendance:record:override')
WHERE r.role_code = 'ADMIN'
ON DUPLICATE KEY UPDATE role_id = VALUES(role_id);

INSERT INTO employee (id, username, password, real_name, email, phone, avatar, department_id, position, status)
VALUES
  (200001, 'teacher_cai', '123456', '蔡明远', 'teacher_cai@campus.local', '13910002001', '/images/avatars/avatar-01.webp', 1, '教师', 1),
  (200002, 'teacher_lin', '123456', '林若晴', 'teacher_lin@campus.local', '13910002002', '/images/avatars/avatar-02.webp', 2, '教师', 1),
  (200003, 'teacher_zhou', '123456', '周启航', 'teacher_zhou@campus.local', '13910002003', '/images/avatars/avatar-03.webp', 3, '教师', 1),
  (200004, 'teacher_xu', '123456', '许嘉宁', 'teacher_xu@campus.local', '13910002004', '/images/avatars/avatar-04.webp', 5, '教师', 1)
ON DUPLICATE KEY UPDATE real_name = VALUES(real_name), department_id = VALUES(department_id), position = VALUES(position), status = 1;

INSERT INTO employee_role (employee_id, role_id)
SELECT e.id, r.id
FROM employee e
JOIN sys_role r ON r.role_code = 'TEACHER'
WHERE e.id IN (200001, 200002, 200003, 200004)
ON DUPLICATE KEY UPDATE role_id = VALUES(role_id);

DELETE FROM attendance_operation_log;
DELETE FROM attendance_appeal;
DELETE FROM attendance_record;
DELETE FROM attendance_session;
DELETE FROM course_enrollment;
DELETE FROM course_teacher;
DELETE FROM course;

INSERT INTO course (course_name, course_code, college_name, semester, status)
VALUES
  ('软件工程课程签到', 'SE-2026-01', '计算机学院', '2025-2026学年第二学期', 1),
  ('高等数学课堂签到', 'MATH-2026-02', '计算机学院', '2025-2026学年第二学期', 1),
  ('英语视听说课堂签到', 'ENG-2026-03', '外国语学院', '2025-2026学年第二学期', 1),
  ('金融学导论课堂签到', 'FIN-2026-04', '经济管理学院', '2025-2026学年第二学期', 1),
  ('校园安全讲座签到', 'SAFE-2026-05', '学生工作处', '2025-2026学年第二学期', 1),
  ('青年志愿服务活动签到', 'VOL-2026-06', '校团委', '2025-2026学年第二学期', 1),
  ('社团负责人例会签到', 'CLUB-2026-07', '校团委', '2025-2026学年第二学期', 1),
  ('新生培训签到', 'NEW-2026-08', '学生工作处', '2025-2026学年第二学期', 0);

INSERT INTO course_teacher (course_id, teacher_id, teacher_role)
SELECT id, 200001, '主讲教师' FROM course WHERE course_code IN ('SE-2026-01', 'MATH-2026-02')
UNION ALL
SELECT id, 200002, '主讲教师' FROM course WHERE course_code = 'ENG-2026-03'
UNION ALL
SELECT id, 200003, '主讲教师' FROM course WHERE course_code = 'FIN-2026-04'
UNION ALL
SELECT id, 200004, '主讲教师' FROM course WHERE course_code IN ('SAFE-2026-05', 'VOL-2026-06', 'CLUB-2026-07', 'NEW-2026-08')
UNION ALL
SELECT id, 200001, '协同教师' FROM course WHERE course_code = 'SAFE-2026-05';

INSERT INTO course_enrollment (course_id, student_id, status, joined_at)
SELECT c.id, e.id, 1, DATE_SUB(NOW(), INTERVAL MOD(e.id, 45) DAY)
FROM course c
JOIN employee e ON e.id BETWEEN 2 AND 80
WHERE c.course_code IN ('SE-2026-01', 'MATH-2026-02')
  AND e.department_id = 1;

INSERT INTO course_enrollment (course_id, student_id, status, joined_at)
SELECT c.id, e.id, 1, DATE_SUB(NOW(), INTERVAL MOD(e.id, 45) DAY)
FROM course c
JOIN employee e ON e.id BETWEEN 2 AND 80
WHERE c.course_code = 'ENG-2026-03'
  AND e.department_id = 2;

INSERT INTO course_enrollment (course_id, student_id, status, joined_at)
SELECT c.id, e.id, 1, DATE_SUB(NOW(), INTERVAL MOD(e.id, 45) DAY)
FROM course c
JOIN employee e ON e.id BETWEEN 2 AND 80
WHERE c.course_code = 'FIN-2026-04'
  AND e.department_id = 3;

INSERT INTO course_enrollment (course_id, student_id, status, joined_at)
SELECT c.id, e.id, 1, DATE_SUB(NOW(), INTERVAL MOD(e.id, 45) DAY)
FROM course c
JOIN employee e ON e.id BETWEEN 2 AND 100
WHERE c.course_code IN ('SAFE-2026-05', 'VOL-2026-06', 'CLUB-2026-07')
  AND MOD(e.id, 3) <> 0;

INSERT INTO attendance_session (course_id, session_name, sign_code, location, start_time, end_time, status, created_by)
SELECT c.id, CONCAT(c.course_name, ' 第', n.n, '次'), CONCAT('S', LPAD(c.id, 2, '0'), n.n), 
       CASE
         WHEN c.college_name = '计算机学院' THEN '明德楼A203'
         WHEN c.college_name = '外国语学院' THEN '外语楼B101'
         WHEN c.college_name = '经济管理学院' THEN '经管楼C305'
         ELSE '学生活动中心'
       END,
       DATE_SUB(DATE_ADD(CURRENT_DATE, INTERVAL 9 HOUR), INTERVAL (n.n * 9 + c.id) DAY),
       DATE_SUB(DATE_ADD(CURRENT_DATE, INTERVAL 11 HOUR), INTERVAL (n.n * 9 + c.id) DAY),
       IF(n.n = 1, 1, 0),
       ct.teacher_id
FROM course c
JOIN course_teacher ct ON ct.course_id = c.id AND ct.teacher_role = '主讲教师'
JOIN (SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4) n
WHERE c.status = 1;

INSERT INTO attendance_record (session_id, course_id, student_id, status, sign_in_time, sign_out_time, remark)
SELECT s.id,
       s.course_id,
       ce.student_id,
       CASE
         WHEN MOD(ce.student_id + s.id, 20) IN (0) THEN 'ABSENT'
         WHEN MOD(ce.student_id + s.id, 20) IN (1, 2) THEN 'LEAVE'
         WHEN MOD(ce.student_id + s.id, 20) IN (3, 4) THEN 'LATE'
         WHEN MOD(ce.student_id + s.id, 20) IN (5) THEN 'EXCUSED'
         ELSE 'PRESENT'
       END,
       CASE
         WHEN MOD(ce.student_id + s.id, 20) = 0 THEN NULL
         WHEN MOD(ce.student_id + s.id, 20) IN (3, 4) THEN DATE_ADD(s.start_time, INTERVAL (12 + MOD(ce.student_id, 15)) MINUTE)
         ELSE DATE_ADD(s.start_time, INTERVAL MOD(ce.student_id, 8) MINUTE)
       END,
       CASE
         WHEN MOD(ce.student_id + s.id, 20) = 0 THEN NULL
         ELSE DATE_ADD(s.end_time, INTERVAL MOD(ce.student_id, 6) MINUTE)
       END,
       CASE
         WHEN MOD(ce.student_id + s.id, 20) = 0 THEN '未在签到时间内完成签到'
         WHEN MOD(ce.student_id + s.id, 20) IN (1, 2) THEN '已提交请假说明'
         WHEN MOD(ce.student_id + s.id, 20) IN (3, 4) THEN '超过签到开始时间'
         ELSE '课堂签到记录'
       END
FROM attendance_session s
JOIN course_enrollment ce ON ce.course_id = s.course_id AND ce.status = 1;

INSERT INTO attendance_appeal (record_id, course_id, student_id, reason, evidence, status, reply, handled_by, handled_at)
SELECT r.id,
       r.course_id,
       r.student_id,
       CASE
         WHEN r.status = 'ABSENT' THEN '当天网络异常，进入教室后未能及时提交签到，申请补签。'
         ELSE '已提前向老师说明情况，申请调整为请假。'
       END,
       NULL,
       CASE WHEN MOD(r.student_id + r.id, 2) = 0 THEN 'PENDING' ELSE 'EXCUSED' END,
       CASE WHEN MOD(r.student_id + r.id, 2) = 0 THEN NULL ELSE '情况属实，已调整记录。' END,
       CASE WHEN MOD(r.student_id + r.id, 2) = 0 THEN NULL ELSE ct.teacher_id END,
       CASE WHEN MOD(r.student_id + r.id, 2) = 0 THEN NULL ELSE DATE_ADD(r.created_at, INTERVAL 1 DAY) END
FROM attendance_record r
JOIN course_teacher ct ON ct.course_id = r.course_id AND ct.teacher_role = '主讲教师'
WHERE r.status IN ('ABSENT', 'LEAVE')
LIMIT 30;

UPDATE course c
SET student_count = (
      SELECT COUNT(*) FROM course_enrollment ce WHERE ce.course_id = c.id AND ce.status = 1
    ),
    sign_count = (
      SELECT COUNT(*) FROM attendance_session s WHERE s.course_id = c.id
    ),
    average_attendance_rate = COALESCE((
      SELECT ROUND(SUM(CASE WHEN r.status IN ('PRESENT', 'LATE', 'EXCUSED') THEN 1 ELSE 0 END) * 100 / COUNT(*), 1)
      FROM attendance_record r
      WHERE r.course_id = c.id
    ), 0);

COMMIT;
