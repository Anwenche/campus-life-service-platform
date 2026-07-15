# 课堂签到验证结果

## 构建与测试

- 前端构建：`npm run build` 通过。
- 后端打包：`mvn -DskipTests package` 通过。
- 后端完整测试：`mvn test` 通过。
- 地理距离专项测试：`GeoDistanceServiceTests` 4 个用例全部通过。

## 数据库验证

已执行：

`mysql -uroot csi_employee < csi-backend/sql/attendance_realism_upgrade.sql`

验证结果：

- `attendance_session.mode` 字段存在。
- `attendance_record.distance_meters` 字段存在。
- 真实课堂签到演示数据共 3 条。
- 状态分布：`OPEN` 1 条，`SCHEDULED` 1 条，`CLOSED` 1 条。

## Redis缓存

执行过签到相关缓存清理命令，但本地 Redis 当前未启动：

`Could not connect to Redis at 127.0.0.1:6379: Connection refused`

本轮已将 Redisson 改为懒初始化，Redis 未启动不会再导致后端测试或应用启动失败。

## 页面验证

本轮完成的是代码、构建、数据库和单元测试验证。浏览器页面需要在后端和前端服务重新启动后继续人工检查：

- 学生立即签到。
- 教师发起签到。
- 签到记录。
- 出勤统计。
- 申诉处理。

