# 本次代码变化摘要

## 文件：前端页面

修改类型：修改

关键变化：

- `Layout.vue`：菜单改为校园服务、校园通告、社区文章、课堂签到、学院与组织、校园用户。
- `AttendanceRecord.vue`：表格字段改为签到人、所属学院/组织、身份/专业、签到类型、活动名称、签到地点、签到时间、签退时间。
- `AttendanceStats.vue`：统计卡片和今日打卡改为校园签到语义。
- `Employee.vue`：页面展示改为校园用户管理，保留底层 `/employees` 接口。
- `Department.vue`：页面展示改为学院与组织管理，保留底层 `/departments` 接口。
- `PermissionManage.vue`：权限分配页面改为校园用户角色分配。

## 文件：后端控制器

修改类型：修改

关键变化：

- `AttendanceController.java`：接口文档改为校园签到。
- `EmployeeController.java`：接口文档改为校园用户。
- `DepartmentController.java`：接口文档改为学院与组织。
- `PermissionController.java`：权限说明改为用户角色。
- `OpenApiConfig.java`：接口文档标题改为校园便利服务平台。

## 文件：后端模型和服务

修改类型：修改

关键变化：

- `AttendanceResponse.java`：新增校园语义字段，并保留旧字段兼容前端。
- `AttendanceServiceImpl.java`：签到/签退逻辑文案改为校园签到，解析备注中的签到类型、活动和地点。
- `Attendance.java`、`Department.java`、`AttendanceService.java`、`AttendanceMapper.java`：补充兼容注释，说明旧表字段保留原因。

## 文件：SQL和演示数据

修改类型：新增/修改

关键变化：

- `campus_attendance_data.sql`：新增 90 天校园签到演示数据。
- `campus_content_replacement.sql`：替换通告、文章、评论和分类为校园内容。
- `permission_extension.sql`：权限初始化内容改为校园用户、学院与组织、课堂签到。
- `csi_employee.sql`：用当前校园化数据库重新导出。
- `adjust_employee_department_positions.sql`：改成校园用户学院和身份分配脚本。
- `refresh_attendance_records_for_all_employees.sql`：改成校园签到刷新脚本。

## 兼容性说明

- 未修改核心接口路径。
- 未删除原表。
- 未改高风险数据库字段名。
- 页面和 DTO 已使用校园语义，旧字段名仅作为内部兼容层。
