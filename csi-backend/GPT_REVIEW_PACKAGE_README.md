# GPT审查包说明

## 审查目标

这是校园服务平台第二阶段企业级性能优化后的审查包，重点用于让 GPT 或其他代码审查工具检查：

- Redis 缓存穿透保护
- Redis 缓存击穿保护
- Redis 缓存失效策略
- 首页聚合接口设计
- 后端监控与 Actuator 配置
- JMeter 性能测试体系
- 后端代码质量和可维护性

## 建议优先阅读

1. `CHANGELOG.md`：本轮修改了什么。
2. `PERFORMANCE_REVIEW.md`：本轮自查和潜在风险。
3. `PERFORMANCE_DIFF.md`：关键文件变化摘要。
4. `PERFORMANCE_TEST_REPORT.md`：性能测试设计和待补充结果。
5. `MONITORING_GUIDE.md`：监控接口和排查方法。

## 关键源码目录

- `src/main/java/com/anwenche/csi/service/cache/`
  - Redis key、TTL、缓存读写、空值缓存、同步加载保护。
- `src/main/java/com/anwenche/csi/service/HomeDashboardService.java`
  - 首页聚合接口的数据组装和缓存。
- `src/main/java/com/anwenche/csi/controller/HomeController.java`
  - `/api/home/dashboard` 聚合接口。
- `src/main/java/com/anwenche/csi/controller/CampusServiceController.java`
  - 服务列表、热门服务、分类缓存。
- `src/main/java/com/anwenche/csi/controller/CampusServiceOrderController.java`
  - 订单查询、订单统计、缓存失效。
- `src/main/resources/application.yaml`
  - Redis、HikariCP、Actuator 配置。
- `performance-test/`
  - JMeter 压测计划和运行说明。

## 已完成验证

- `mvn -q test`：通过。
- Spring Boot 后端启动：通过。
- `GET /actuator/health`：返回 `{"status":"UP"}`。
- `GET /api/home/dashboard`：返回首页聚合 JSON。

## 已知限制

- 本机未安装 JMeter，因此压测计划文件已生成，但真实压测结果需要安装 JMeter 后执行。
- Redis 当前按可选缓存设计处理；Redis 不可用时业务会降级查询 MySQL。
- 当前缓存击穿保护使用单 JVM 本地锁；如果后续部署多台后端实例，可升级为 Redis 分布式锁或 Redisson。
