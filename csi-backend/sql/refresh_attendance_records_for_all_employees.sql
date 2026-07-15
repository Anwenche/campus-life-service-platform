-- 重新生成校园签到样例数据，让签到记录覆盖校园用户表中的可用账号。
-- 更完整的 90 天数据请执行 campus_attendance_data.sql。

DELETE FROM attendance;
ALTER TABLE attendance AUTO_INCREMENT = 1;

INSERT INTO attendance (
  employee_id,
  date,
  check_in,
  check_out,
  status,
  remark,
  created_at,
  updated_at
)
SELECT
  e.id,
  sign_days.sign_date,
  CASE
    WHEN MOD(e.id, 17) = 0 THEN NULL
    WHEN MOD(e.id, 7) = 0 THEN CONCAT(sign_days.sign_date, ' 09:15:00')
    ELSE CONCAT(sign_days.sign_date, ' 08:55:00')
  END,
  CASE
    WHEN MOD(e.id, 17) = 0 THEN NULL
    WHEN sign_days.sign_date = CURDATE() THEN NULL
    ELSE CONCAT(sign_days.sign_date, ' 10:35:00')
  END,
  CASE
    WHEN MOD(e.id, 17) = 0 THEN 0
    WHEN MOD(e.id, 7) = 0 THEN 2
    WHEN MOD(e.id, 11) = 0 THEN 4
    ELSE 1
  END,
  CONCAT(
    '类型:',
    CASE MOD(e.id, 5)
      WHEN 0 THEN '软件工程课程签到'
      WHEN 1 THEN '校园安全讲座签到'
      WHEN 2 THEN '志愿服务活动签到'
      WHEN 3 THEN '社团例会签到'
      ELSE '高等数学课堂签到'
    END,
    '|活动:',
    CASE MOD(e.id, 5)
      WHEN 0 THEN '软件工程课程签到'
      WHEN 1 THEN '校园安全讲座签到'
      WHEN 2 THEN '志愿服务活动签到'
      WHEN 3 THEN '社团例会签到'
      ELSE '高等数学课堂签到'
    END,
    '|地点:',
    CASE MOD(e.id, 4)
      WHEN 0 THEN '第一教学楼A203'
      WHEN 1 THEN '图书馆报告厅'
      WHEN 2 THEN '青年志愿者服务站'
      ELSE '学生活动中心'
    END
  ),
  NOW(),
  NOW()
FROM employee e
CROSS JOIN (
  SELECT DATE_SUB(CURDATE(), INTERVAL 4 DAY) AS sign_date
  UNION ALL SELECT DATE_SUB(CURDATE(), INTERVAL 3 DAY)
  UNION ALL SELECT DATE_SUB(CURDATE(), INTERVAL 2 DAY)
  UNION ALL SELECT DATE_SUB(CURDATE(), INTERVAL 1 DAY)
  UNION ALL SELECT CURDATE()
) sign_days
WHERE e.status = 1;
