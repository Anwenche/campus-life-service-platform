# 本次优化记录

## 修改目标

完成校园便利服务平台的校园领域重构，去除企业员工管理系统痕迹，让页面、数据、接口文档和演示流程符合校园生活服务场景。

## 修改文件

- `csi-frontend/src/views/Layout.vue`
- `csi-frontend/src/views/AttendanceRecord.vue`
- `csi-frontend/src/views/AttendanceStats.vue`
- `csi-frontend/src/views/Employee.vue`
- `csi-frontend/src/views/Department.vue`
- `csi-frontend/src/views/PermissionManage.vue`
- `csi-frontend/src/api/attendance.ts`
- `csi-backend/src/main/java/com/anwenche/csi/controller/AttendanceController.java`
- `csi-backend/src/main/java/com/anwenche/csi/controller/EmployeeController.java`
- `csi-backend/src/main/java/com/anwenche/csi/controller/DepartmentController.java`
- `csi-backend/src/main/java/com/anwenche/csi/controller/PermissionController.java`
- `csi-backend/src/main/java/com/anwenche/csi/config/OpenApiConfig.java`
- `csi-backend/src/main/java/com/anwenche/csi/entity/Attendance.java`
- `csi-backend/src/main/java/com/anwenche/csi/entity/Department.java`
- `csi-backend/src/main/java/com/anwenche/csi/dto/response/AttendanceResponse.java`
- `csi-backend/src/main/java/com/anwenche/csi/service/AttendanceService.java`
- `csi-backend/src/main/java/com/anwenche/csi/service/impl/AttendanceServiceImpl.java`
- `csi-backend/src/main/java/com/anwenche/csi/mapper/AttendanceMapper.java`
- `csi-backend/sql/campus_attendance_data.sql`
- `csi-backend/sql/campus_content_replacement.sql`
- `csi-backend/sql/permission_extension.sql`
- `csi-backend/sql/csi_employee.sql`
- `csi-backend/sql/adjust_employee_department_positions.sql`
- `csi-backend/sql/refresh_attendance_records_for_all_employees.sql`
- `csi-backend/sql/backend_performance_indexes.sql`
- `csi-backend/CAMPUS_DOMAIN_AUDIT.md`
- `csi-backend/CAMPUS_DOMAIN_REFACTOR_REPORT.md`
- `csi-backend/CAMPUS_TERMINOLOGY_MAP.md`
- `csi-backend/CAMPUS_REFACTOR_REVIEW.md`
- `csi-backend/PERFORMANCE_DIFF.md`

## 修改内容

### 修改前

- 页面仍出现员工管理、部门管理、职位、考勤、上班时间、下班时间等企业化表达。
- 签到模块本质上还是员工出勤打卡展示。
- 初始化脚本和数据库转储包含企业组织、岗位和旧文章通告。
- 后端接口文档仍沿用员工系统说明。

### 修改后

- 页面展示统一改为校园用户、学院与组织、身份/专业、课堂签到、签到时间、签退时间。
- 签到模块新增校园语义字段，支持签到类型、活动名称、地点展示。
- SQL 数据替换为学院、校园组织、课程/讲座/志愿活动签到数据。
- 权限、通告、文章、评论和数据库转储同步校园化。
- 旧表名和接口路径保留为兼容层，避免破坏现有功能。

## 性能收益分析

- 本轮不是性能重构，主要收益是领域一致性和演示可信度。
- 保留已有分页、索引和缓存能力，没有引入新的大查询。
- 签到列表继续使用用户ID和日期索引，避免因为数据量增加导致查询明显变慢。
