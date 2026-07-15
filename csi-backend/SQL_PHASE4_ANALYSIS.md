# Phase 4-1 SQL 性能分析

## 分析目标

本阶段重点检查文章查询索引问题，尤其是文章列表是否应该增加 `status` 过滤，以及相关索引是否能覆盖常见查询。

当前文章接口包括：

- 默认文章列表：`GET /api/articles`
- 热门文章：`GET /api/articles/hot`
- 已发布文章列表场景：前台展示时按 `status = 1` 查询

## 已增加或确认的索引

```sql
CREATE INDEX idx_article_status_time ON article(status, created_at, id);
CREATE INDEX idx_article_created_id ON article(created_at, id);
CREATE INDEX idx_article_hot ON article(status, view_count, like_count);
```

这些索引分别对应：

- `idx_article_status_time`：已发布文章列表，按发布时间倒序。
- `idx_article_created_id`：后台默认文章列表，不传 `status` 时按创建时间倒序。
- `idx_article_hot`：热门文章，按状态过滤后按浏览量、点赞量排序。

## 默认文章列表

### SQL

```sql
EXPLAIN FORMAT=TRADITIONAL
SELECT id,title,summary,cover_image,author_id,category_id,view_count,like_count,status,created_at,updated_at
FROM article
ORDER BY created_at DESC, id DESC
LIMIT 10;
```

### 当前执行计划

```text
type: ALL
key: NULL
rows: 7
Extra: Using filesort
```

### 分析

虽然已经增加了 `idx_article_created_id(created_at, id)`，但当前测试库只有 7 条文章数据，MySQL 优化器判断全表扫描成本更低，因此没有使用索引。这是小数据量下常见现象，不代表大数据量下索引没有价值。

本轮没有强行给默认文章列表增加 `status = 1`，原因是后台文章管理通常需要同时查看草稿和已发布文章。如果默认加状态过滤，会改变现有业务语义。

## 热门文章

### SQL

```sql
EXPLAIN FORMAT=TRADITIONAL
SELECT id,title,summary,cover_image,author_id,category_id,view_count,like_count,status,created_at,updated_at
FROM article
WHERE status = 1
ORDER BY view_count DESC, like_count DESC
LIMIT 5;
```

### 当前执行计划

```text
type: ref
key: idx_article_hot
rows: 7
Extra: Backward index scan
```

### 分析

热门文章查询已经命中 `idx_article_hot(status, view_count, like_count)`，能先按发布状态过滤，再按热度字段倒序扫描，适合前台首页热门文章展示。

## 已发布文章列表

### SQL

```sql
EXPLAIN FORMAT=TRADITIONAL
SELECT id,title,summary,cover_image,author_id,category_id,view_count,like_count,status,created_at,updated_at
FROM article
WHERE status = 1
ORDER BY created_at DESC, id DESC
LIMIT 10;
```

### 当前执行计划

```text
type: ref
key: idx_article_status_time
rows: 7
Extra: Backward index scan
```

### 分析

已发布文章列表已经命中 `idx_article_status_time(status, created_at, id)`。这个索引适合前台文章流、社区文章列表等场景。

## 结论

1. 前台文章查询建议带 `status = 1`，这样能稳定使用 `idx_article_status_time` 或 `idx_article_hot`。
2. 后台默认文章列表暂不强制增加 `status`，避免影响草稿管理。
3. 当前默认列表显示 `ALL + Using filesort` 的主要原因是数据量太小，后续数据量增长后可以继续观察慢查询日志。
4. 本轮索引变更是针对具体查询设计，不属于盲目加索引。
