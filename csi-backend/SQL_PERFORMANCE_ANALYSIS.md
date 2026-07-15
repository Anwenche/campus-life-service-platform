# SQL性能分析报告

本报告基于 MySQL `EXPLAIN` 输出整理。原始结果位于：

- `performance-test/results/sql-explain/before_indexes.txt`
- `performance-test/results/sql-explain/after_indexes.txt`
- `performance-test/results/sql-explain/traditional_after_indexes.txt`

## 1. 服务查询

## SQL

```sql
SELECT id, name, category, description, base_price, cover_image, sort, status, created_at, updated_at
FROM campus_service
WHERE status = 1
ORDER BY sort ASC, created_at DESC
LIMIT 10;
```

## 优化前

执行计划：

```text
Index lookup on campus_service using idx_status_sort (status = 1)
Sort: campus_service.sort, campus_service.created_at DESC
```

问题：

- 查询能使用 `idx_status_sort` 按状态过滤。
- 由于排序包含 `sort ASC, created_at DESC`，现有索引没有完全消除排序，仍存在 `Using filesort`。

## 优化后

执行计划：

```text
type: ref
key: idx_status_sort
rows: 5
Extra: Using filesort
```

收益：

- 当前服务表数据量较小，索引已能避免无条件全表过滤。
- 后续如果服务数据量增大，可以考虑增加更贴合排序的组合索引，或调整排序字段。

## 2. 订单查询

### 2.1 普通用户订单查询

## SQL

```sql
SELECT id, order_no, service_id, user_id, assignee_id, title, description,
       pickup_address, delivery_address, contact_phone, appointment_time,
       fee, status, remark, created_at, updated_at
FROM campus_service_order
WHERE user_id = 1
ORDER BY created_at DESC
LIMIT 10;
```

## 优化前

执行计划：

```text
Index lookup on campus_service_order using idx_user_status_time (user_id = 1)
Sort: campus_service_order.created_at DESC
```

## 优化后

执行计划：

```text
type: ref
key: idx_user_status_time
rows: 1
Extra: Using filesort
```

收益：

- 普通用户查询自己的订单时可以通过 `user_id` 定位数据，避免扫描所有订单。
- 由于现有索引顺序是 `(user_id, status, created_at)`，不带 `status` 时排序仍可能 filesort。数据量继续增大时，`idx_order_user_time(user_id, created_at)` 更适合该查询。

### 2.2 管理员按状态查询订单

## SQL

```sql
SELECT id, order_no, service_id, user_id, assignee_id, title, description,
       pickup_address, delivery_address, contact_phone, appointment_time,
       fee, status, remark, created_at, updated_at
FROM campus_service_order
WHERE status = 1
ORDER BY created_at DESC
LIMIT 10;
```

## 优化前

执行计划：

```text
Table scan on campus_service_order
Filter: campus_service_order.status = 1
Sort: campus_service_order.created_at DESC
```

问题：

- 未应用 `idx_order_status_time` 时，按状态筛选订单会全表扫描。

## 优化后

执行计划：

```text
type: ref
key: idx_order_status_time
rows: 1
Extra: Backward index scan
```

收益：

- 应用 `idx_order_status_time(status, created_at)` 后，管理员按状态查询订单可以直接使用索引。
- 排序通过反向索引扫描完成，减少全表扫描和排序压力。

## 3. 文章查询

### 3.1 当前默认文章列表

## SQL

```sql
SELECT id, title, content, summary, cover_image, author_id, category_id,
       status, view_count, like_count, created_at, updated_at
FROM article
ORDER BY created_at DESC, id DESC
LIMIT 10;
```

## 优化前

执行计划：

```text
Table scan on article
Sort row IDs: article.created_at DESC, article.id DESC
```

## 优化后

执行计划：

```text
type: ALL
key: NULL
rows: 7
Extra: Using filesort
```

问题：

- 当前 `/api/articles` 默认不带 `status` 条件，因此不能使用 `idx_article_status_time(status, created_at, id)`。
- 当前测试库只有 7 条文章，所以风险不明显；如果文章增长到大量数据，这个接口会成为慢查询风险点。

### 3.2 按发布状态查询文章

## SQL

```sql
SELECT id, title, content, summary, cover_image, author_id, category_id,
       status, view_count, like_count, created_at, updated_at
FROM article
WHERE status = 1
ORDER BY created_at DESC, id DESC
LIMIT 10;
```

## 优化后

执行计划：

```text
type: ref
key: idx_article_status_time
rows: 7
Extra: Backward index scan
```

收益：

- 如果前台文章列表只展示已发布文章，增加 `status = 1` 后可以使用组合索引。
- 这是下一轮可以做的小范围性能优化，不需要大规模改业务。

## 总结

- 已确认订单状态查询的索引收益最明显：从全表扫描变为索引查询。
- 服务查询已经能按 `status` 使用索引，但仍存在排序优化空间。
- 文章默认列表仍有全表扫描风险，建议后续明确业务规则后补充 `status` 过滤或增加更适合默认排序的索引。
