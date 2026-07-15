# 校园领域术语映射

| 历史概念 | 当前展示概念 | 说明 |
| --- | --- | --- |
| employee | 校园用户 / 学生 / 服务人员 / 签到人 | 代码和表名暂保留，页面按场景展示 |
| employeeId | 用户ID / 签到人ID | DTO 增加 `userId` 兼容字段 |
| department | 学院 / 校园组织 / 管理单位 | 页面改为学院与组织管理 |
| departmentId | 学院/组织ID | API字段保留，前端展示为所属学院/组织 |
| position | 身份 / 专业 / 角色 | 页面统一显示身份/专业 |
| attendance | 课堂签到 / 活动签到 / 讲座签到 | 菜单改为课堂签到 |
| checkIn | 签到时间 | DTO 增加 `signInTime` |
| checkOut | 签退时间 | DTO 增加 `signOutTime` |
| HR | 学生工作处 / 校团委 / 校园服务中心 | 演示数据已替换 |
| company | 学校 / 校园 / 平台 | 页面和内容已替换 |

## 兼容说明

旧字段名不直接改名，是为了避免破坏：

- MyBatis Plus 实体映射
- 前端已有接口路径
- 权限表和登录关系
- 老师后续代码继续接入

后续如果要做完全物理重构，可以单独设计数据库迁移，把 `employee` 迁移为 `campus_user`，把 `department` 迁移为 `campus_organization`。
