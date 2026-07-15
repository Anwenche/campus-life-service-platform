# 首页异步线程池监控说明

## 作用

首页 `/api/home/dashboard` 会并行查询服务、统计、公告、分类四类数据。为了避免直接使用 JDK 默认线程池，项目使用专用线程池 `homeAsyncExecutor`。

Phase5 新增线程池运行指标，方便判断首页接口变慢时是不是线程池排队导致的。

## 查看方式

启动后端后访问：

```bash
curl http://localhost:8080/actuator/homeAsyncExecutor
```

示例返回：

```json
{
  "corePoolSize": 8,
  "maxPoolSize": 16,
  "poolSize": 8,
  "activeCount": 0,
  "queueSize": 0,
  "completedTaskCount": 240344,
  "largestPoolSize": 8
}
```

## 指标解释

- `corePoolSize`：核心线程数，常驻处理首页聚合任务。
- `maxPoolSize`：最大线程数，流量上来时最多扩到这个数。
- `poolSize`：当前线程池里的线程数量。
- `activeCount`：正在执行任务的线程数量。
- `queueSize`：等待执行的任务数量。这个值长期大于 0 说明首页请求有堆积。
- `completedTaskCount`：已经完成的任务数量。
- `largestPoolSize`：历史最大线程数。

## 判断标准

- 正常：`activeCount` 短暂升高，`queueSize` 很快回到 0。
- 风险：`queueSize` 长时间持续增长。
- 风险：`activeCount` 长时间接近 `maxPoolSize`。

## 本轮压测观察

10 分钟首页压测结束后：

- `activeCount`: 0
- `queueSize`: 0
- `completedTaskCount`: 240344
- `largestPoolSize`: 8

结论：本轮首页聚合没有出现线程池队列堆积。
