# Phase5 企业级稳定性 Code Review

## 已完成优化

### Redis 缓存锁

已将热点缓存加载从本地锁升级为 Redisson 分布式锁。核心方法是 `RedisCacheService.getOrLoadSynchronized`，现在会使用 `RLock` 控制缓存 miss 后的数据库加载过程。

锁设计：

- 等待锁时间：300ms
- 自动释放时间：5s
- finally 中判断 `isHeldByCurrentThread()` 后释放锁
- 获取锁失败、线程中断、Redisson 异常时进入降级路径

### 服务统计缓存

`CampusServiceStatsCache` 原来使用本地 `statsLoadLock`。现在改为通过批量统计 key 获取分布式锁，再双重检查 Redis，最后批量查询 MySQL 并写入单服务统计缓存。

### 首页异步线程池监控

已新增 `/actuator/homeAsyncExecutor`，可查看：

- corePoolSize
- maxPoolSize
- poolSize
- activeCount
- queueSize
- completedTaskCount
- largestPoolSize

压测后指标显示：

- activeCount：0
- queueSize：0
- completedTaskCount：240344
- largestPoolSize：8

说明首页异步任务没有出现队列堆积。

### 接口限流

已对以下接口增加保护：

- `/api/home/dashboard`
- `/api/campus-services`

实现方式：

- Redis 固定窗口计数
- Redis 失败时本地窗口兜底
- 超限返回 HTTP 429

默认阈值较宽松，不影响正常课堂演示和普通用户访问。

### 异常降级

首页模块异步加载增加 `exceptionally` 兜底。某个模块失败时返回空列表或空 Map，避免首页整体 500。

## 发现潜在问题

### 1. 当前限流不是严格分布式 Token Bucket

当前实现是 Redis 固定窗口计数，足够满足课程项目和常见保护需求，但不是严格平滑的 Token Bucket。窗口切换瞬间理论上会允许更多请求。

影响：
低。默认阈值偏宽松，主要作为保护层。

后续建议：
如果进入更高强度压测，可以升级为 Lua 脚本 Token Bucket 或 Bucket4j Redis 集成。

### 2. Redisson 锁失败时会降级执行加载逻辑

为了保证系统可用性，获取锁失败时会短暂等待后走 fallback。极端情况下仍可能出现少量并发数据库访问。

影响：
中低。该策略优先保证系统可用，不让接口因为锁异常直接失败。

后续建议：
如果部署多实例并承受真实高并发，可以将 fallback 改为“等待缓存回填后返回旧值或空值”，进一步降低数据库压力。

### 3. 首页降级可能隐藏局部模块异常

首页某个模块失败后会返回空结构，前端不会直接报错。这提高了可用性，但需要通过日志和监控及时发现问题。

影响：
低。已有日志记录。

后续建议：
可增加业务告警或错误计数指标。

## 稳定性测试检查

测试场景：

- 接口：`GET /api/home/dashboard`
- 并发用户：100
- 持续时间：10 分钟
- 受控吞吐：约 6000 次/分钟

测试结果：

- 样本数：60085
- 平均响应：1.44ms
- 最大响应：91ms
- P90：2ms
- P95：3ms
- TPS：100.15
- 错误率：0%

JVM 和连接池观察：

- JVM used memory：约 166.55MB -> 247.90MB
- GC pause：42 次，总耗时 0.166s
- live threads：88
- Hikari active connections：0
- Hikari pending connections：0

结论：
本轮稳定性压测没有出现接口错误、线程池堆积或数据库连接等待。

## 下一步建议

- 增加限流触发专项测试，验证 429 响应是否符合预期。
- 将首页、服务列表、订单列表分别做 10 分钟稳定性测试。
- 如果后续老师要求 Docker 部署，可以增加 Redis、MySQL、后端、前端的 `docker-compose.yml`。
- 如果要继续企业化，可以补充接口错误率、缓存命中率和限流次数的 Micrometer 指标。
