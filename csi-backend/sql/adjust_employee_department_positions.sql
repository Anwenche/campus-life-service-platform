-- 调整校园用户所属学院、组织和身份信息。
-- 保留历史表名 employee / department，仅把展示数据统一为校园领域。

UPDATE department
SET name = CASE id
  WHEN 1 THEN '计算机学院'
  WHEN 2 THEN '外国语学院'
  WHEN 3 THEN '经济管理学院'
  WHEN 4 THEN '后勤服务中心'
  WHEN 5 THEN '校团委'
  ELSE name
END,
updated_at = NOW()
WHERE id BETWEEN 1 AND 5;

UPDATE employee
SET
  department_id = CASE
    WHEN id = 1 THEN 5
    WHEN MOD(id, 5) = 1 THEN 1
    WHEN MOD(id, 5) = 2 THEN 2
    WHEN MOD(id, 5) = 3 THEN 3
    WHEN MOD(id, 5) = 4 THEN 4
    ELSE 5
  END,
  position = CASE
    WHEN id = 1 THEN '系统管理员'
    WHEN MOD(id, 12) IN (0, 1, 2) THEN '软件工程'
    WHEN MOD(id, 12) IN (3, 4) THEN '英语'
    WHEN MOD(id, 12) IN (5, 6) THEN '金融学'
    WHEN MOD(id, 12) IN (7, 8) THEN '校园服务人员'
    WHEN MOD(id, 12) = 9 THEN '学生志愿者'
    WHEN MOD(id, 12) = 10 THEN '社团负责人'
    ELSE '学生助理'
  END,
  updated_at = NOW()
WHERE id BETWEEN 1 AND 107;
