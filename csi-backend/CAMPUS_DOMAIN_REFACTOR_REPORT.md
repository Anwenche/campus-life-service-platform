# 校园领域重构报告

## 修改目标

将原有偏企业员工管理的表达，重构为真实校园便利服务平台表达，同时保留登录、权限、订单、服务、文章、通告和签到功能。

## 主要改动

- 前端菜单校园化：校园用户管理、学院与组织、课堂签到、校园通告、社区文章。
- 签到模块校园化：记录页和统计页改为签到人、签到时间、签退时间、签到类型、活动名称、签到地点。
- 用户和组织页面校园化：员工/部门/职位改为校园用户、学院与组织、身份/专业。
- 后端接口文档校园化：Controller 的 Knife4j 标签和说明改为校园语义。
- DTO兼容增强：`AttendanceResponse` 增加校园语义字段，同时保留历史字段。
- 演示数据校园化：替换学院、身份、签到活动、通告、文章、评论和权限显示数据。
- SQL脚本校园化：更新初始化脚本、权限脚本、签到脚本、索引说明和数据库转储。

## 数据库处理

- 已执行 `campus_content_replacement.sql`。
- 已执行 `campus_attendance_data.sql`。
- 已执行 `permission_extension.sql`。
- 已清理 Redis 中 `campus:*`、`*attendance*`、`*employee*`、`*department*` 相关缓存。
- 已用当前数据库重新导出 `csi-backend/sql/csi_employee.sql`。

## 保留兼容项

- 表名：`employee`、`department`、`attendance`
- 字段名：`employee_id`、`department_id`、`position`、`check_in`、`check_out`
- 接口路径：`/api/employees`、`/api/departments`、`/api/attendances`

这些名称目前作为内部兼容层保留，页面和接口文档不再按企业系统解释。

## 校园签到数据

- 生成 2400 条签到记录。
- 覆盖最近 90 天。
- 状态分布接近：正常 75%、迟到 10%、请假 8%、缺勤 5%、已签退少量补充。
- `remark` 中写入签到类型、活动名称和签到地点，由后端 DTO 映射为前端展示字段。

## 验证结论

源码和 SQL 中旧中文企业词已完成清理；英文历史标识保留为兼容层，需要后续物理重构时再迁移。
