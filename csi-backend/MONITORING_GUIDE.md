# 后端监控使用说明

## 1. Actuator基础接口

项目已开启 Spring Boot Actuator，并暴露：

- `/actuator/health`
- `/actuator/metrics`

健康检查：

```bash
curl http://localhost:8080/actuator/health
```

本轮验证结果：

```json
{"status":"UP"}
```

指标列表：

```bash
curl http://localhost:8080/actuator/metrics
```

## 2. HTTP请求耗时

查看 HTTP 请求指标：

```bash
curl http://localhost:8080/actuator/metrics/http.server.requests
```

也可以结合已有 AOP 日志查看接口耗时：

```text
GET /api/home/dashboard cost 85ms
GET /api/campus-services cost 35ms
```

本轮 JMeter 结果显示，首页聚合接口 P95 为 `776ms`，后续应重点观察该接口的耗时分布。

## 3. JVM指标

常用 JVM 指标：

```bash
curl http://localhost:8080/actuator/metrics/jvm.memory.used
curl http://localhost:8080/actuator/metrics/jvm.threads.live
curl http://localhost:8080/actuator/metrics/jvm.gc.pause
```

用途：

- 判断内存是否持续上涨。
- 判断线程数是否异常增加。
- 判断垃圾回收是否频繁或耗时过长。

## 4. 数据库连接池状态

HikariCP 常用指标：

```bash
curl http://localhost:8080/actuator/metrics/hikaricp.connections
curl http://localhost:8080/actuator/metrics/hikaricp.connections.active
curl http://localhost:8080/actuator/metrics/hikaricp.connections.idle
curl http://localhost:8080/actuator/metrics/hikaricp.connections.pending
curl http://localhost:8080/actuator/metrics/hikaricp.connections.max
```

判断方法：

- `active` 长时间接近最大连接数：数据库压力较大。
- `pending` 大于 0：线程在等待数据库连接，需要检查慢 SQL 或连接池参数。
- `idle` 长期过高：连接池可能设置过大。

## 5. Redis监控建议

当前项目中 Redis 是缓存增强能力，不是主业务启动的强依赖。Redis 不可用时接口会降级查询 MySQL。

本轮 Redis 验证：

```bash
redis-cli ping
PONG
```

后续建议关注：

- Redis 是否可用。
- 热点缓存 key 是否频繁失效。
- 首页聚合接口是否命中缓存。
- 空值缓存数量是否异常。

## 6. Phase 3压测观察重点

压测时建议同时观察：

- `/actuator/metrics/http.server.requests`
- `/actuator/metrics/hikaricp.connections.active`
- `/actuator/metrics/hikaricp.connections.pending`
- `/actuator/metrics/jvm.memory.used`
- 控制台 AOP 接口耗时日志

如果首页接口响应慢，优先检查：

1. Redis 是否可用。
2. `/api/home/dashboard` 是否命中缓存。
3. 首页内部订单统计 SQL 是否走索引。
4. HikariCP 是否出现连接等待。
5. MyBatis SQL 控制台输出是否影响压测结果。
