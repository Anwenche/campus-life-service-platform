# 校园服务平台后端性能优化报告

## 1. 优化前存在的问题

1. 部分列表接口虽然已经分页，但没有统一 pageSize 上限，数据量增长后可能被一次性请求拖慢。
2. 文章列表和通知列表在组装返回数据时，每条记录都会单独查询作者或分类，存在 N+1 查询问题。
3. 文章评论接口 `/api/comments/article/{articleId}` 原来直接返回指定文章的全部评论，评论量大时容易造成慢查询和大响应。
4. 校园服务列表需要展示订单数、评价数、平均评分，原来每次都实时访问 MySQL 聚合，首页和服务大厅频繁刷新时会增加数据库压力。
5. 订单统计接口原来按状态多次 `selectCount`，一次统计需要多次访问数据库。
6. 数据库索引对部分新查询场景覆盖不够，例如文章按发布时间排序、评论按文章分页、考勤按员工和日期区间查询。
7. 后端缺少接口耗时日志和健康指标，不方便后续压测和排查慢接口。

## 2. 修改文件列表

- `pom.xml`
- `src/main/resources/application.yaml`
- `src/main/java/com/anwenche/csi/config/MyBatisPlusConfig.java`
- `src/main/java/com/anwenche/csi/config/RedisConfig.java`
- `src/main/java/com/anwenche/csi/config/ApiPerformanceLoggingAspect.java`
- `src/main/java/com/anwenche/csi/util/PageUtils.java`
- `src/main/java/com/anwenche/csi/service/cache/RedisCacheService.java`
- `src/main/java/com/anwenche/csi/service/cache/CampusServiceStatsCache.java`
- `src/main/java/com/anwenche/csi/controller/CampusServiceController.java`
- `src/main/java/com/anwenche/csi/controller/CampusServiceOrderController.java`
- `src/main/java/com/anwenche/csi/controller/CampusServiceReviewController.java`
- `src/main/java/com/anwenche/csi/controller/ArticleController.java`
- `src/main/java/com/anwenche/csi/controller/NoticeController.java`
- `src/main/java/com/anwenche/csi/controller/CommentController.java`
- `src/main/java/com/anwenche/csi/controller/EmployeeController.java`
- `src/main/java/com/anwenche/csi/controller/DepartmentController.java`
- `src/main/java/com/anwenche/csi/controller/AttendanceController.java`
- `src/main/java/com/anwenche/csi/controller/CampusAddressController.java`
- `sql/backend_performance_indexes.sql`

## 3. 使用的优化方案

### 3.1 统一分页保护

新增 `PageUtils`，统一处理 `pageNum`、`pageSize` 和首页 limit：

- 默认 `pageNum = 1`
- 默认 `pageSize = 10`
- 最大 `pageSize = 100`
- 首页推荐类接口最大 `limit = 20`

同时在 MyBatis Plus 分页插件中设置 `maxLimit = 100`，形成 Controller 和分页插件双层保护。

### 3.2 批量查询解决 N+1

文章列表：

- 原来每篇文章调用一次 `employeeMapper.selectById`
- 原来每篇文章调用一次 `categoryMapper.selectById`
- 现在先收集 `authorId` 和 `categoryId`
- 使用 `selectBatchIds`
- 再通过 `Map<Long, Employee>` 和 `Map<Long, ArticleCategory>` 组装返回值

通知列表：

- 原来每条通知调用一次作者查询
- 现在批量查询作者后 Map 组装

订单和评价列表原本已经使用批量查询方式，本次保留并继续使用。

### 3.3 Redis 缓存服务统计

新增缓存 Key：

```text
campus:service:stats:{serviceId}
```

缓存内容：

```json
{
  "orderCount": 10,
  "reviewCount": 4,
  "avgRating": 4.8
}
```

过期时间：5 分钟。

执行流程：

1. 查询服务列表或详情时，先从 Redis 读取服务统计。
2. Redis 没有命中时，批量查询 MySQL。
3. 查询完成后写入 Redis。
4. 新增订单或新增评价后，删除对应服务的统计缓存。

### 3.4 首页和分类缓存

新增缓存：

- `campus:service:hot:{limit}`：热门校园服务，3 分钟过期。
- `campus:service:categories`：校园服务分类，10 分钟过期。
- `campus:home:order-stats:admin`：管理员首页订单统计，1 分钟过期。
- `campus:home:order-stats:user:{userId}`：用户首页订单统计，1 分钟过期。

服务或订单发生变化后，会主动清理相关缓存。

### 3.5 订单统计聚合优化

订单统计由多次 `selectCount` 改为一次：

```sql
SELECT status, COUNT(*) AS metric_count
FROM campus_service_order
GROUP BY status;
```

普通用户会附加：

```sql
WHERE user_id = ?
```

返回结构仍然保持：

- `total`
- `pending`
- `processing`
- `finished`
- `canceled`

### 3.6 数据库索引优化

新增 `sql/backend_performance_indexes.sql`，使用可重复执行的存储过程方式创建索引。

重点索引：

- `campus_service_order(user_id, created_at)`
- `campus_service_order(status, created_at)`
- `article(status, created_at, id)`
- `article(status, view_count, like_count)`
- `notice(status, publish_time, created_at)`
- `comment(article_id, created_at, id)`
- `attendance(employee_id, date)`
- `employee(department_id, status, id)`

没有重复增加服务表 `category/status` 索引，因为原 SQL 中已有：

```sql
idx_category_status_sort(category, status, sort)
```

### 3.7 接口监控和健康指标

新增 Spring Boot Actuator：

- `/actuator/health`
- `/actuator/metrics`

新增 AOP 接口耗时日志：

```text
GET /api/campus-services cost 85ms
POST /api/campus-service-orders/page cost 120ms
```

后续做压力测试时，可以快速定位慢接口。

### 3.8 HikariCP 连接池优化

调整连接池参数：

- `maximum-pool-size: 20`
- `minimum-idle: 5`
- `connection-timeout: 10000`
- `validation-timeout: 3000`

避免连接池设置过大导致数据库连接资源浪费，也避免坏连接长时间阻塞请求。

## 4. 性能收益分析

1. 分页上限可以避免大表一次性加载，降低接口响应时间和内存压力。
2. N+1 改为批量查询后，文章/通知列表从“一页 N 条就查 N+1 次”降为固定少量查询。
3. Redis 缓存服务统计后，首页和服务大厅反复刷新时，不再频繁聚合订单和评价表。
4. 订单统计由多次 Count 改为一次 Group By，数据库访问次数明显减少。
5. 复合索引让常用筛选和排序更容易命中索引，减少全表扫描。
6. AOP 耗时日志和 Actuator 让系统具备基础可观测性，方便后续压测和问题定位。

## 5. 企业场景说明

企业级后端不只是“功能能跑”，还要考虑数据量增长后的稳定性。本次优化遵循以下原则：

- 列表必须分页，避免大响应拖垮接口。
- 关联数据尽量批量查询，避免循环查库。
- 高频统计使用缓存，降低数据库压力。
- 索引按真实查询场景设计，不盲目添加。
- 接口耗时可观测，方便后续压测和调优。
- 连接池参数适中，兼顾并发能力和数据库资源占用。

## 6. 兼容性说明

本次优化没有改变已有接口路径，也没有删除已有功能。

保持不变：

- 原有分页接口返回字段不变。
- 评论文章列表接口仍返回数组，只是内部增加分页保护。
- 订单统计接口返回字段不变。
- 服务列表返回字段不变。

新增能力：

- `/api/campus-services/hot`
- `/api/campus-services/categories`
- `/actuator/health`
- `/actuator/metrics`

Redis 未启动时，请求会降级走数据库，并输出 warning 日志，不会直接破坏业务接口。
