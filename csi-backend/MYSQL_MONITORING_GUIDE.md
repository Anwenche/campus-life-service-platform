# MySQL慢查询与执行计划监控指南

## 1. 查看慢查询配置

```sql
SHOW VARIABLES LIKE 'slow_query_log';
SHOW VARIABLES LIKE 'long_query_time';
SHOW VARIABLES LIKE 'slow_query_log_file';
```

字段说明：

- `slow_query_log`：是否开启慢查询日志。
- `long_query_time`：超过多少秒算慢查询。
- `slow_query_log_file`：慢查询日志文件位置。

## 2. 临时开启慢查询日志

开发环境可以临时执行：

```sql
SET GLOBAL slow_query_log = 'ON';
SET GLOBAL long_query_time = 1;
```

含义：

- 打开慢查询日志。
- 查询超过 1 秒就记录。

注意：这是临时配置，MySQL 重启后可能失效。生产环境应写入 MySQL 配置文件。

## 3. 分析慢查询日志

查看慢查询日志路径：

```sql
SHOW VARIABLES LIKE 'slow_query_log_file';
```

使用 MySQL 自带工具分析：

```bash
mysqldumpslow -s t -t 10 /path/to/slow.log
```

常用参数：

- `-s t`：按总耗时排序。
- `-t 10`：只看前 10 条。

## 4. 使用EXPLAIN分析SQL

基础格式：

```sql
EXPLAIN FORMAT=TRADITIONAL
SELECT *
FROM campus_service_order
WHERE status = 1
ORDER BY created_at DESC
LIMIT 10;
```

重点看：

- `type`：访问类型，通常 `ref`、`range` 优于 `ALL`。
- `key`：实际使用的索引。
- `rows`：预估扫描行数，越小越好。
- `Extra`：是否出现 `Using filesort`、`Using temporary`。

## 5. 使用EXPLAIN ANALYZE

MySQL 8+ 可以使用：

```sql
EXPLAIN ANALYZE
SELECT *
FROM campus_service_order
WHERE status = 1
ORDER BY created_at DESC
LIMIT 10;
```

它会执行 SQL 并输出真实耗时，更适合定位慢查询。

## 6. 检查索引

```sql
SHOW INDEX FROM campus_service_order;
SHOW INDEX FROM article;
SHOW INDEX FROM campus_service;
```

本项目重点索引：

- `campus_service_order(status, created_at)`：管理员按状态查订单。
- `campus_service_order(user_id, created_at)`：普通用户查自己的订单。
- `article(status, created_at, id)`：已发布文章分页。
- `campus_service(status, sort)`：启用服务排序。

## 7. 本项目排查顺序

如果接口变慢，建议按下面顺序排查：

1. 看 Actuator 的 `http.server.requests`，确认是哪一个接口慢。
2. 看 HikariCP 的 `hikaricp.connections.active` 和 `pending`，确认是否数据库连接池紧张。
3. 打开慢查询日志，确认具体慢 SQL。
4. 对慢 SQL 执行 `EXPLAIN FORMAT=TRADITIONAL`。
5. 如果是 `type=ALL` 或 `rows` 很大，检查是否缺少索引或查询条件。
6. 如果出现 `Using filesort`，检查排序字段是否能被索引覆盖。

## 8. 注意事项

- 不要盲目给每个字段都建索引，索引会增加写入成本。
- 索引应对应真实查询条件，例如 `WHERE status = ? ORDER BY created_at DESC`。
- 分页查询要限制 `pageSize`，避免一次读取过多数据。
- 课程展示时，可以重点说明：我们不是只写功能，还会用 `EXPLAIN` 验证 SQL 是否走索引。
