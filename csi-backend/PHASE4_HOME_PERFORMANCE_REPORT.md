# Phase 4-1 首页聚合接口性能报告

## 测试目标

本阶段重点优化 `/api/home/dashboard` 首页聚合接口。Phase3 报告显示首页接口平均响应和 P95 明显高于其他接口，主要风险来自多个数据源串行加载、整体缓存粒度偏粗、请求日志和 SQL 控制台输出对压测结果有干扰。

本轮优化目标是不改变接口路径、返回结构和前端调用方式，把首页接口改成企业项目里常见的并行聚合 + 模块化缓存设计。

## 测试环境

|项目|内容|
|-|-|
|CPU|Apple M2 Pro|
|内存|16GB|
|Java版本|17.0.19|
|Spring Boot版本|3.3.1|
|MyBatis Plus版本|3.5.7|
|MySQL版本|9.6.0|
|Redis版本|8.8.0|
|JMeter版本|5.6.3|
|后端启动配置|`spring-boot.run.profiles=perf`|

## 优化内容

1. 首页数据并行查询：`HomeDashboardService` 使用 `CompletableFuture` 并行加载服务、统计、公告、分类四块数据。
2. 专用线程池：新增 `homeAsyncExecutor`，避免直接使用 `ForkJoinPool.commonPool()`。
3. 缓存拆分：把原来的首页整体缓存拆为 `campus:home:services`、`campus:home:notices`、`campus:home:statistics`、`campus:home:categories`。
4. 缓存命中统计：`RedisCacheService` 记录 hit/miss 次数，并提供 debug 级命中日志。
5. Redis 类型转换修复：处理 Redis 反序列化后 POJO 变成 `LinkedHashMap` 的情况，避免缓存读取失败。
6. 生产/性能环境关闭 SQL 控制台输出：`StdOutImpl` 移到 `application-dev.yml`，`perf` 环境不启用。
7. 请求日志降噪：高频请求不再使用 `System.out.println`，接口耗时日志改为慢接口 info、普通接口 debug。

## 压测配置

|项目|配置|
|-|-|
|测试脚本|`performance-test/campus-service-phase4-home.jmx`|
|测试接口|`GET /api/home/dashboard`|
|并发用户|100|
|持续时间|60秒|
|Ramp-up|10秒|
|结果文件|`performance-test/results/campus-service-phase4-home.jtl`|

## 性能结果

Phase3 基线来自上一阶段混合接口压测中的首页接口采样；Phase4 结果来自本轮首页接口专项压测。两者不是完全同一个压测场景，但可以作为首页优化前后的参考对比。

|阶段|并发|样本数|平均响应(ms)|最大响应(ms)|P90(ms)|P95(ms)|TPS|错误率|
|-|-|-|-|-|-|-|-|-|
|Phase3 首页采样|100|13218|334.49|2242|670|776|212.60|0.00%|
|Phase4 首页专项|100|605542|8.96|38|11|11|10097.92|0.00%|

## 性能收益分析

- 平均响应从 `334.49ms` 降到 `8.96ms`，首页热路径响应明显变快。
- P95 从 `776ms` 降到 `11ms`，长尾延迟被压下来了。
- 最大响应从 `2242ms` 降到 `38ms`，波动明显降低。
- TPS 从 `212.60` 提升到 `10097.92`，说明首页热缓存场景下吞吐能力提升明显。
- 错误率保持 `0.00%`，说明线程池调整后 100 并发下没有再出现任务拒绝导致的 500。

## 过程发现的问题

第一次 Phase4 压测时，`homeAsyncExecutor` 的队列容量为 100，100 并发下每个首页请求会提交多个异步任务，出现了 `TaskRejectedException`。后续调整为：

- corePoolSize: 8
- maxPoolSize: 16
- queueCapacity: 500
- RejectedExecutionHandler: `CallerRunsPolicy`

这样线程仍然是有上限的，队列满时不会直接抛错，而是回退到请求线程执行，保证稳定性优先。

同时还发现 Redis 中的服务统计缓存反序列化后是 `LinkedHashMap`，直接 `type.cast()` 会失败。本轮已改为通过 `ObjectMapper.convertValue()` 做类型转换。

## 结论

首页接口已经从“串行聚合 + 粗粒度缓存”升级为“并行聚合 + 模块化缓存 + 专用线程池”的实现方式。当前测试结果表明，在本地 100 并发、60 秒首页专项压测下，接口响应稳定，错误率为 0，可以作为后续答辩中“性能优化有数据证明”的核心材料。
